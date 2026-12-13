"""Exact small instances of the alternating tests and state reduction in §9.5."""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import combinations, permutations, product
from math import factorial, prod
from random import Random


PAIRINGS = (((0, 1), (2, 3)), ((0, 2), (1, 3)), ((0, 3), (1, 2)))


def alternator(legs):
    """A coordinate of three independent column alternations on four copies."""
    terms = Counter()
    for sign_bits in product(range(2), repeat=6):
        labels = [[0]*4 for _ in range(3)]
        for i, pairs in enumerate(legs):
            for j, (u, v) in enumerate(pairs):
                labels[i][u] = sign_bits[2*i+j]
                labels[i][v] = 1-labels[i][u]
        indices = tuple(sorted(4*x+2*y+z for x, y, z in zip(*labels)))
        terms[indices] += (-1)**sum(sign_bits)
    return {m: c for m, c in terms.items() if c}


def evaluate(form, a):
    return sum(c*prod(a[i] for i in m) for m, c in form.items())


def binary_forms():
    forms = [alternator(legs) for legs in product(PAIRINGS, repeat=3)]
    assert sum(bool(f) for f in forms) == 18
    assert all(not alternator((p, p, p)) for p in PAIRINGS)
    f = alternator((PAIRINGS[0], PAIRINGS[0], PAIRINGS[1]))
    assert evaluate(f, [1, 0, 0, 0, 0, 0, 0, 1]) == -2
    nonzero = 0
    for a in product(range(2), repeat=8):
        v = evaluate(f, a)
        nonzero += bool(v)
        # The two slices of the first mode give the pencil det(X + tY).
        x, y, z, w, i, j, k, l = a
        discriminant = (x*l+w*i-y*k-z*j)**2 - 4*(x*w-y*z)*(i*l-j*k)
        assert v == -2*discriminant
        assert v*v <= 64*sum(z*z for z in a)**4
        assert {evaluate(g, a) for g in forms} <= {0, v, -v}
    print(f"Column tests: 27 patterns, 18 nonzero polynomials, {nonzero}/256 nonzero binary values.")
    return f


def single_slice(leg, u, v):
    out = []
    for coords in product(range(2), repeat=3):
        a, b = [coords[i] for i in range(3) if i != leg]
        out.append(u[coords[leg]]*v[2*a+b])
    return out


def vanishing(f):
    # For a single slice S, the coefficients of degrees 0 and 1 in w(S+tG)
    # must vanish. Accumulate those coefficients symbolically for arbitrary G.
    total = 0
    for leg in range(3):
        for v in product((-1, 0, 1), repeat=6):
            s = single_slice(leg, v[:2], v[2:])
            assert evaluate(f, s) == 0
            linear = [0]*8
            for m, c in f.items():
                for j, i in enumerate(m):
                    linear[i] += c*prod(s[k] for k in m[:j]+m[j+1:])
            assert not any(linear)
            total += 1
    print(f"Vanishing: constant and all eight linear coefficients vanish on {total:,} slices.")


def two_primes(f):
    rng = Random(36015)
    cases = nonzero = 0
    draw = lambda length: [rng.randint(-4, 4) for _ in range(length)]
    for q2, q3, b2, b3 in product((1, 2, 3), (1, 2, 3), range(3), range(3)):
        a, b = 2**(q2+b2), 3**(q3+b3)
        for i in range(36):
            first = single_slice(i % 3, draw(2), draw(4))
            second = single_slice((i+1) % 3, draw(2), draw(4))
            # The rational tensor has this numerator and denominator 2^b2*3^b3.
            # Different separating factors apply at the two places.
            numerator = [b*x + a*y + a*b*z for x, y, z in zip(first, second, draw(8))]
            value = evaluate(f, numerator)
            assert value % ((a*b)**2) == 0
            assert value**2 <= 64*sum(x*x for x in numerator)**4
            nonzero += bool(value)
            cases += 1
    print(f"Two primes: {cases:,} rational arrays, {nonzero:,} nonzero tests passed both bounds.")


def prime_selection():
    total = 0
    for d, q, b in product(range(2, 21), range(1, 4), range(4)):
        parts, rest = [], d
        for p in range(2, d+1):
            factor = 1
            while rest % p == 0:
                factor *= p
                rest //= p
            if factor > 1:
                parts.append(factor)
        assert prod(parts) == d
        scale = d**b
        for u in range((scale+3)//4, 7*scale//4+1):
            # The logarithmic probability estimate before dividing by log(D).
            bad_part = prod(t for t in parts if u % t**(q+b) == 0)
            assert bad_part**(q+b) <= u
            assert bad_part < d
            total += 1
    print(f"Prime selection: {total:,} scaled entries in [1/4,7/4] for bases 2 through 20.")


def state_blocks():
    n = 6
    cells = range(n)
    # Restrict to type (2,2,2) and bin by the exact number of realizations.
    color = lambda i, j: (i+j) % 3
    counts = [Counter() for _ in range(3)]
    for i in range(3):
        choices = [(a, b) for a, b in product(cells, repeat=2) if color(a, b) == i]
        for (a, b), (c, d) in combinations(choices, 2):
            if a != c and b != d:
                key = (1 << a) | (1 << c) | (1 << (n+b)) | (1 << (n+d))
                counts[i][key] += 1
    full = (1 << (2*n))-1
    blocks = defaultdict(list)
    for a, b in product(*counts[:2]):
        if a & b:
            continue
        edge = (a, b, full ^ a ^ b)
        if edge[2] in counts[2]:
            bins = tuple(c[x] for c, x in zip(counts, edge))
            blocks[bins].append(edge)
    direct = Counter()
    for perm in permutations(cells):
        groups = [[i for i in cells if color(i, perm[i]) == j] for j in range(3)]
        if list(map(len, groups)) == [2, 2, 2]:
            states = [sum((1 << i) + (1 << (n+perm[i])) for i in group) for group in groups]
            direct[tuple(c[x] for c, x in zip(counts, states))] += 1
    assert direct == {b: len(es)*prod(b) for b, es in blocks.items()}
    for bins, edges in blocks.items():
        for i in range(3):
            supports = {e[:i]+e[i+1:] for e in edges}
            assert len(supports) == len(edges)
            degree = max(Counter(e[i] for e in edges).values())
            assert degree*prod(bins)//bins[i] <= factorial(n-2)
            assert Fraction(degree, len(edges)) <= Fraction(factorial(2)*factorial(n-2), direct[bins])
    print(f"Degree bound: {len(blocks)} exact bins, {sum(direct.values())} permutations, all three legs.")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Assertions must be enabled.")
    test = binary_forms()
    vanishing(test)
    two_primes(test)
    prime_selection()
    state_blocks()
