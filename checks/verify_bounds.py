"""Finite checks for Sections 3.14–3.16 and 9.4–9.5. No crypto primitives."""
from fractions import Fraction as F
from itertools import combinations, combinations_with_replacement, permutations, product
from math import comb, factorial, isclose, log2, prod, sqrt

from check_graph_sharing import K


def public_length():
    """Enumerate good subdistributions on disjoint supports plus an arbitrary bad key."""
    count = 0
    keys = range(4)
    for bad in (F(0), F(1, 64)):
        # Three equal portions of good mass per secret, with repetitions allowed.
        values = [tuple((1-bad)*s.count(i)/3 for i in keys)
                  for s in combinations_with_replacement(keys, 3)]
        for a, b in product(values, repeat=2):
            if any(x*y for x, y in zip(a, b)):
                continue
            for i, j in product(keys, repeat=2):
                laws = [[x + (bad if t == place else 0) for t, x in enumerate(row)]
                        for place, row in [(i, a), (j, b)]]
                for tries in (1, 2, 4):
                    gap = sum((laws[z][v] - laws[1-z][v]) *
                              (1-(1-laws[z][v])**tries)
                              for z in (0, 1) for v in keys)/2
                    assert gap >= tries*(1-bad)**2/(2+tries) - (tries+1)*bad
                    if tries == 1:
                        # Prefix of the key inventory, ordered by encoded length.
                        for limit in keys:
                            mass = sum(row[t] for row in laws for t in range(limit+1))/2
                            assert max(0, mass-bad)**2 <= (limit+1)*(gap+2*bad)/2
                    count += 1
    print(f"Public length: {count:,} exact collision bounds with two secrets.")


def weighted_recovery():
    """Check the local disclosure map on polynomial coefficients, including its constant."""
    k = K(8, 0b1011)
    q = 3
    counts = []
    for total in range(1, q+2):
        n = 0
        for points in combinations_with_replacement(range(1, 8), total):
            matrix = []
            for pos, x in enumerate(points):
                j = points[:pos].count(x)
                matrix.append([0 if i < j or not (comb(i, j) % 2)
                               else k.power(x, i-j) for i in range(q+1)])
            random_part = [row[1:] for row in matrix]
            assert len(k.reduce(matrix, q+1)) == total
            assert len(k.reduce(random_part, q)) == min(total, q)
            n += 1
        counts.append(n)
    # Distinct constants can interpolate to a third constant if openings are unbound.
    assert K(5).solve([[1, 1], [1, 2]], [0, 1]) == [4, 1]
    print(f"Weighted sharing: {counts} profiles at weights 1–4. Mixed-opening example passed.")


def overlapping_populations():
    """Compute what the shares reveal about u for every subset of five addresses."""
    k = K(8, 0b1011)
    a, b = {1, 2, 3}, {2, 3, 4, 5}
    qualified = 0
    for mask in range(32):
        chosen = {x for x in range(1, 6) if mask >> (x-1) & 1}
        # Variables in order: u, v, slope on A, slope on B, quadratic term on B.
        rows = [[0, 1, x, 0, 0] for x in chosen & a]
        rows += [[1, 1, 0, x, k.mul[x][x]] for x in chosen & b]
        learns = len(k.reduce(rows, 5)) - len(k.reduce([r[1:] for r in rows], 4))
        assert learns == int(len(chosen & a) >= 2 and len(chosen & b) >= 3)
        qualified += learns
    print(f"Overlapping populations: 32 subsets, {qualified} qualifying sets.")


def intermediate_fields():
    """Check split fibers, translation invariance and orbit evaluation in the second level."""
    k = K(16, 0b10011)
    field = range(16)
    trace = lambda x: x ^ k.power(x, 4)
    points = []
    for x in field:
        if trace(x):
            rhs = k.mul[k.power(x, 5)][k.inv[trace(x)]]
            fiber = [y for y in field if trace(y) == rhs]
            assert len(fiber) == 4 and all(trace(y) for y in fiber)
            points.extend((x, y) for y in fiber)
    assert len(points) == 48
    orbits = [(x, y) for x, y in points if not y % 2]
    assert len(orbits) == 24 and all((x, y ^ 1) in points for x, y in orbits)

    def row(x, y, degree):
        return [k.mul[k.power(x, i)][k.power(y, j)]
                for i in range(degree+1) for j in range(4)]

    for degree in range(12):
        width = 4*(degree+1)
        assert len(k.reduce([row(x, y, degree) for x, y in points], width)) == width
        differences, invariant = [], []
        for x, y in orbits:
            v, w = row(x, y, degree), row(x, y ^ 1, degree)
            differences.append([a ^ b for a, b in zip(v, w)])
            # y^2+y is invariant under the order-two subgroup.
            assert (k.power(y, 2) ^ y) == (k.power(y ^ 1, 2) ^ (y ^ 1))
            invariant.append([z for i in range(0, width, 4)
                              for z in (v[i], v[i+1] ^ v[i+2])])
        assert width - len(k.reduce(differences, width)) == width//2
        assert len(k.reduce(invariant, width//2)) == width//2
    print("GF(16): 48 split points, 24 translation orbits, 12 evaluation spaces.")


def tower_parameters():
    cases = intermediate = 0
    for n in (1, 8, 31, 128, 511, 1024, 65536, 10**7):
        for q in (*range(1, 65), 128, 256, 1024, n, n*n):
            ell = 1 << (2*(q+2)).bit_length()
            h = 2*(ell.bit_length()-1)
            k, b = (n+h-1)//h, (3*n+h-1)//h
            for t in (0, 1, n, q*n):
                goal = 2*(q*k+b+t)
                size = ell*(ell-1)
                levels = 0
                while size < goal:
                    levels += 1
                    size *= 2
                intermediate += int(levels % (h//2) != 0)
                genus_bound = size//(ell-1)
                assert q*(k+genus_bound-1)+t+2*genus_bound-1+b < size
                assert size <= max(ell*(ell-1), 2*goal)
                cases += 1
    assert intermediate > 0
    print(f"Tower parameters: {cases:,} cases including {intermediate:,} intermediate choices.")


def weighted_states():
    """Compare sums over states with direct enumeration on a mixed-color board."""
    m = 6
    cols = range(m)
    color = lambda i, j: (i+j) % 3
    atoms = [dict() for _ in range(3)]
    for i in range(3):
        cells = [(a, b) for a, b in product(cols, repeat=2) if color(a, b) == i]
        for (a, b), (c, d) in combinations(cells, 2):
            if a != c and b != d:
                state = (1 << a) | (1 << c) | (1 << (m+b)) | (1 << (m+d))
                atoms[i][state] = atoms[i].get(state, 0)+1
    full = (1 << (2*m))-1
    edges = [(a, b, full ^ a ^ b) for a, b in product(*atoms[:2])
             if not a & b and (full ^ a ^ b) in atoms[2]]
    typed = sum(all(sum(color(i, p[i]) == c for i in cols) == 2 for c in range(3))
                for p in permutations(cols))
    assert sum(prod(atoms[i][s] for i, s in enumerate(e)) for e in edges) == typed
    assert max(max(d.values()) for d in atoms) > 1
    L = 10
    c = F(factorial(4), factorial(6))
    U = factorial(6)*c**3
    weights = [{s: L*c*d for s, d in counts.items()} for counts in atoms]
    assert all(0 < w <= 1 for row in weights for w in row.values())
    prob = lambda e: prod(weights[i][s] for i, s in enumerate(e))
    M = sum(prob(e) for e in edges)
    assert M == F(typed, factorial(m))*L**3*U
    pairs = F(0)
    for e in edges:
        for i, s in enumerate(e):
            conditional = sum(prob(f)/weights[i][s] for f in edges if f[i] == s and f != e)
            assert conditional <= L**2*U
            pairs += prob(e)*conditional
    assert pairs <= 3*M*L**2*U
    print(f"Weighted states: {len(edges)} edges, {typed} permutations of type (2,2,2).")


def progression_hashes():
    # Three entire rows, one per group. Absorb the fixed row weights in the offsets.
    edges = list(permutations(range(3)))
    p = 5
    subset = {0, 1}
    assert all(x == y == z for x, y, z in product(subset, repeat=3)
               if (x+y-2*z) % p == 0)
    counts = dict.fromkeys(edges, 0)
    pairs = {(e, f): 0 for e, f in combinations(edges, 2)
             if any(x == y for x, y in zip(e, f))}
    total = largest = 0
    for u, v, *w in product(range(p), repeat=5):
        total += 1
        retained = set()
        for e in edges:
            a, b, c = e
            hashes = ((u+w[a]) % p, (v+w[b]) % p,
                      ((u+v+sum(w)-w[c])*pow(2, -1, p)) % p)
            if set(hashes) <= subset:
                assert len(set(hashes)) == 1
                retained.add(e)
                counts[e] += 1
        isolated = retained.copy()
        for e, f in pairs:
            if e in retained and f in retained:
                pairs[e, f] += 1
                isolated.difference_update([e, f])
        largest = max(largest, len(isolated))
        for e, f, g in product(isolated, repeat=3):
            assert (len({e[0], f[1], g[2]}) == 3) == (e == f == g)
    assert set(counts.values()) == {total*len(subset)//p**2}
    assert set(pairs.values()) == {total*len(subset)//p**3}
    assert largest >= 2
    print(f"Progression hashing: {total:,} choices, edge and incident-pair laws verified.")


def geometry():
    sigma = (3*sqrt(3)-sqrt(7))/4
    t = sigma/(4*sqrt(1-sigma*sigma/4))
    d = sqrt(3)/2-t
    assert isclose(sigma*d+sqrt(1+4*t*t), 1.5, abs_tol=1e-14)
    assert isclose(4*t/sqrt(1+4*t*t), sigma, abs_tol=1e-14)
    for j in range(10001):
        x = j/20000
        assert (sqrt(3)/2-x)*sigma + sqrt(1+4*x*x) >= 1.5-1e-14
    assert log2(1+9/1024)+1/257 < .017
    assert sigma-3*.017/(d*(1-.017)) > .56
    assert isclose(log2(3)-2/3-log2(3/2), 1/3, abs_tol=1e-14)
    print(f"Planar comparison: sigma={sigma:.9f}, height={t:.9f}, rate={sigma*log2(1.5):.9f}.")


def diagonal_over_two():
    """Over GF(2) check the projection argument on the diagonal of order three."""
    k = K(2)
    vectors = list(product(range(2), repeat=3))
    spaces = {}
    for size in range(4):
        for generators in combinations(vectors[1:], size):
            orthogonal = tuple(v for v in vectors if all(k.dot(v, w) == 0 for w in generators))
            spaces[orthogonal] = len(k.reduce(generators, 3))
    assert len(spaces) == 16
    checked = 0
    for a, b, c in product(spaces, repeat=3):
        if spaces[a]+spaces[b]+spaces[c] < 3:
            assert any(sum(x*y*z for x, y, z in zip(u, v, w)) % 2
                       for u, v, w in product(a, b, c))
            checked += 1
    print(f"Diagonal order three: {checked} subspace triples of total dimension below three.")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Assertions must be enabled.")
    public_length()
    weighted_recovery()
    overlapping_populations()
    intermediate_fields()
    tower_parameters()
    weighted_states()
    progression_hashes()
    geometry()
    diagonal_over_two()
