"""Finite checks for the full promise. Run with Python 3.10+ and no packages."""

from dataclasses import dataclass
from itertools import combinations, permutations, product
from math import comb, prod


def has_model(clauses, n):
    for bits in range(1 << n):
        if all(any(bool(bits & (1 << (abs(lit)-1))) == (lit > 0) for lit in clause)
               for clause in clauses):
            return True
    return False


def resolve(left, right, pivot):
    assert pivot in left and -pivot in right
    return (left - {pivot}) | (right - {-pivot})


def check_full_promise_operations():
    cases = 0
    for k in range(1, 5):
        flags = list(range(k+1, 2*k+1))
        for answers in product((0, 1), repeat=k):
            guarded = [set(flags)]
            unguarded = []
            for i, (answer, flag) in enumerate(zip(answers, flags), 1):
                children = [{i}, {-i}] if answer else [{i}]
                unguarded.extend(children)
                guarded.extend(clause | {-flag} for clause in children)
            assert has_model(guarded, 2*k) == (not all(answers))
            assert has_model(unguarded, k) == (not any(answers))
            if all(answers):
                top = guarded[0]
                for i, flag in enumerate(flags, 1):
                    assert {i, -flag} in guarded and {-i, -flag} in guarded
                    negative_unit = resolve({i, -flag}, {-i, -flag}, i)
                    top = resolve(top, negative_unit, flag)
                assert top == set()
            cases += 1
    print(f"Promise operations: checked AND and OR for {cases} promised tuples.")


def check_matching_promise_instances():
    positives = 0
    negatives = 0
    for m in (2, 3):
        groups = [tuple(i*m+j for j in range(m)) for i in range(m)]
        groups += [tuple(i*m+j for i in range(m)) for j in range(m)]
        flags = tuple(range(1, 2*m+1))
        for data in product((0, 1), repeat=m*m):
            selector_clause = frozenset(flags)
            formula = {selector_clause}
            children = []
            true_variables = set()
            for flag, group in zip(flags, groups):
                local = tuple(2*m + (flag-1)*m + j + 1 for j in range(m))
                pins = {wire: wire if data[cell] else -wire
                        for wire, cell in zip(local, group)}
                true_variables.update(wire for wire in local if pins[wire] > 0)
                formula.update(frozenset((-flag, lit)) for lit in pins.values())
                forbidding = [frozenset([-flag] + [-other if other == wire else other
                                                   for other in local])
                              for wire in local]
                formula.update(forbidding)
                ones = [j for j, cell in enumerate(group) if data[cell]]
                conflict = forbidding[ones[0]] if len(ones) == 1 else None
                children.append((flag, pins, conflict))
            failed_flag = next((flag for flag, _, conflict in children
                                if conflict is None), None)
            if failed_flag is not None:
                true_variables.add(failed_flag)
                assert all(any((abs(lit) in true_variables) == (lit > 0)
                               for lit in clause) for clause in formula)
                negatives += 1
                continue
            top = selector_clause
            for flag, pins, conflict in children:
                assert conflict in formula
                for wire, lit in pins.items():
                    pin_clause = frozenset((-flag, lit))
                    assert pin_clause in formula
                    if lit > 0:
                        conflict = resolve(pin_clause, conflict, wire)
                    else:
                        conflict = resolve(conflict, pin_clause, wire)
                assert conflict == {-flag}
                top = resolve(top, conflict, flag)
            assert top == set()
            positives += 1
    assert (positives, negatives) == (8, 520)
    print(f"Matching queries through m=3: replayed {positives} refutations "
          f"and verified {negatives} satisfying assignments.")


class ArithmeticDAG:
    def __init__(self):
        self.gates = [("const", 0, 0), ("const", 1, 0)]

    def gate(self, op, a, b=0):
        if op == "add":
            if a == 0:
                return b
            if b == 0:
                return a
        if op == "mul":
            if 0 in (a, b):
                return 0
            if a == 1:
                return b
            if b == 1:
                return a
        self.gates.append((op, a, b))
        return len(self.gates)-1

    def polynomial(self, output):
        # A monomial is the product of distinct variable primes with multiplicity.
        # Integer multiplication of keys preserves exponents, including repeats.
        primes = (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47, 53)
        values = []
        for op, a, b in self.gates:
            if op == "const":
                value = {1: a} if a else {}
            elif op == "var":
                value = {primes[a]: 1}
            elif op == "add":
                value = values[a].copy()
                for key, weight in values[b].items():
                    value[key] = (value.get(key, 0) + weight) % 3
            else:
                value = {}
                for ka, va in values[a].items():
                    for kb, vb in values[b].items():
                        key = ka*kb
                        value[key] = (value.get(key, 0) + va*vb) % 3
            values.append({key: c for key, c in value.items() if c})
        return values[output], primes


@dataclass
class Factor:
    scope: tuple
    table: list


def truth_factor(scope, predicate):
    return Factor(scope, [int(predicate(dict(zip(scope, bits))))
                          for bits in product((0, 1), repeat=len(scope))])


def lookup(factor, assignment):
    key = 0
    for bit in factor.scope:
        key = 2*key + assignment[bit]
    return factor.table[key]


def eliminate(factors, dag):
    """Contract Boolean variables, recording symbolic additions and products."""
    width = 0
    variables = set().union(*(set(f.scope) for f in factors))
    while variables:
        neighbors = {v: set() for v in variables}
        for factor in factors:
            for v in factor.scope:
                neighbors[v].update(factor.scope)
        v = min(variables, key=lambda x: (len(neighbors[x]), x))
        variables.remove(v)
        scope = tuple(sorted(neighbors[v] - {v}))
        width = max(width, len(scope))
        bucket = [f for f in factors if v in f.scope]
        factors = [f for f in factors if v not in f.scope]
        table = []
        for bits in product((0, 1), repeat=len(scope)):
            assignment = dict(zip(scope, bits))
            summed = 0
            for b in (0, 1):
                assignment[v] = b
                entry = 1
                for factor in bucket:
                    entry = dag.gate("mul", entry, lookup(factor, assignment))
                summed = dag.gate("add", summed, entry)
            table.append(summed)
        factors.append(Factor(scope, table))
    output = 1
    for factor in factors:
        output = dag.gate("mul", output, factor.table[0])
    return output, width


def matching_network(m, dag):
    # For these small cases a local exactly-one truth table replaces each gate
    # subcircuit. The AND gates include explicit, Boolean-redundant cubing.
    n = m*m
    factors = [Factor((i,), [1, dag.gate("var", i)]) for i in range(n)]
    groups = [tuple(i*m+j for j in range(m)) for i in range(m)]
    groups += [tuple(i*m+j for i in range(m)) for j in range(m)]
    outputs = []
    for group in groups:
        dst = n
        n += 1
        factors.append(truth_factor((*group, dst),
                       lambda a: a[dst] == int(sum(a[i] for i in group) == 1)))
        outputs.append(dst)

    def and_gate(left, right):
        nonlocal n
        dst = n
        n += 1
        scope = tuple(dict.fromkeys((left, right, dst)))
        factors.append(truth_factor(scope, lambda a: a[dst] == (a[left] & a[right])))
        return dst

    output = outputs[0]
    for value in outputs[1:]:
        output = and_gate(output, value)
    for _ in range(3):
        output = and_gate(and_gate(output, output), output)
    factors.append(Factor((output,), [0, 1]))
    return factors


def check_extraction():
    for m in (2, 3, 4):
        dag = ArithmeticDAG()
        output, width = eliminate(matching_network(m, dag), dag)
        polynomial, primes = dag.polynomial(output)
        expected = {prod(primes[i*m+j] for i, j in enumerate(perm)): 1
                    for perm in permutations(range(m))}
        assert polynomial == expected
        print(f"Formal extraction m={m}: {len(expected)} monomials, "
              f"width {width} for the chosen order, {len(dag.gates)} DAG gates.")


def check_row_cut():
    for m in range(2, 9):
        r = m//2
        columns = tuple(range(m))
        subsets = list(combinations(columns, r))
        for used in subsets:
            for omitted in subsets:
                # Each row contains a single 1, in the designated column.
                row_choices = used + tuple(j for j in columns if j not in omitted)
                permutation_matrix = all(row_choices.count(j) == 1 for j in columns)
                assert permutation_matrix == (used == omitted)
        assert len(subsets) == comb(m, r)
    print("Row cut: verified identity minors through m=8, including all entries "
          "of the 70 by 70 middle-cut matrix.")


def mixed_blocks(m, red, limit):
    rows = list(range(m))
    cols = list(range(m))
    blocks = []
    while len(rows) >= 2 and len(blocks) < limit:
        top, left = rows[0], cols[0]
        first_color = (top, left) in red
        opposite = next(((i, j) for i in rows for j in cols
                         if ((i, j) in red) != first_color), None)
        if opposite is None:
            break
        bottom, right = opposite
        if top == bottom:
            bottom = rows[1]
        if left == right:
            right = cols[1]
        blocks.append((top, bottom, left, right))
        rows = [i for i in rows if i not in (top, bottom)]
        cols = [j for j in cols if j not in (left, right)]
    return blocks, set(zip(rows, cols))


def check_identity_minor(m, red, limit):
    blocks, outside_matching = mixed_blocks(m, red, limit)
    assert len(blocks) >= min(limit, max(1, m//12))
    assignments = []
    for switches in product((0, 1), repeat=len(blocks)):
        matching = outside_matching.copy()
        for (top, bottom, left, right), switch in zip(blocks, switches):
            if switch:
                left, right = right, left
            matching.update(((top, left), (bottom, right)))
        assignments.append((matching & red, matching - red))
    for i, (red_part, _) in enumerate(assignments):
        for j, (_, blue_part) in enumerate(assignments):
            edges = red_part | blue_part
            valid = (len(edges) == m and len({x for x, _ in edges}) == m
                     and len({y for _, y in edges}) == m)
            assert valid == (i == j)


def check_balanced_cuts():
    tested = 0
    for m in (2, 3, 4):
        cells = tuple(product(range(m), repeat=2))
        n = len(cells)
        for count in range((n+2)//3, 2*n//3 + 1):
            for red in combinations(cells, count):
                check_identity_minor(m, set(red), m//2)
                tested += 1
    for m in (24, 36, 48):
        cells = set(product(range(m), repeat=2))
        partitions = [{(i, j) for i, j in cells if i < m//3},
                      {(i, j) for i, j in cells if (i+j) % 2},
                      {(i, j) for i, j in cells if (i+5*j) % 7 < 3}]
        for red in partitions:
            assert m*m <= 3*len(red) <= 2*m*m
            check_identity_minor(m, red, m//12)
    print(f"Balanced cuts: checked each of {tested:,} partitions through m=4 "
          "and nine structured partitions at m=24, 36, 48.")


class Jets:
    """Univariate coefficients modulo 3 and t^(d+1)."""

    def __init__(self, d):
        self.d = d
        self.one = self.constant(1)

    def constant(self, a):
        return [a % 3] + [0]*self.d

    def add(self, a, b, sign=1):
        return [(x + sign*y) % 3 for x, y in zip(a, b)]

    def mul(self, a, b):
        return [sum(a[i]*b[k-i] for i in range(k+1)) % 3 for k in range(self.d+1)]

    def power(self, a, n):
        value = self.one
        for _ in range(n):
            value = self.mul(value, a)
        return value

    def inverse(self, a):
        inverse0 = pow(a[0], -1, 3)
        b = [inverse0]
        for k in range(1, self.d+1):
            b.append(-inverse0 * sum(a[i]*b[k-i] for i in range(1, k+1)) % 3)
        return b


def check_oracle_gates():
    ring = Jets(18)

    def run(a, frozen):
        x = ring.constant(a)
        x[1] = 1
        inv_x = ring.inverse(x)

        def long_gate(v, w):
            boolean_or = ring.add(ring.add(v, w), ring.mul(v, w), -1)
            power = ring.power(boolean_or, 9)
            return ring.constant(power[0]) if frozen else power

        first = long_gate(x, ring.add(ring.one, x, -1))
        second = long_gate(inv_x, ring.add(first, x))
        short = ring.power(ring.add(x, second), 3)
        return ring.add(short, ring.mul(ring.add(first, x), inv_x))

    for a in (1, 2):
        actual, frozen = run(a, False), run(a, True)
        assert actual[:9] == frozen[:9]
        assert actual != frozen
        x = ring.constant(a)
        x[1] = 1
        assert ring.power(x, 3)[3] == ring.power(x, 9)[9] == 1
    print("Oracle elimination: both regular centres agree through order 8; "
          "the nested calls include a reciprocal with a pole at zero.")


def check_extension_witness():
    # F_9 = F_3[u]/(u^2+1). The impostor adds x^3-x to the 2x2 permanent.
    def mul(x, y):
        a, b = x
        c, d = y
        return ((a*c-b*d) % 3, (a*d+b*c) % 3)

    rejected = 0
    for x in product(range(3), repeat=2):
        cube = mul(mul(x, x), x)
        residual = tuple((v-w) % 3 for v, w in zip(cube, x))
        assert bool(any(residual)) == (x[1] != 0)
        rejected += any(residual)
    assert rejected == 6
    print("Recurrence test: x^3-x disappears on F_3 and is detected at all "
          "six extension elements in F_9 outside F_3.")


if __name__ == "__main__":
    check_full_promise_operations()
    check_matching_promise_instances()
    check_extraction()
    check_row_cut()
    check_balanced_cuts()
    check_oracle_gates()
    check_extension_witness()
