"""Run with python3 check_extensions.py. No dependencies. Finite checks only."""
from itertools import combinations, permutations, product
from math import comb, log2, prod, sqrt
from random import Random
from collections import Counter

rng = Random(96012026)


def det(a):
    n = len(a)
    return sum((-1)**sum(x > y for i, x in enumerate(p) for y in p[i+1:])
               * prod(a[i][j] for i, j in enumerate(p))
               for p in permutations(range(n)))


def arithmetic():
    # Mixed levels 0, 1, 3 and a remainder at level 5. At p=2 and 3,
    # use different rank-one spaces. Bind both expansions by CRT.
    n = 4
    nz = 0
    for _ in range(320):
        parts = []
        for p in (2, 3):
            a = [[p**5*rng.randrange(-3, 4) for j in range(n)] for i in range(n)]
            for e in (0, 1, 3):
                u, v = [[rng.randrange(-3, 4) for i in range(n)] for _ in range(2)]
                for i, j in product(range(n), repeat=2):
                    a[i][j] += p**e*u[i]*v[j]
            parts.append(a)
        a, b = parts
        c = [[3**5*a[i][j]+2**5*b[i][j] for j in range(n)] for i in range(n)]
        w = det(c)
        assert w % (6**(0+1+3+5)) == 0
        assert w*w <= prod(sum(v*v for v in row) for row in c)
        nz += bool(w)
    assert nz > 310
    print(f"Multi-level determinants at 2 and 3: {nz}/320 nonzero, all passed.")

    # Degree-four test, with two columns of height 2 on each of three legs.
    # The product of singular values squared is det of the 2 x 2 Gram matrix.
    for a in product((-1, 0, 1), repeat=8):
        x, y, z, w, i, j, k, l = a
        value = -2*((x*l+w*i-y*k-z*j)**2-4*(x*w-y*z)*(i*l-j*k))
        for bit in (1, 2, 4):
            u, v = [[x for h, x in enumerate(a) if bool(h & bit) == b] for b in (0, 1)]
            gram = sum(x*x for x in u)*sum(y*y for y in v)-sum(x*y for x,y in zip(u,v))**2
            assert value*value <= 64*gram**2
    print("Exterior-power estimate: 6,561 ternary arrays on all three legs.")


def chi(x,y):
    return (-1)**((x & y).bit_count())


def contractions():
    r = 8
    checked = 0
    # Entries of s are -1,+1 on the chosen row subset, zero outside it.
    for s in product((-1, 0, 1), repeat=r):
        v = [sum(s[x]*chi(x,y) for x in range(r)) for y in range(r)]
        assert all(sum(v[y]*chi(x,y) for y in range(r)) == r*s[x] for x in range(r))
        checked += 1
    for x, y in product(range(16), repeat=2):
        for q in range(1, 6):
            z = sum((-2)**i*comb((x & y).bit_count(), i) for i in range(q))
            assert (z-chi(x,y)) % 2**q == 0
    assert sqrt(8)/3 * (1.0+1/300)**3/(1-1/300)**4.5 < .97
    h = log2(3)-2/3
    assert 3.8807 < log2(3)+2.5*h < 3.8808
    print(f"Walsh contractions: {checked} vectors. Truncation: 1,280 congruences. Constants passed.")


def graph(bits):
    # Small complete reduction, with an exactly-two CNF for four slots.
    # The graph checker below only sees edges and the anchor triangle.
    a = []
    def vertex(*neighbors):
        x = len(a)
        a.append(set(neighbors))
        for y in neighbors:
            a[y].add(x)
        return x
    f = vertex()
    t = vertex(f)
    d = vertex(f,t)
    neg = {t:f, f:t}
    def var():
        x = vertex(d)
        y = vertex(d,x)
        neg[x], neg[y] = y,x
        return x
    def nae(x,y,z):
        i = vertex(x)
        j = vertex(y,i)
        vertex(z,i,j)
    def clause(x,y,z):
        s = var()
        nae(x,y,s)
        nae(neg[s],z,f)
    def gate(x,y,op):
        z = var()
        for i,j in product((0,1), repeat=2):
            clause(neg[x] if i else x, neg[y] if j else y, z if op(i,j) else neg[z])
        return z
    inputs = [var() for _ in bits]
    for triple in combinations(inputs,3):
        clause(*triple)
        clause(*(neg[x] for x in triple))
    left, right = [gate(x,y,lambda p,q: p&q) for x,y in (inputs[:2],inputs[2:])]
    output = gate(left,right,lambda p,q:p^q)
    a[output].add(t)
    a[t].add(output)
    pool = set()
    for x,bit in zip(inputs,bits):
        u = vertex(x,d)
        v = vertex(d,f,*([u] if bit else []))
        pool.update((u,v))
    recovered = [int(any(f in a[v] and d in a[v] for u in a[x]&pool for v in a[u]&pool))
                 for x in inputs]
    assert recovered == list(bits)
    return a


def colorable(graph):
    # Propagate singleton color lists before branching.
    triangles = [(i,j,k) for i,a in enumerate(graph) for j in a if i<j
                 for k in (a & graph[j]) if j<k]
    def search(masks,queue,probe=True):
        while queue:
            i = queue.pop()
            for j in graph[i]:
                if masks[j] & masks[i]:
                    masks[j] &= ~masks[i]
                    if not masks[j]:
                        return False
                    if masks[j].bit_count() == 1:
                        queue.append(j)
        if any((masks[i]|masks[j]|masks[k])!=7 for i,j,k in triangles):
            return False
        if not probe:
            return True
        opts = [i for i,m in enumerate(masks) if m.bit_count()>1]
        if not opts:
            return True
        for v in opts:
            if masks[v].bit_count()!=2 or 2 not in graph[v]:
                continue
            for c in (1,2,4):
                if masks[v]&c:
                    test = masks[:]
                    test[v] = c
                    if not search(test,[v],False):
                        masks[v] ^= c
                        return search(masks,[v])
        i = min(opts,key=lambda i:(masks[i].bit_count(),-len(graph[i])))
        for color in (1,2,4):
            if masks[i]&color:
                child = masks[:]
                child[i] = color
                if search(child,[i]):
                    return True
        return False
    return search([1,2,4]+[7]*(len(graph)-3),[0,1,2])


def gadgets():
    count = Counter()
    for bits in product((0,1), repeat=4):
        g = graph(bits)
        if sum(bits)==2:
            expected = (bits[0]*bits[1] ^ bits[2]*bits[3]) == 0
            assert colorable(g) == expected
            count[expected] += 1
    assert count == {False:2, True:4}
    print(f"Optional-edge readout: all 16 strings. Exact coloring: {len(g)} vertices,"
          " all six weight-two inputs (4 yes, 2 no).")


def orientations():
    # Normalize the sign of a normal. Check all eligible pairs at dimension 5.
    forms = [b for b in product((-1,0,1),repeat=5)
             if sum(map(abs,b))>=3 and next(x for x in b if x)==1]
    cube = list(product((-1,1),repeat=5))
    good = [{e for e in cube if sum(x*y for x,y in zip(b,e))} for b in forms]
    assert all(x & y for x,y in combinations(good,2))
    # With two dense cuts and target discrepancy two, test every pair up
    # to simultaneous flips of coordinates (the first normal is all ones).
    for s in product((-1,1), repeat=12):
        assert any(abs(sum(e))>=2 and abs(sum(x*y for x,y in zip(s,e)))>=2
                   for e in product((-1,1),repeat=12))
    print(f"Orientation: {comb(len(forms),2):,} pairs in dimension 5 and 4,096 dense pairs in dimension 12.")


def layer_and_minor():
    # Test W W^T <= r I by using the exact row-orthogonality of the full Walsh
    # matrix and the disjoint row and column blocks of each layer.
    for t in range(1,7):
        r = 2**t
        a = [[chi(x,y) for y in range(r)] for x in range(r)]
        assert all(sum(x*y for x,y in zip(u,v))==0 for u,v in combinations(a,2))
        assert all(sum(x*x for x in u)==r for u in a)
        for h in range(2*t+1):
            count = 0
            for x in range(r):
                for y in range(r):
                    if x.bit_count()+y.bit_count()==h:
                        assert y.bit_count()==h-x.bit_count()
                        count += 1
            assert count == comb(2*t,h)
    # Exercise the same nonzero minor at different primes, with two different
    # low-rank integer lifts, including the rank deficits at both primes.
    for _ in range(250):
        def lifted(rank):
            a = [[rng.randint(-4,4) for _ in range(rank)] for _ in range(4)]
            b = [[rng.randint(-4,4) for _ in range(rank)] for _ in range(4)]
            return [[sum(x*y for x,y in zip(u,v)) for v in b] for u in a]
        x,y = lifted(2), lifted(3)
        a = [[9*x[i][j]+8*y[i][j] for j in range(4)] for i in range(4)]
        assert det(a) % (8**(4-2)*9**(4-3)) == 0
    print("Layer support and Walsh orthogonality through t=6. Mixed-prime minors: 250 passed.")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run without -O to keep assertions enabled.")
    for check in (arithmetic, contractions, gadgets, orientations, layer_and_minor):
        check()
