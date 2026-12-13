"""Finite checks for the all-mask argument and arithmetic extraction. Python 3.10+.

All enumeration uses integers as low-bit-first vectors. No network or external
packages. The large constant graph is proved on paper, not built by this test.
"""
from itertools import combinations, product, permutations
from math import comb, log2
from random import Random

from verify_inverse_parity import (Gates, pin, project, dot, multiply,
                                      complete_diagonal, inverse_matrix)


def shear(z, blocks=1):
    for i in range(0, 3 * blocks, 3):
        if (z >> i) & 3 == 3:
            z ^= 4 << i
    return z


def span(vectors):
    values = {0}
    for v in vectors:
        values |= {x ^ v for x in values}
    return values


def rank(vectors):
    return len(span(vectors)).bit_length() - 1


def subsets(n):
    return [tuple(i for i in range(n) if m >> i & 1) for m in range(1 << n)]


def check_fibers():
    fibers = [set(x for x in range(8) if shear(x) >> 2 == b) for b in range(2)]
    assert fibers[0] == {0, 1, 2, 7}
    assert fibers[1] == {x ^ 4 for x in fibers[0]}
    assert all(shear(shear(x)) == x for x in range(8))
    assert rank([1, 2, 7]) == 3
    for fiber in fibers:
        for mask in range(1, 8):
            assert {dot(mask, x) for x in fiber} == {0, 1}
    print("Both fibers meet both sides of each of the 7 nonzero affine tests.")


def exercise_protection(blocks):
    # For each block list the images of directions 001, 010, 111.
    # Their span is the whole block image. The opposite fiber is translated
    # by the image of 100, i.e. the XOR of these three vectors.
    n = len(blocks)
    options = subsets(n)
    def space(j):
        return span(v for i in j for v in blocks[i])
    def cost(j):
        return n - len(j) + len(space(j)).bit_length() - 1
    j = min(options, key=lambda a: (cost(a), len(a)))
    w = space(j)
    r = len(w).bit_length() - 1
    assert n - len(j) <= rank(v for b in blocks for v in b)
    # Check the proof's independent representatives by brute force.
    assert any(span(vs) == w for indices in combinations(j, r)
               for vs in product(*(blocks[i] for i in indices)))
    # Independent semantic check. Every prescribed combination of fiber
    # bits on the retained blocks realizes the entire joint image.
    for pattern in product((0, 1), repeat=len(j)):
        sums = {0}
        for bit, index in zip(pattern, j):
            u, v, t = blocks[index]
            delta = (u ^ v ^ t) if bit else 0
            sums = {x ^ y ^ delta for x in sums for y in (0, u, v, t)}
        assert sums == w
    return len(j), r


def check_protection():
    # Exhaust all 2 x 6 matrices, including rank-deficient maps.
    count = 0
    for entries in product(range(4), repeat=6):
        exercise_protection([entries[:3], entries[3:]])
        count += 1
    assert count == 4096
    rng = Random(2312)
    for _ in range(512):
        h = rng.randrange(1, 6)
        blocks = [tuple(rng.randrange(1 << h) for _ in range(3))
                  for i in range(rng.randrange(1, 7))]
        exercise_protection(blocks)
    # A naive maximal independent choice need not span the reserved block.
    assert exercise_protection([(1, 2, 0), (1, 0, 0)]) == (0, 0)
    print("Affine constraints: 4,096 exhaustive two-block maps and 512 seeded larger maps passed.")


def check_constants():
    # d=16 gives 6t raw and at least 5t clean blocks after correction.
    assert 13 * log2(2.719) + 4 * log2(768) - 24 * 3 < -10
    assert 0.95**512 < 2**-27
    assert (1 + 5 * 2**0.5 / 8) / 2 < 0.95
    assert 2 * 4 / 64 < 1 / 3
    print("Checked the local union bound, spectral power and block budget (d = 16).")


def check_sparse_rows():
    # A finite analogue with independent lists, not the enormous explicit
    # table. The fixture fixes the sample across Python versions. To recreate
    # on Python 3.14 use r = Random(12033), then r.sample(range(96), 32)
    # once for each row in order, sorting each drawn list.
    n = 288
    import json
    from pathlib import Path
    fixture = json.loads(Path(__file__).with_name("rows288.json").read_text())
    assert len(fixture) == n
    assert all(len(set(row)) == len(row) == 32 and 0 <= min(row) <= max(row) < n//3
               for row in fixture)
    columns = [sum(1 << (3*j+2) for j in row) for row in fixture]
    a = complete_diagonal(columns)
    inverse = inverse_matrix(a)
    for i in range(n):
        assert multiply(inverse, multiply(a, 1 << i)) == 1 << i
    rng = Random(2312288)
    for _ in range(512):
        x = rng.getrandbits(n)
        assert shear(multiply(inverse, multiply(a, shear(x, n//3))), n//3) == x
    # Discard every possible diagonal contact, including untoggled ones.
    rows = [(sum(1 << j for j in row), 1 << (i//3)) for i, row in enumerate(fixture)]
    m1 = min((a & ~x).bit_count() for a, x in rows)
    m2 = min(((a ^ b) & ~(x | y)).bit_count()
             for (a, x), (b, y) in combinations(rows, 2))
    m3 = min(((((a ^ b) & ~c) | (c & ~(a | b))) & ~(x | y | z)).bit_count()
             for (a, x), (b, y), (c, z) in combinations(rows, 3))
    assert (m1, m2, m3) == (31, 24, 17)
    assert m1 >= 5 and m2 >= 10 and m3 >= 15
    groups = sum(comb(n, k) for k in (1, 2, 3))
    print(f"288-bit example: inverse on 288 basis vectors, 512 full round trips; "
          f"{groups:,} row sets of sizes 1, 2, 3; private minima {m1}, {m2}, {m3}.")


def check_projection():
    # Six inputs. Each row reads the sheared coordinate of the OTHER block.
    # The small matrix imitates the wiring, not the asymptotic expansion.
    n = 6
    raw = [32, 32, 32, 4, 4, 4]
    a = complete_diagonal(raw)
    inv = inverse_matrix(a)
    c = Gates(n)
    def transform(bits):
        z = list(bits)
        for i in (0, 3):
            ab = c.gate((z[i], z[i+1]), lambda x, y: x & y)
            z[i+2] = c.gate((z[i+2], ab), lambda x, y: x ^ y)
        return z
    xs = list(range(1, n+1))
    u = c.layer(a, transform(xs))
    front_end = list(c.clauses)
    start = len(c.steps)
    output = transform(c.layer(inv, u))
    for x in range(64):
        v = c.values(x)
        assert tuple(v[y] for y in output) == tuple(v[j] for j in xs)
        middle = multiply(a, shear(x, 2))
        assert multiply(inv, middle) == shear(x, 2)
        fixed = {y: bool(v[y]) for y in u + [s[0] for s in c.steps[start:]]}
        assert project(c.clauses + pin(output, x), fixed) == project(front_end, fixed)
        assert project(front_end + pin(u, middle), {y: bool(v[y]) for y in u}) == project(front_end, fixed)
    trials = 0
    values = [multiply(a, shear(z, 2)) for z in range(64)]
    assert len(set(values)) == 64
    for mask in range(1, 64):
        for row in range(n):
            seen = {(v >> row & 1, dot(mask, z)) for z, v in enumerate(values)}
            assert len(seen) == 4
        for x in range(64):
            target = 1 ^ dot(mask, x)
            assert all(v != values[x] or dot(mask, z) != target for z, v in enumerate(values))
            trials += 1
    print(f"Six-bit circuit: 64 CNF projections, {trials:,} inconsistent queries, all single rows compatible.")


def apply_delta(p, i):
    # Return (M_i - I)p with sparse coefficient arithmetic in F_3.
    result = {}
    for exponent, c in p.items():
        if exponent[i] > 1:
            low = exponent[:i] + (1,) + exponent[i+1:]
            for key, value in ((low, c), (exponent, -c)):
                result[key] = (result.get(key, 0) + value) % 3
    return {k: v for k, v in result.items() if v}


def add(p, q):
    out = p.copy()
    for key, value in q.items():
        out[key] = (out.get(key, 0) + value) % 3
    return {k: v for k, v in out.items() if v}


def correct(p):
    down = {j for exp in p for j in subsets(len(exp))
            if all(exp[i] > 1 for i in j)}
    answer = {}
    for subset in down:
        q = p
        for i in subset:
            q = apply_delta(q, i)
        answer = add(answer, q)
    return answer


def check_arithmetic():
    rng = Random(12012)
    for _ in range(256):
        n = rng.randrange(1, 8)
        p = {tuple(rng.choice((0, 0, 1, 1, 2, 3, 5, 27)) for i in range(n)):
             rng.choice((1, 2)) for j in range(12)}
        expected = {}
        for e, c in p.items():
            expected = add(expected, {tuple(min(1, i) for i in e): c})
        assert correct(p) == expected
    # P_m is the sum of the interpolants of permutation matrices. Replace
    # every variable by its cube and then recover the entire polynomial.
    for m in (2, 3):
        p = {}
        for perm in permutations(range(m)):
            ones = {i*m+j for i, j in enumerate(perm)}
            for subset in subsets(m*m):
                if ones <= set(subset):
                    e = tuple(int(i in subset) for i in range(m*m))
                    p = add(p, {e: (-1)**(len(subset)-m)})
        cubed = {tuple(3*i for i in e): c for e, c in p.items()}
        assert correct(cubed) == p
    print("Repeated powers: 256 sparse polynomials and cubed permutation tests at m=2,3 recovered.")


def check_lists():
    # Exhaust all nonempty fibers on 3 input bits and all sound subsets
    # of masks a deterministic announcer could return. Explore every
    # order of independent row additions until the stopping rule fires.
    n = 3
    x = range(1 << n)
    active = cases = stops = 0
    for fiber in subsets(len(x))[1:]:
        eligible = [r for r in x if all(dot(r, z) for z in fiber)]
        assert len(eligible) * (1 << rank(fiber)) <= len(x)
        if eligible:
            active += 1
        for indices in subsets(len(eligible))[1:]:
            available = [eligible[i] for i in indices]
            cases += 1
            def descend(rows):
                nonlocal stops
                w = span(rows)
                if 2 * len(w) >= len(available):
                    solutions = [z for z in x if all(dot(z, r) for r in rows)]
                    assert set(fiber) <= set(solutions)
                    assert len(solutions)*len(available) <= 2*len(x)
                    stops += 1
                    return
                fresh = [r for r in available if r not in w]
                assert 2*len(fresh) >= len(available)
                for r in fresh:
                    descend(rows+[r])
            descend([])
    print(f"Preimage lists: 255 nonempty fibers, {active} with announcements, "
          f"{cases} nonempty sound policies, {stops} terminal histories.")


def check_origin():
    from verify_ips_degree import add, multiply, candidate, variables, evaluate
    one = {(0, 0): 1}
    xs = variables(2)
    boolean = [add(x, multiply(x, x), -1) for x in xs]
    basis = [(0, 0), (1, 0), (0, 1), (2, 0), (1, 1), (0, 2)]
    built = false = 0
    for coefficients in product(range(3), repeat=len(basis)):
        a = coefficients[0]
        f = {m: c for m, c in zip(basis, coefficients) if c}
        if not a:
            assert evaluate(f, (0, 0)) == 0
            continue
        s = add({}, f, pow(a, -1, 3))
        for i, b in enumerate(boolean):
            s = add(s, b, -s.get(basis[i+1], 0))
        roots = [z for z in product(range(2), repeat=2) if evaluate(f, z) == 0]
        false += bool(roots)
        built += 1
        for d in range(1, 6):
            value = candidate(one, s, d)
            assert all(sum(m) >= 2*d for m in add(value, one, -1))
            assert all(evaluate(value, z) == 0 for z in roots)
    print(f"Origin test: 729 quadratics, {built} constructions, {false} with Boolean roots; d=1..5.")


def check_decoder():
    # Group guesses by the first mask sum. Recompute all majority votes.
    counts = {}
    for z in range(4):
        for flip in (None, 0, 1, 2, 3):
            table = [dot(z, i) ^ (i == flip) for i in range(4)]
            hits = 0
            for samples in product(range(4), repeat=6):
                # Here enumerate all guesses using packed 63-bit vote masks.
                row1, row2 = (sum(((v >> i) & 1) << j for j, v in enumerate(samples))
                              for i in (0, 1))
                u, v = CHAR[row1], CHAR[row2]
                masks = (ALL ^ (u | v), u & ~v, v & ~u, u & v)
                a, b = [sum(masks[i] for i in range(4) if table[i ^ e]) for e in (1, 2)]
                hits += any(((a ^ guess).bit_count() >= 32) + 2*((b ^ guess).bit_count() >= 32) == z
                            for guess in CHAR)
            counts[z, flip] = hits
    assert all(c == (4096 if f is None else 4032 if f in (1, 2) else 3970)
               for (z, f), c in counts.items())
    print("Decoder: 81,920 cases; the three hit counts are 4,096, 4,032, 3,970.")


ALL = (1 << 63) - 1
CHAR = [sum(dot(b, i) << (i-1) for i in range(1, 64)) for b in range(64)]

if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Assertions are disabled. Use plain python3.")
    check_lists()
    check_origin()
    check_fibers()
    check_protection()
    check_constants()
    check_projection()
    check_sparse_rows()
    check_arithmetic()
    check_decoder()
