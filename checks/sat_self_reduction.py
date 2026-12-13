"""Check decision errors and missed satisfying assignments. Run with Python 3.10+.

Given two deterministic programs that disagree on a CNF, localize_disagreement
returns a replayable error in one of them. It uses at most 2 + 4n program calls
for n variables and needs no trusted SAT solver. The second experiment converts
a wrong positive decision into a planted satisfiable CNF on which the usual
decision-to-search algorithm misses its unique solution. A clause is a tuple of
signed, nonzero variable numbers. The empty formula is true and an empty clause
is false.
"""

from dataclasses import dataclass
from itertools import combinations, product
from typing import Callable


CNF = tuple[tuple[int, ...], ...]
Decider = Callable[[CNF], bool]


def variables(formula: CNF) -> set[int]:
    return {abs(lit) for clause in formula for lit in clause}


def terminal_value(formula: CNF) -> bool | None:
    if not formula:
        return True
    if () in formula:
        return False
    return None


def restrict(formula: CNF, variable: int, bit: bool) -> CNF:
    true_literal = variable if bit else -variable
    return tuple(tuple(lit for lit in clause if lit != -true_literal)
                 for clause in formula if true_literal not in clause)


def rename(formula: CNF, labels: dict[int, int]) -> CNF:
    return tuple(tuple(labels[abs(lit)] if lit > 0 else -labels[-lit]
                       for lit in clause) for clause in formula)


def is_model(formula: CNF, assignment: dict[int, bool] | None) -> bool:
    return assignment is not None and variables(formula) <= assignment.keys() and all(
        any(assignment[abs(lit)] == (lit > 0) for lit in clause) for clause in formula
    )


def search_with_decisions(formula: CNF, decide: Decider) -> dict[int, bool]:
    """Recover a model using at most n calls if decide answers SAT correctly."""
    assignment = dict.fromkeys(variables(formula), False)
    while terminal_value(formula) is None:
        variable = min(variables(formula))
        zero_branch = restrict(formula, variable, False)
        if decide(zero_branch):
            formula = zero_branch
        else:
            assignment[variable] = True
            formula = restrict(formula, variable, True)
    return assignment


def plant_alternative(formula: CNF) -> tuple[CNF, dict[int, bool]]:
    """b=0 recovers formula; b=1 forces all original bits to zero."""
    labels = {v: v + 1 for v in variables(formula)}
    guarded = tuple((1, *clause) for clause in rename(formula, labels))
    safe_branch = tuple((-1, -v) for v in sorted(labels.values()))
    planted = guarded + safe_branch
    if not planted:
        # Keep the selector in the variable set for the empty input formula.
        planted = ((1, -1),)
    assignment = {v: v == 1 for v in variables(planted)}
    return planted, assignment


@dataclass(frozen=True)
class LocalError:
    program: int
    formula: CNF
    answer: bool
    variable: int | None = None
    children: tuple[bool, bool] | None = None

    def replays(self, decide: Decider) -> bool:
        if decide(self.formula) != self.answer:
            return False
        if self.variable is None:
            truth = terminal_value(self.formula)
            return truth is not None and self.children is None and self.answer != truth
        if self.variable not in variables(self.formula):
            return False
        children = tuple(decide(restrict(self.formula, self.variable, bit))
                         for bit in (False, True))
        return self.children == children and self.answer != any(children)


def localize_disagreement(formula: CNF, first: Decider, second: Decider) -> LocalError:
    """Follow a disagreement down in one branch until a program contradicts SAT."""
    programs = (first, second)
    answers = tuple(decide(formula) for decide in programs)
    if answers[0] == answers[1]:
        raise ValueError("The programs must disagree on the supplied formula.")
    while True:
        truth = terminal_value(formula)
        if truth is not None:
            wrong = 0 if answers[0] != truth else 1
            return LocalError(wrong, formula, answers[wrong])
        variable = min(variables(formula))
        branches = tuple(restrict(formula, variable, bit) for bit in (False, True))
        children = tuple(tuple(decide(branch) for branch in branches) for decide in programs)
        for i, pair in enumerate(children):
            if answers[i] != any(pair):
                return LocalError(i, formula, answers[i], variable, pair)
        # ORs differ, so at least one corresponding pair of children differs.
        branch = 0 if children[0][0] != children[1][0] else 1
        formula = branches[branch]
        answers = (children[0][branch], children[1][branch])


def lookahead(formula: CNF, depth: int) -> bool:
    """Unit propagation and ordered branching. Say SAT on an undecided cutoff."""
    while (truth := terminal_value(formula)) is None:
        unit = next((clause[0] for clause in formula if len(clause) == 1), None)
        if unit is None:
            if depth == 0:
                return True
            variable = min(variables(formula))
            return any(lookahead(restrict(formula, variable, bit), depth - 1)
                       for bit in (False, True))
        formula = restrict(formula, abs(unit), unit > 0)
    return truth


def two_sat(formula: CNF) -> bool:
    """Independent control using strongly connected components of the implication graph."""
    if any(len(clause) > 2 for clause in formula):
        raise ValueError("The control accepts only clauses with at most two literals.")
    if (truth := terminal_value(formula)) is not None:
        return truth
    ids = variables(formula)
    graph = {lit: [] for v in ids for lit in (v, -v)}
    reverse = {lit: [] for lit in graph}
    for clause in formula:
        a, b = clause[0], clause[-1]
        for source, dest in ((-a, b), (-b, a)):
            graph[source].append(dest)
            reverse[dest].append(source)

    finished = []
    visited = set()
    for start in graph:
        stack = [(start, False)]
        while stack:
            vertex, done = stack.pop()
            if done:
                finished.append(vertex)
            elif vertex not in visited:
                visited.add(vertex)
                stack.append((vertex, True))
                stack.extend((neighbor, False) for neighbor in graph[vertex])

    component = {}
    for root in reversed(finished):
        if root in component:
            continue
        stack = [root]
        component[root] = root
        while stack:
            for neighbor in reverse[stack.pop()]:
                if neighbor not in component:
                    component[neighbor] = root
                    stack.append(neighbor)
    return all(component[v] != component[-v] for v in ids)


def find_binary_cover(formula: CNF, budget: int) -> tuple[int, ...] | None:
    """Find at most budget variables meeting every ternary clause of a 3-CNF."""
    if budget < 0 or any(len(clause) > 3 for clause in formula):
        raise ValueError("Supply a 3-CNF and a nonnegative budget.")
    triples = tuple(frozenset(map(abs, clause)) for clause in formula if len(clause) == 3)

    def hit(remaining, left):
        if not remaining:
            return ()
        if left == 0:
            return None
        # Every cover must pick one of the three variables in this clause.
        for variable in sorted(remaining[0]):
            other_triples = tuple(triple for triple in remaining if variable not in triple)
            rest = hit(other_triples, left - 1)
            if rest is not None:
                return (variable, *rest)
        return None

    return hit(triples, budget)


def model_after_cover(formula: CNF, cover: tuple[int, ...]) -> dict[int, bool] | None:
    """Try all cover assignments and use exact 2-SAT on every remaining formula."""
    fixed = set(cover)
    if any(sum(abs(lit) not in fixed for lit in clause) > 2 for clause in formula):
        raise ValueError("This cover can leave a clause with more than two literals.")
    for bits in product((False, True), repeat=len(cover)):
        residual = formula
        for variable, bit in zip(cover, bits):
            residual = restrict(residual, variable, bit)
        if two_sat(residual):
            assignment = dict.fromkeys(variables(formula), False)
            assignment.update(zip(cover, bits))
            assignment.update(search_with_decisions(residual, two_sat))
            assert is_model(formula, assignment)
            return assignment
    return None


def ordered_example(depth: int) -> tuple[CNF, dict[int, int]]:
    """A connected 2-CNF, with both signs of each variable, for each depth >= 1."""
    if depth < 1:
        raise ValueError("Choose a positive lookahead depth.")
    # The first four clauses exclude all assignments to variables 1 and 2.
    # Splitting on variable 1 exposes both conflicts.
    clauses = [(1, 2), (1, -2), (-1, 2), (-1, -2)]
    distractors = []
    links = []
    previous = 1
    for index in range(depth):
        u = 3 + 3*index
        v, link = u + 1, u + 2
        # u=v; link=previous. Choosing u=false forces link, then x, then
        # a conflict. Choosing u=true consumes one split without forcing x.
        clauses.extend(((u, link), (-u, v), (u, -v),
                        (-previous, link), (previous, -link)))
        distractors.extend((u, v))
        links.append(link)
        previous = link
    order = distractors + [1, 2] + links
    return tuple(clauses), {old: new for new, old in enumerate(order, 1)}


def pigeonhole(holes: int) -> CNF:
    """Each of holes+1 pigeons needs a hole, and no two may share one."""
    rows = [tuple(1 + i*holes + j for j in range(holes)) for i in range(holes+1)]
    exclusions = [(-a, -b) for column in zip(*rows)
                  for index, a in enumerate(column) for b in column[index+1:]]
    return tuple(rows + exclusions)


def check_small_formulas() -> int:
    choices = ((), (1,), (-1,), (2,), (-2,), (1, 2), (1, -2), (-1, 2), (-1, -2))
    for selected in product((False, True), repeat=len(choices)):
        formula = tuple(clause for clause, keep in zip(choices, selected) if keep)
        expected = any(all(any(bits[abs(lit)-1] == (lit > 0) for lit in clause)
                           for clause in formula) for bits in product((False, True), repeat=2))
        assert expected == two_sat(formula) == lookahead(formula, 2)
        assert is_model(formula, search_with_decisions(formula, two_sat)) == expected
        planted, witness = plant_alternative(formula)
        assert is_model(planted, witness)
        ids = sorted(variables(planted))
        model_count = sum(is_model(planted, dict(zip(ids, bits)))
                          for bits in product((False, True), repeat=len(ids)))
        original_ids = sorted(variables(formula))
        original_count = sum(is_model(formula, dict(zip(original_ids, bits)))
                             for bits in product((False, True), repeat=len(original_ids)))
        assert model_count == 1 + original_count
        # The constant programs stay consistent on every nonterminal node.
        # Their disagreements exercise the descent and both terminal cases.
        programs = (lambda f: False, lambda f: True)
        error = localize_disagreement(formula, *programs)
        assert error.variable is None and error.replays(programs[error.program])
    return 2**len(choices)


def check_width_boundary() -> None:
    """Find a smallest miss and check the positive 2-CNF result on three bits.

    Start with a satisfiable 2-CNF and tentatively fix a variable. If unit
    propagation stops without conflict, each surviving clause still has two
    literals. It must be an untouched clause of the original formula on
    unassigned variables. A model of the original formula satisfies all these
    clauses together. Combine its values on the remaining variables with the
    already fixed values. The tentative branch therefore has an extension.
    The greedy search always keeps a satisfiable branch, in any variable order.

    With repeated literals removed, every non-tautological clause left after
    conflict-free unit propagation excludes at most one quarter of assignments.
    An unsatisfiable surviving branch consequently requires at least four
    clauses. Restriction and propagation only remove or shorten clauses, so
    this is also a lower bound on the size of any missed satisfiable input
    for this specific search rule.
    """
    # A bit in a clause mask represents one satisfying assignment.
    assignments = tuple(product((False, True), repeat=3))
    masks = {}
    for width in (1, 2, 3):
        for ids in combinations((1, 2, 3), width):
            for signs in product((-1, 1), repeat=width):
                clause = tuple(v*s for v, s in zip(ids, signs))
                masks[clause] = sum(1 << index for index, bits in enumerate(assignments)
                                    if any(bits[abs(lit)-1] == (lit > 0) for lit in clause))
    every_assignment = (1 << len(assignments)) - 1
    binary_clauses = [clause for clause in masks if len(clause) <= 2]

    def decide(formula):
        return lookahead(formula, 0)

    def check_binary_extensions(start, formula, models):
        assert is_model(formula, search_with_decisions(formula, decide))
        checked = 1
        for i in range(start, len(binary_clauses)):
            clause = binary_clauses[i]
            remaining = models & masks[clause]
            if remaining:
                checked += check_binary_extensions(i + 1, (*formula, clause), remaining)
        return checked

    checked = check_binary_extensions(0, (), every_assignment)
    print(f"Unit propagation and search: recovered a model for all {checked:,} satisfiable "
          "normalized 2-CNFs on a three-variable ground set.")
    # Among all normalized CNFs over three bits, try smaller clause counts first.
    for count in range(5):
        for formula in combinations(masks, count):
            models = every_assignment
            for clause in formula:
                models &= masks[clause]
            if models and not is_model(formula, search_with_decisions(formula, decide)):
                assert count == 4
                print(f"Exhaustive search: first missed satisfiable CNF has {count} clauses.")
                break
        else:
            continue
        break
    else:
        raise AssertionError("Expected a four-clause missed instance.")

    # The three binary clauses force x=y=0. The single ternary clause then forces b=1.
    example = ((1, 2, 3), (2, -3), (-2, 3), (-2, -3))
    actual = [bits for bits in assignments if is_model(example, dict(enumerate(bits, 1)))]
    assert actual == [(True, False, False)]
    proposed = search_with_decisions(example, decide)
    assert not proposed[1] and not is_model(example, proposed)
    cover = find_binary_cover(example, 1)
    assert cover and is_model(example, model_after_cover(example, cover))
    disjoint = example + rename(example, {1: 4, 2: 5, 3: 6})
    assert find_binary_cover(disjoint, 1) is None
    cover = find_binary_cover(disjoint, 2)
    assert cover and is_model(disjoint, model_after_cover(disjoint, cover))
    impossible = example + ((-1,),)
    cover = find_binary_cover(impossible, 1)
    assert cover and model_after_cover(impossible, cover) is None


def run_examples() -> None:
    print(f"Checked the control and terminal certificates on {check_small_formulas()} small CNFs.")
    check_width_boundary()
    for depth in (1, 2, 4, 8, 16, 32):
        formula, labels = ordered_example(depth)
        relabeled = rename(formula, labels)
        assert not two_sat(formula) and not two_sat(relabeled)

        def decide(f):
            return lookahead(f, depth)

        def decide_renamed(f):
            return decide(rename(f, labels))

        assert not decide(formula) and decide_renamed(formula)
        error = localize_disagreement(formula, decide, decide_renamed)
        assert error.program == 1 and error.replays(decide_renamed)
        assert error.answer and error.children == (False, False)
        # Renaming commutes with restriction. Replay on the original program.
        original_error = LocalError(0, rename(error.formula, labels), error.answer,
                                    labels[error.variable], error.children)
        assert original_error.replays(decide)
        planted, witness = plant_alternative(relabeled)
        assert max(map(len, planted)) <= 3 and is_model(planted, witness)
        proposed = search_with_decisions(planted, decide)
        assert not proposed[1] and not is_model(planted, proposed)
        cover = find_binary_cover(planted, 1)
        assert cover == (1,) and model_after_cover(planted, cover) == witness
        print(f"depth {depth:2}: {len(variables(formula)):3} variables, {len(formula):3} clauses; "
              f"one split recovered the missed model of the {len(planted)}-clause instance.")
    for holes in range(3, 8):
        # An all-false path of at most holes-2 splits leaves at least two
        # choices for every pigeon and creates no units, in any variable order.
        hard_branch = pigeonhole(holes)
        planted, witness = plant_alternative(hard_branch)
        depth = holes - 2
        proposed = search_with_decisions(planted, lambda f: lookahead(f, depth))
        assert is_model(planted, witness) and not proposed[1] and not is_model(planted, proposed)
    print("Pigeonhole traps: verified the planted models and the search failures for 3–7 holes.")


if __name__ == "__main__":
    run_examples()
