"""Check the coefficient examples in the IPS test. Run with Python 3.9+.

All operations take place in F_3[x_1,...,x_n]. Exponents are never reduced
modulo a Boolean or finite-field identity. No third-party packages are needed.
"""

from itertools import product
from math import prod


def add(left, right, factor=1):
    result = left.copy()
    for monomial, coefficient in right.items():
        value = (result.get(monomial, 0) + factor * coefficient) % 3
        if value:
            result[monomial] = value
        else:
            result.pop(monomial, None)
    return result


def multiply(left, right):
    result = {}
    for a, ca in left.items():
        for b, cb in right.items():
            monomial = tuple(i + j for i, j in zip(a, b))
            result[monomial] = (result.get(monomial, 0) + ca * cb) % 3
    return {m: c for m, c in result.items() if c}


def power(base, exponent, one):
    result = one
    while exponent:
        if exponent % 2:
            result = multiply(result, base)
        exponent //= 2
        if exponent:
            base = multiply(base, base)
    return result


def variables(count):
    return [
        {tuple(int(i == j) for j in range(count)): 1} for i in range(count)
    ]


def evaluate(polynomial, point):
    return sum(
        c * prod(x ** k for x, k in zip(point, monomial))
        for monomial, c in polynomial.items()
    ) % 3


def candidate(one, placeholder_sum, degree):
    # 1 - (1 - S)^d, evaluated in the indicated polynomial ring.
    return add(one, power(add(one, placeholder_sum, -1), degree, one), -1)


def check_first_error(one, value, cutoff, expected_exponent):
    error = add(value, one, -1)
    assert error == {expected_exponent: 2}  # -1 in F_3
    assert min(map(sum, error)) > cutoff
    assert evaluate(value, (1,) * len(expected_exponent)) == 0


def check_pinned_bit(max_degree):
    one = {(0,): 1}
    x, = variables(1)
    unit = add(one, x, -1)
    boolean = multiply(x, unit)
    assert evaluate(unit, (1,)) == evaluate(boolean, (1,)) == 0
    s = add(unit, boolean)
    for d in range(1, max_degree + 1):
        assert candidate(one, {}, d) == {}
        template = candidate(one, x, d)  # x stands for a formal S here.
        assert max(map(sum, template)) == d
        check_first_error(one, candidate(one, s, d), d, (2 * d,))
    print(f"Pinned bit: first incorrect coefficient at 2d for d = 1..{max_degree}.")


def check_clause_family(width, max_degree):
    xs = variables(width)
    one = {(0,) * width: 1}
    assignments = list(product((0, 1), repeat=width))
    all_ones = (1,) * width
    clauses = []
    for excluded in assignments:
        if excluded == all_ones:
            continue
        # The product is the indicator of the one input falsifying this clause.
        polynomial = one
        for x, bit in zip(xs, excluded):
            literal_factor = x if bit else add(one, x, -1)
            polynomial = multiply(polynomial, literal_factor)
        clauses.append(polynomial)
    solutions = [a for a in assignments if all(evaluate(f, a) == 0 for f in clauses)]
    assert solutions == [all_ones]
    s = {}
    for clause in clauses:
        s = add(s, clause)
    assert s == add(one, {all_ones: 1}, -1)
    for d in range(1, max_degree + 1):
        value = candidate(one, s, d)
        check_first_error(one, value, width * d - 1, (d,) * width)
    print(f"Width {width}: all {2**width} Boolean inputs checked; "
          f"first incorrect coefficient at {width}d for d = 1..{max_degree}.")


def check_helper_axioms(max_degree):
    xs = variables(3)
    one = {(0, 0, 0): 1}
    unit_sum = add({}, one, -1)  # A = sum u_i - 1
    s = {}
    squares = {}
    for x in xs:
        unit_sum = add(unit_sum, x)
        x_squared = multiply(x, x)
        squares = add(squares, x_squared)
        s = add(s, add(x_squared, x, -1), -1)  # subtract the Boolean axioms
    s = add(s, unit_sum, -1)
    assert s == add(one, squares, -1)
    for d in range(1, max_degree + 1):
        error = add(candidate(one, s, d), one, -1)
        assert error and {sum(m) for m in error} == {2 * d}
        assert evaluate(error, (1, 0, 0)) == 2
    print(f"Helper axioms: every nonzero error term has degree 2d for d = 1..{max_degree}.")


if __name__ == "__main__":
    check_pinned_bit(64)
    for width in (2, 3, 4):
        check_clause_family(width, 64)
    check_helper_axioms(32)
