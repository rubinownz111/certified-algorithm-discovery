"""Finite checks for the inverse-parity Resolution arguments. Run with Python 3.10+."""

from collections import defaultdict
from itertools import product
from math import comb, e, sqrt
from random import Random


def dot(left, right):
    return (left & right).bit_count() % 2


def multiply(rows, vector):
    return sum(dot(row, vector) << i for i, row in enumerate(rows))


def row_sum(rows, mask):
    value = 0
    for i, row in enumerate(rows):
        if mask & (1 << i):
            value ^= row
    return value


def full_rank(rows):
    """Perform row elimination, independently of all truth-table checks."""
    basis = {}
    for row in rows:
        while row:
            pivot = row.bit_length() - 1
            if pivot not in basis:
                basis[pivot] = row
                break
            row ^= basis[pivot]
        else:
            return False
    return True


def complete_diagonal(raw):
    rows = list(raw)
    for i in range(len(rows)):
        prefix = (1 << (i + 1)) - 1
        if not full_rank([row & prefix for row in rows[: i + 1]]):
            rows[i] ^= 1 << i
        assert full_rank([row & prefix for row in rows[: i + 1]])
    return tuple(rows)


def check_linear_algebra():
    n = 3
    vectors = range(1 << n)
    counts = dict(raw=0, invertible=0, triples=0, inconsistent=0, subsets=0)
    for rows in product(vectors, repeat=n):
        counts["raw"] += 1
        repaired = complete_diagonal(rows)
        assert len({multiply(repaired, z) for z in vectors}) == len(vectors)
        outputs = [multiply(rows, z) for z in vectors]
        if len(set(outputs)) != len(vectors):
            continue
        counts["invertible"] += 1
        support = {row_sum(rows, subset): subset for subset in vectors}
        inverse_rows = tuple(sum(((outputs.index(1 << j) >> i) & 1) << j
                                 for j in range(n)) for i in range(n))
        assert all(multiply(inverse_rows, outputs[z]) == z for z in vectors)
        for x, observed in enumerate(outputs):
            for mask in vectors:
                counts["triples"] += 1
                counts["inconsistent"] += dot(x, mask)
                # Choose the inconsistent target for each triple. Enumerating all
                # z tests semantic entailment without using the row-span test.
                target = 1 ^ dot(x, mask)
                for subset in vectors:
                    satisfiable = any(
                        (outputs[z] ^ observed) & subset == 0 and dot(z, mask) == target
                        for z in vectors
                    )
                    contains_support = (subset & support[mask]) == support[mask]
                    assert satisfiable != contains_support
                    counts["subsets"] += 1
    assert tuple(counts.values()) == (512, 168, 10752, 4704, 86016)
    return counts


def clause(*literals):
    return frozenset(literals)


class Gates:
    """Definitional CNF and a forward evaluator. Inputs have ids 1 through n."""

    def __init__(self, n):
        self.n = n
        self.steps = []
        self.clauses = []

    def gate(self, inputs, function):
        output = self.n + len(self.steps) + 1
        self.steps.append((output, inputs, function))
        for bits in product((0, 1), repeat=len(inputs)):
            literals = [-var if bit else var for var, bit in zip(inputs, bits)]
            literals.append(output if function(*bits) else -output)
            self.clauses.append(clause(*literals))
        return output

    def parity(self, inputs):
        inputs = list(inputs)
        if not inputs:
            return self.gate((), lambda: 0)
        if len(inputs) == 1:
            return self.gate(tuple(inputs), lambda bit: bit)
        value = inputs[0]
        for var in inputs[1:]:
            value = self.gate((value, var), lambda a, b: a ^ b)
        return value

    def layer(self, rows, inputs):
        return [self.parity(var for j, var in enumerate(inputs) if row & (1 << j))
                for row in rows]

    def values(self, vector):
        values = {j + 1: (vector >> j) & 1 for j in range(self.n)}
        for output, inputs, function in self.steps:
            values[output] = function(*(values[var] for var in inputs))
        return values


def pin(variables, value):
    return [clause(var if value & (1 << j) else -var) for j, var in enumerate(variables)]


def project(clauses, substitution):
    """Map variables to signed literal ids or Boolean constants, then simplify."""
    result = set()
    for original in clauses:
        projected = set()
        for lit in original:
            image = substitution.get(abs(lit), abs(lit))
            if type(image) is bool:
                if image == (lit > 0):
                    break
                continue
            image = image if lit > 0 else -image
            if -image in projected:
                break
            projected.add(image)
        else:
            result.add(frozenset(projected))
    return result


def check_gate_projections():
    n = 3
    values = range(1 << n)
    inputs = list(range(1, n + 1))
    projection_count = 0
    for rows in product(values, repeat=n):
        if not full_rank(rows):
            continue
        inverse = {multiply(rows, z): z for z in values}
        inverse_rows = [sum(((inverse[1 << j] >> i) & 1) << j for j in range(n))
                        for i in range(n)]
        circuit = Gates(n)
        middle = circuit.layer(rows, inputs)
        row_clauses = circuit.clauses.copy()
        last_row_wire = circuit.steps[-1][0]
        outputs = circuit.layer(inverse_rows, middle)
        for x in values:
            assigned = circuit.values(x)
            assert sum(assigned[var] << j for j, var in enumerate(middle)) == multiply(rows, x)
            assert sum(assigned[var] << j for j, var in enumerate(outputs)) == x
            assert all(any(bool(assigned[abs(lit)]) == (lit > 0) for lit in c)
                       for c in circuit.clauses)
            frozen = set(middle) | {var for var, _, _ in circuit.steps if var > last_row_wire}
            fix = {var: bool(assigned[var]) for var in frozen}
            reduced = project(circuit.clauses + pin(outputs, x), fix)
            assert reduced == project(row_clauses, {v: fix[v] for v in middle})
            projection_count += 1

    # The selectors used by the uniform circuit have a full gate truth table.
    selector = Gates(3)
    out = selector.gate((1, 2, 3), lambda select, left, right: right if select else left)
    for select, chosen_wire in ((False, 2), (True, 3)):
        assert not project(selector.clauses, {1: select, out: chosen_wire})
    return projection_count


def check_projected_resolution_steps():
    # Pivot 1 is sufficient by symmetry. Map three source variables to two
    # target variables, allowing constants, sign changes and identifications.
    target_values = (False, True, 4, -4, 5, -5)
    tail_clauses = [clause(*(lit for lit in pair if lit))
                    for pair in product((0, 2, -2), (0, 3, -3))]
    cases = 0
    for images in product(target_values, repeat=3):
        mapping = dict(zip((1, 2, 3), images))
        for left_tail, right_tail in product(tail_clauses, repeat=2):
            cases += 1
            conclusion = project([left_tail | right_tail], mapping)
            if not conclusion:
                continue
            end = next(iter(conclusion))
            parents = project([left_tail | {1}, right_tail | {-1}], mapping)
            if any(parent <= end for parent in parents):
                continue
            assert len(parents) == 2 and type(images[0]) is int
            pos, neg = sorted(parents, key=lambda parent: images[0] not in parent)
            pivot = images[0]
            assert pivot in pos and -pivot in neg
            assert ((pos - {pivot}) | (neg - {-pivot})) <= end
    assert cases == 17496
    return cases


def bounded_resolution(axioms, width):
    """Saturate all resolvents of width <= width; record parents for replay."""
    known = {}
    agenda = []
    earlier = defaultdict(list)

    def add(derived, reason):
        if derived not in known:
            known[derived] = reason
            agenda.append(derived)

    for axiom in sorted(axioms, key=lambda c: (len(c), sorted(c))):
        if len(axiom) <= width:
            add(axiom, None)
    for first in agenda:
        if not first:
            break
        for pivot in sorted(first):
            for second in earlier[-pivot]:
                derived = (first - {pivot}) | (second - {-pivot})
                if len(derived) <= width and not any(-lit in derived for lit in derived):
                    add(derived, (first, second, pivot))
                    if not derived:
                        return known
            earlier[pivot].append(first)
    return known


def replay_refutation(known, axioms):
    seen = set()
    active = set()

    def visit(derived):
        if derived in seen:
            return
        assert derived not in active, "Circular proof"
        active.add(derived)
        reason = known[derived]
        if reason is None:
            assert derived in axioms
        else:
            left, right, pivot = reason
            visit(left)
            visit(right)
            assert pivot in left and -pivot in right
            assert (left - {pivot}) | (right - {-pivot}) == derived
        active.remove(derived)
        seen.add(derived)

    visit(clause())
    return len(seen), max(map(len, seen))


def check_width_example():
    # Nine independent lines in the affine plane over F_3. Every two of
    # these ten triples (including the probe) share at most one variable.
    rows = (146, 292, 273, 98, 140, 161, 266, 7, 56)
    x, mask = 1, 73
    assert full_rank(rows) and dot(x, mask) == 1
    circuit = Gates(9)
    gates, canonical, reasons = set(), set(), {}
    substitution = {}

    for row, target in [*((row, dot(row, x)) for row in rows), (mask, 0)]:
        inputs = [j + 1 for j in range(9) if row & (1 << j)]
        assert len(inputs) == 3
        start = len(circuit.clauses)
        terminal = circuit.parity(inputs)
        middle = circuit.steps[-2][0]
        local = set(circuit.clauses[start:] + pin([terminal], target))
        gates.update(local)
        substitution[terminal] = bool(target)
        substitution[middle] = -inputs[2] if target else inputs[2]

        triple = set()
        for bits in product((0, 1), repeat=3):
            if sum(bits) % 2 != target:
                triple.add(clause(*(v if bit == 0 else -v for v, bit in zip(inputs, bits))))
        canonical.update(triple)
        local_reasons = bounded_resolution(local, 3)
        assert triple <= local_reasons.keys()
        reasons.update(local_reasons)

    assert project(gates, substitution) == canonical
    narrow = bounded_resolution(canonical, 3)
    assert set(narrow) == canonical and clause() not in narrow and len(narrow) == 40
    upper = bounded_resolution(canonical, 4)
    projected_lines, projected_width = replay_refutation(upper, canonical)
    assert projected_width == 4
    reasons.update({line: why for line, why in upper.items() if why is not None})
    gate_lines, gate_width = replay_refutation(reasons, gates)
    assert gate_width == 4
    return len(narrow), projected_lines, gate_lines


def walk_step(x, y, side, label):
    """Labels 0..7 give the eight graph moves; labels 8..15 stay put."""
    if label >= 8:
        return x, y
    sign = 1 if label < 4 else -1
    offset = label & 1
    if label & 2:
        return x, (y + sign * (2 * x + offset)) % side
    return (x + sign * (2 * y + offset)) % side, y


def walk_matrix(side, starting_vertex, labels):
    """Decode exactly 4*256*(64*m-1) step bits, as an iterator of 4-bit labels."""
    m = side * side
    x, y = divmod(starting_vertex, side)
    raw = [0] * m
    for slot in range(64 * m):
        if slot:
            for _ in range(256):
                x, y = walk_step(x, y, side, next(labels))
        raw[slot // 64] ^= 1 << (side * x + y)
    return complete_diagonal(raw)


def inverse_matrix(rows):
    n = len(rows)
    augmented = [row | (1 << (n + i)) for i, row in enumerate(rows)]
    for col in range(n):
        pivot = next(i for i in range(col, n) if augmented[i] & (1 << col))
        augmented[col], augmented[pivot] = augmented[pivot], augmented[col]
        for i in range(n):
            if i != col and augmented[i] & (1 << col):
                augmented[i] ^= augmented[col]
    assert [row & ((1 << n) - 1) for row in augmented] == [1 << i for i in range(n)]
    return tuple(row >> n for row in augmented)


def check_walk_and_constants():
    for side in (2, 4, 8):
        for x, y in product(range(side), repeat=2):
            for label in range(16):
                a, b = walk_step(x, y, side, label)
                assert walk_step(a, b, side, label ^ 4) == (x, y)
    assert (1 + 5 * sqrt(2) / 8) / 2 < .95
    assert .95**256 < 2**-16
    assert (17/16)**64 < 2**6
    assert e * 2**16 < 2**18 and e**48 < 2**70
    assert 96 / 2**16 < 2**-9 and 31*e < 2**7
    assert all(sum(comb(31*t, j) for j in range(t + 1)) <= (31*e)**t
               for t in range(1, 15))

    # Integration checks use reproducible seeds, and exhaust the linear basis
    # for each sampled matrix rather than treating the sample as a tail test.
    rng = Random(20261123)
    for side in (2, 4):
        m = side * side
        for _ in range(3):
            labels = (rng.randrange(16) for _ in range(256 * (64 * m - 1)))
            matrix = walk_matrix(side, rng.randrange(m), labels)
            assert next(labels, None) is None
            inverse = inverse_matrix(matrix)
            for i in range(m):
                assert multiply(inverse, multiply(matrix, 1 << i)) == (1 << i)


def main():
    if not __debug__:
        raise SystemExit("Run without -O so all assertions are active.")
    counts = check_linear_algebra()
    print(f"3-bit raw matrices repaired: {counts['raw']}; invertible matrices: {counts['invertible']}")
    print(f"Matrix/output/mask triples: {counts['triples']}; inconsistent at target zero: {counts['inconsistent']}")
    print(f"Row-subset entailment checks against assignment enumeration: {counts['subsets']}")
    print(f"Forward/inverse gate-CNF projections: {check_gate_projections()}; selector branches: 2")
    print(f"Three-variable Resolution steps under literal and constant substitutions: {check_projected_resolution_steps()}")
    check_walk_and_constants()
    print("Walk inverses, numerical inequalities, and six seeded matrix/inverse runs passed.")
    closed, projected, original = check_width_example()
    print(f"Nine-bit example: width-3 saturation ends at {closed} clauses without contradiction.")
    print(f"Verified width-4 proofs: {projected} lines after projection, {original} from original gate axioms.")


if __name__ == "__main__":
    main()
