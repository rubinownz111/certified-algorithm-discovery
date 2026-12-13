"""Finite algebra checks for Graph Restrictions for Threshold Proof Reuse.
Python 3.10+, standard library. These are not cryptographic implementations.
"""
from itertools import combinations, combinations_with_replacement, product
from math import comb


class K:
    def __init__(self, order, mod=None):
        self.order = order
        self.mod = mod
        self.add = [[self._add(x, y) for y in range(order)] for x in range(order)]
        self.mul = [[self._mul(x, y) for y in range(order)] for x in range(order)]
        self.neg = [row.index(0) for row in self.add]
        self.inv = [0] + [row.index(1) for row in self.mul[1:]]
        self.p = 2 if mod else order

    def _add(self, x, y):
        return x ^ y if self.mod else (x + y) % self.order

    def _mul(self, x, y):
        if not self.mod:
            return x * y % self.order
        z = 0
        while y:
            if y & 1:
                z ^= x
            x <<= 1
            if x >= self.order:
                x ^= self.mod
            y >>= 1
        return z

    def power(self, x, a):
        y = 1
        for _ in range(a):
            y = self.mul[y][x]
        return y

    def dot(self, u, v):
        out = 0
        for x, y in zip(u, v, strict=True):
            out = self.add[out][self.mul[x][y]]
        return out

    def reduce(self, rows, n):
        """Return a row-echelon dictionary with unit pivots."""
        basis = {}
        for row in rows:
            x = list(row)
            for j in range(n):
                if not x[j]:
                    continue
                if j not in basis:
                    scale = self.mul[self.inv[x[j]]]
                    basis[j] = [scale[z] for z in x]
                    break
                times = self.mul[self.neg[x[j]]]
                x = [self.add[a][times[b]] for a, b in zip(x, basis[j])]
            else:
                assert not any(x)
        return basis

    def solve(self, rows, rhs):
        n = len(rows[0])
        pivots = self.reduce(([*a, b] for a, b in zip(rows, rhs, strict=True)), n)
        result = [0] * n
        for j in sorted(pivots, reverse=True):
            v = pivots[j]
            result[j] = self.add[v[-1]][self.neg[self.dot(v[:-1], result)]]
        return result


class Grid:
    def __init__(self, field, q, d, b, t, extra=0):
        self.k, self.q, self.b = field, q, b
        L = q*d+b+t-1
        self.r = L+1+extra
        assert self.r <= field.order
        data = [(a, q) for a in range(t, t+b)]
        self.terms = data + [(a, j) for j in range(q+1)
                             for a in range(L-d*j+1) if (a, j) not in data]
        self.cells = {(x, y, z): self.cell(x, y, z) for x in range(self.r)
                      for y in range(field.order) for z in range(q+1)}

    def cell(self, x, y, h):
        # Coefficient of U^h in X^a (Y+U)^j evaluated at (x,y).
        k = self.k
        return [0 if j < h else k.mul[comb(j, h) % k.p][
            k.mul[k.power(x, a)][k.power(y, j-h)]] for a, j in self.terms]

    def path(self, coefficients):
        k = self.k
        return tuple(k.dot(coefficients, [k.power(x, a) for a in range(len(coefficients))])
                     for x in range(self.r))

    def view(self, paths):
        # Repetitions here represent successive Hasse coefficients.
        return [self.cells[x, y, paths[:i].count(path)]
                for i, path in enumerate(paths) for x, y in enumerate(path)]

    def ambiguity(self, rows):
        k, n = self.k, len(self.terms)
        total = len(k.reduce(rows, n))
        masks = len(k.reduce((row[self.b:] for row in rows), n-self.b))
        return self.b - total + masks


def four():
    k = K(4, 0b111)
    grid = Grid(k, 3, 1, 1, 0)
    paths = [grid.path(p) for p in product(range(4), repeat=2)]
    parallel = [grid.path([i, 0]) for i in range(3)]
    curved = [grid.path([k.mul[i][i], i]) for i in range(4)]
    points = lambda group: {(x, y) for path in group for x, y in enumerate(path)}
    assert len(points(parallel)) == 12 and len(points(curved)) == 10
    assert grid.ambiguity(grid.view(parallel)) == 1
    assert grid.ambiguity(grid.view(curved)) == 0
    print("GF(4) separation: 12 cells hide, 10 cells recover.")
    for size in range(1, 5):
        count = plain = 0
        for group in combinations_with_replacement(paths, size):
            rows = grid.view(group)
            assert grid.ambiguity(rows) == (size < 4)
            if size == 4:
                assert len(k.reduce(rows, len(grid.terms))) == 10
            count += 1
            plain += len(set(group)) == size
        assert plain == comb(16, size)
        print(f"GF(4) weight {size}: {count} profiles, including {plain} unweighted.")


def eight():
    k = K(8, 0b1011)
    g = Grid(k, 2, 1, 2, 1)
    paths = [g.path(p) for p in product(range(8), repeat=2)]
    cases = 0
    for a, b in combinations(paths, 2):
        rows = g.view([a, b])
        # One off-graph value per selected row. Some trials reveal entire rows.
        cells = [g.cells[x, next(y for y in range(8) if y not in (a[x], b[x])), 0]
                 for x in range(g.r)]
        for h in range(4):
            extra = cells[:h]
            if h:
                extra = [g.cells[0, y, 0] for y in range(8)] + cells[1:h]
            assert g.ambiguity(rows + extra) == max(0, 2-max(0, h-1))
            cases += 1
    print(f"GF(8) leakage: {cases} rank checks, including all {comb(64,2)} pairs.")


def decode(k, values, length, u):
    """Welch-Berlekamp for messages of degree < length."""
    rows, rhs = [], []
    for x, y in enumerate(values):
        if y is None:
            continue
        rows.append([k.power(x, j) for j in range(length+u)] +
                    [k.mul[k.neg[y]][k.power(x, j)] for j in range(u)])
        rhs.append(k.mul[y][k.power(x, u)])
    sol = k.solve(rows, rhs)
    numerator, locator = sol[:length+u], sol[length+u:]+[1]
    out = [0]*length
    for j in range(length-1, -1, -1):
        out[j] = numerator[j+u]
        for i, c in enumerate(locator):
            numerator[j+i] = k.add[numerator[j+i]][k.neg[k.mul[c][out[j]]]]
    assert not any(numerator)
    return out


def eleven():
    k = K(11)
    g = Grid(k, 2, 1, 2, 1, extra=3)
    paths = [g.path(p) for p in [(5, 1), (4, 2), (3, 3)]]
    coeffs = [(3*j+1) % 11 for j in range(len(g.terms))]
    cleaned = []
    cases = 0
    for path in paths:
        actual = [k.dot(row, coeffs) for row in g.view([path])]
        for gone in range(8):
            for changed in [j for j in range(8) if j != gone]:
                for amount in range(11):
                    noisy = actual.copy()
                    noisy[gone] = None
                    noisy[changed] = (noisy[changed]+amount) % 11
                    message = decode(k, noisy, 5, 1)
                    result = [k.dot(message, [k.power(x, a) for a in range(5)])
                              for x in range(8)]
                    assert result == actual
                    cases += 1
        cleaned.extend(result)
    assert k.solve(g.view(paths), cleaned) == coeffs
    print(f"GF(11) decoding: {cases} erasure/error cases, full coefficients recovered.")


def size_check():
    n, q = 128, 8
    for name, r, width, bits in [
        ('counting', (q+1)**2*n, 16384, 28),
        ('graph', q*15+48, 256, 8),
        ('graph with leakage and damage', q*15+48+16+8+2*4, 256, 8)
    ]:
        d = r*width
        if name == 'counting':
            assert width == 1 << (r-1).bit_length() and d.bit_length() == bits
        else:
            assert width == 1 << bits and r <= width
        assert (d*bits) < (1 << n)
        total = 4*n*n+4*n*(d+1)+8*n*d*bits
        print(f"{name}: {r:,} rows, {d:,} cells, {total:,} public bits before CNF.")


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit("Run without -O, assertions are required.")
    four()
    eight()
    eleven()
    size_check()
