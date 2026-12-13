"""Finite checks for the Boolean separator. Run with Python 3.10+ (standard library)."""

from collections import defaultdict
from itertools import permutations, product
from math import factorial, prod
from random import Random


def vertex_ok(degree, terminal):
    return degree == 1 if terminal else degree in (0, 2)


def incident_masks(m):
    rows = [sum(1 << (i*m+j) for j in range(m)) for i in range(m)]
    cols = [sum(1 << (i*m+j) for i in range(m)) for j in range(m)]
    return rows + cols


def graph_test(edges, flags, incident):
    return all(vertex_ok((bits & edges).bit_count(), flags >> v & 1)
               for v, bits in enumerate(incident))


def perm_masks(k):
    return {sum(1 << (i*k+j) for i, j in enumerate(p)) for p in permutations(range(k))}


def multilinear_coefficients(values):
    coefficients = values.copy()
    stride = 1
    while stride < len(coefficients):
        for start in range(0, len(coefficients), 2 * stride):
            for lo in range(start, start + stride):
                hi = lo + stride
                coefficients[hi] = (coefficients[hi] - coefficients[lo]) % 3
        stride *= 2
    return coefficients


def check_component(k, values):
    coefficients = multilinear_coefficients(values)
    expected = perm_masks(k)
    for monomial, coefficient in enumerate(coefficients):
        if monomial.bit_count() <= k:
            assert coefficient == int(monomial in expected)


def check_permutation_inputs():
    for k in range(1, 5):
        incident = incident_masks(k)
        values = [int(all((word & group).bit_count() == 1 for group in incident))
                  for word in range(1 << (k*k))]
        assert sum(values) == factorial(k)
        check_component(k, values)
    print("Permutation matrices: verified the lowest homogeneous part for k = 1..4.")


def check_subdivision(lengths, branch_colors):
    k = len(lengths)
    incident = [0] * (2*k)
    colors = branch_colors.copy()
    marked = []
    edges = 0
    for i, row in enumerate(lengths):
        for j, length in enumerate(row):
            previous = i
            marked.append(edges)
            for step in range(length):
                if step + 1 == length:
                    following = k + j
                else:
                    following = len(incident)
                    incident.append(0)
                    colors.append(1 - colors[previous])
                assert colors[previous] != colors[following]
                incident[previous] |= 1 << edges
                incident[following] |= 1 << edges
                edges += 1
                previous = following
    flags = (1 << (2*k)) - 1
    counts = [0] * (1 << (k*k))
    for chosen in range(1 << edges):
        if graph_test(chosen, flags, incident):
            key = sum((chosen >> position & 1) << j for j, position in enumerate(marked))
            counts[key] += 1
    expected = perm_masks(k)
    assert all(count == int(key in expected) for key, count in enumerate(counts))
    # At 1/2 each hidden choice has the same weight, even for unequal path lengths.
    hidden = edges - k*k
    half_weight = pow(2, hidden, 3)  # 1/2 = 2 in F_3
    marginal = [(count * half_weight) % 3 for count in counts]
    normalized = [(value * pow(2, hidden, 3)) % 3 for value in marginal]
    check_component(k, normalized)
    print(f"Subdivision k={k}: enumerated {1 << edges:,} edge assignments, "
          f"found {sum(counts)} matchings, half-weight {half_weight} in F_3.")


class BooleanCircuit:
    def __init__(self, inputs):
        self.inputs = inputs
        self.gates = []

    def gate(self, op, *parents):
        self.gates.append((op, parents))
        return self.inputs + len(self.gates)

    @staticmethod
    def apply(op, values):
        if op == "not":
            return 1 - values[0]
        if op == "and":
            return values[0] & values[1]
        return values[0] | values[1]

    def truth_table_clauses(self):
        clauses = {}
        for gate, (op, parents) in enumerate(self.gates, self.inputs + 1):
            for bits in product((0, 1), repeat=len(parents)):
                row = [(-p if b else p) for p, b in zip(parents, bits)]
                row.append(gate if self.apply(op, bits) else -gate)
                clauses[gate, bits] = frozenset(row)
        return clauses


def vertex_circuit(m):
    # Two additional input units permanently supply 0 and 1.
    n = m*m + 2*m
    circuit = BooleanCircuit(n + 2)
    zero, one = n + 1, n + 2
    accepted = one
    for v, mask in enumerate(incident_masks(m)):
        a, b, c = one, zero, zero  # count is exactly zero, one or two
        for j in range(m*m):
            if not mask >> j & 1:
                continue
            x = j + 1
            nx = circuit.gate("not", x)
            a, b, c = (
                circuit.gate("and", a, nx),
                circuit.gate("or", circuit.gate("and", b, nx), circuit.gate("and", a, x)),
                circuit.gate("or", circuit.gate("and", c, nx), circuit.gate("and", b, x)),
            )
        flag = m*m + v + 1
        other = circuit.gate("or", a, c)
        pick = circuit.gate("or", circuit.gate("and", flag, b),
                            circuit.gate("and", circuit.gate("not", flag), other))
        accepted = circuit.gate("and", accepted, pick)
    return circuit, accepted


def check_promise_encoding():
    m = 2
    n = m*m + 2*m
    circuit, output = vertex_circuit(m)
    clauses = circuit.truth_table_clauses()
    incident = incident_masks(m)
    output_axiom = frozenset({-output})
    refuted = 0
    assert graph_test(0, 0, incident)
    assert all(not graph_test(1 << edge, 0, incident) for edge in range(m*m))
    for word in range(1 << n):
        values = [0] + [word >> i & 1 for i in range(n)] + [0, 1]
        units = {i if bit else -i for i, bit in enumerate(values[1:], 1)}
        for gate, (op, parents) in enumerate(circuit.gates, circuit.inputs + 1):
            bits = tuple(values[p] for p in parents)
            bit = circuit.apply(op, bits)
            values.append(bit)
            clause = clauses[gate, bits]
            for p in dict.fromkeys(parents):
                unit = p if values[p] else -p
                clause = resolve_with_unit(clause, unit, units)
            assert clause == {gate if bit else -gate}
            units.update(clause)
        assert values[output] == graph_test(word & ((1 << (m*m)) - 1), word >> (m*m), incident)
        if values[output]:
            assert resolve_with_unit(output_axiom, output, units) == frozenset()
            refuted += 1
        else:
            assert output_axiom & units
            assert all(clause & units for clause in clauses.values())
    print(f"Promise CNFs: replayed {refuted} unit refutations and checked "
          f"{(1 << n) - refuted} satisfying assignments on all {1 << n} pinned inputs.")


def resolve_with_unit(clause, literal, derived_units):
    assert literal in derived_units and -literal in clause
    return clause - {-literal}


def count_distribution(weights):
    counts = [1, 0, 0]
    for x in weights:
        counts = [((1-x)*v + (x*counts[i-1] if i else 0)) % 3 for i, v in enumerate(counts)]
    return counts


def block_extension(matrix, flags, block_size):
    m = len(matrix)
    answer = 1
    for start in range(0, m, block_size):
        block = list(range(start, min(start + block_size, m)))
        outside = [i for i in range(m) if i not in block]
        r = len(block)
        states = {(0,)*(2*r): 1}
        for i, row in enumerate(block):
            for j, col in enumerate(block):
                x = matrix[row][col]
                new = defaultdict(int)
                for state, weight in states.items():
                    new[state] += (1-x)*weight
                    if state[i] < 2 and state[r+j] < 2:
                        selected = list(state)
                        selected[i] += 1
                        selected[r+j] += 1
                        new[tuple(selected)] += x*weight
                states = {state: weight % 3 for state, weight in new.items() if weight % 3}
        outside_counts = [count_distribution(matrix[i][j] for j in outside) for i in block]
        outside_counts += [count_distribution(matrix[i][j] for i in outside) for j in block]
        terminals = [flags[i] for i in block] + [flags[m+j] for j in block]
        completions = [
            [sum(p for count, p in enumerate(dist) if vertex_ok(count + inside, flag)) % 3
             for inside in range(3)]
            for flag, dist in zip(terminals, outside_counts)
        ]
        value = sum(weight * prod(table[i] for table, i in zip(completions, state))
                    for state, weight in states.items())
        answer = (answer * value) % 3
    return answer


def check_block_extension():
    m, width = 4, 2
    incident = incident_masks(m)
    internal = [(i, j) for i in range(m) for j in range(m) if i//width == j//width]
    rng = Random(20261124)
    informative = 0
    for case in range(24):
        # Start with a valid permutation matching, or a random external assignment.
        rows = list(range(m))
        rng.shuffle(rows)
        matrix = [[int(j == rows[i]) if case % 2 == 0 else rng.randrange(2)
                   for j in range(m)] for i in range(m)]
        for i, j in internal:
            matrix[i][j] = 2 if case % 4 == 0 else rng.randrange(3)
        flags = [1]*(2*m) if case % 2 == 0 else [rng.randrange(2) for _ in range(2*m)]
        flag_word = sum(b << i for i, b in enumerate(flags))
        external_word = sum(matrix[i][j] << (m*i+j) for i in range(m) for j in range(m)
                            if (i, j) not in internal)
        expected = 0
        for choices in product((0, 1), repeat=len(internal)):
            word, weight = external_word, 1
            for (i, j), chosen in zip(internal, choices):
                word |= chosen << (m*i+j)
                weight *= matrix[i][j] if chosen else 1 - matrix[i][j]
            expected += weight * graph_test(word, flag_word, incident)
        assert block_extension(matrix, flags, width) == expected % 3
        informative += bool(expected % 3)
    assert informative > 0
    print(f"Block construction: matched direct interpolation on 24 field inputs "
          f"({informative} nonzero), with eight block-internal variables per input.")


if __name__ == "__main__":
    check_permutation_inputs()
    check_subdivision([[1, 2], [2, 3]], [0, 1, 1, 0])
    check_subdivision([[2]*3 for _ in range(3)], [0]*6)
    check_promise_encoding()
    check_block_extension()
