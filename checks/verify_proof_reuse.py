"""Exact small checks for Sections 3.3 to 3.8. Python 3.10+.

The test functions below are intentionally tiny finite tables. They provide no
cryptographic security. No circuits or Resolution proof lower bounds are assumed
in the computations. A certificate here is a witness for the inner relation.
"""
from collections import Counter
from functools import lru_cache
from itertools import combinations, product
from random import Random


def check_selectors():
    # Test the incidence part Ref-3 in every local truth assignment.
    # The common clause literals are always present. Only a and ~a vary.
    cases = 0
    for u, enable, weak, positive, negative, common in product(range(2), repeat=6):
        base = not (enable and weak) or common
        pos = not (enable and weak) or positive
        neg = not (enable and weak) or negative
        guarded = base and (not u or pos) and (u or neg)
        direct = not (enable and weak) or (common and (positive if u else negative))
        assert guarded == direct
        cases += 1
    print(f"Ref-3 selector, {cases} local truth assignments.")


def check_shifts():
    # One-bit seeds, one-bit keys, four-bit strings. Include both constant
    # output tables and both orders of every two-element range.
    cases = bad = 0
    for g in product(range(16), repeat=2):
        differences = {x ^ y for x in g for y in g}
        for t in range(16):
            valid = [set(g), {v ^ t for v in g}]
            assert bool(valid[0] & valid[1]) == (t in differences)
            if t not in differences:
                for v in range(2):
                    for a, unused in product(range(2), range(16)):
                        slots = [None, None]
                        slots[v], slots[1-v] = g[a], unused
                        assert slots[v] in g
                        if unused not in g:
                            assert [b for b in (0, 1) if slots[b] in g] == [v]
            bad += t in differences
            cases += 1
        assert len(differences) <= 4
    print(f"Shift binding, {cases} table/matrix pairs, {bad} ambiguous.")


def remainder(a, b):
    while a.bit_length() >= b.bit_length():
        a ^= b << (a.bit_length() - b.bit_length())
    return a


@lru_cache(None)
def modulus(h):
    for f in range(1 << h, 2 << h):
        if all(remainder(f, d) for d in range(2, 2 << (h // 2))):
            return f
    raise AssertionError("No irreducible polynomial")


class Field:
    def __init__(self, h):
        self.h, self.size, self.mod = h, 1 << h, modulus(h)

    def mul(self, a, b):
        value = 0
        while b:
            if b & 1:
                value ^= a
            b >>= 1
            a <<= 1
            if a & self.size:
                a ^= self.mod
        return value

    def evaluate(self, coefficients, x):
        y = 0
        for c in reversed(coefficients):
            y = self.mul(y, x) ^ c
        return y

    @lru_cache(None)
    def inverse(self, a):
        assert a
        v, k = 1, self.size - 2
        while k:
            if k & 1:
                v = self.mul(v, a)
            a = self.mul(a, a)
            k >>= 1
        return v

    def at_zero(self, shares):
        total = 0
        for x, value in shares.items():
            for y in shares:
                if x != y:
                    value = self.mul(value, self.mul(y, self.inverse(x ^ y)))
            total ^= value
        return total


def grid(n, q):
    rows = n * (q + 1)**2
    field = Field((rows - 1).bit_length())
    subsets = []
    for x in range(1 << n):
        coeffs = tuple(x >> i & 1 for i in range(n))
        subsets.append({t * field.size + field.evaluate(coeffs, t) for t in range(rows)})
    return subsets, rows, rows * field.size, q * rows + 1


def check_all_unions():
    cases = families = 0
    for n in range(1, 6):
        for q in range(1, min(4, (1 << n) - 1) + 1):
            sets, r, d, tau = grid(n, q)
            payload_symbols = (3*n + d.bit_length()-1)//d.bit_length()
            packed_threshold = q*r + payload_symbols
            assert packed_threshold <= (q+1)*r - q*(q+1)*(n-1)//2
            assert all(len(s) == r and max(s) < d for s in sets)
            assert all(len(a & b) < n for a, b in combinations(sets, 2))
            for k in (q, q+1):
                for group in combinations(sets, k):
                    union = set().union(*group)
                    assert (len(union) >= tau) == (k == q+1)
                    assert (len(union) >= packed_threshold) == (k == q+1)
                    cases += 1
            families += 1
    print(f"Polynomial graphs, {families} families, {cases} boundary unions.")


def check_adaptive():
    # Over GF(4), degree 2 and any two of the three nonzero evaluation points.
    # Exhaust all deterministic second-index policies based on the first value.
    field = Field(2)
    policies = total = 0
    for first in (1, 2, 3):
        for policy in product((1, 2, 3), repeat=4):
            lazy = Counter((a, policy[a], a if policy[a] == first else b)
                           for a, b in product(range(4), repeat=2))
            for secret in range(4):
                real = Counter()
                for b, c in product(range(4), repeat=2):
                    vals = {x: field.evaluate([secret, b, c], x) for x in (1, 2, 3)}
                    assert field.at_zero(vals) == secret
                    a = vals[first]
                    real[a, policy[a], vals[policy[a]]] += 1
                    total += 1
                assert real == lazy
            policies += 1
    print(f"Adaptive sharing, {policies} policies, {total} transcripts with multiplicity.")


def check_packing():
    # Two data symbols and two independent random symbols over GF(8).
    # Test every pair of observations and every four-point reconstruction.
    f = Field(3)
    points = range(1, 8)
    pairs, recoveries = 0, 0
    for m0, m1 in product(range(8), repeat=2):
        words = []
        for a, b in product(range(8), repeat=2):
            word = {t: f.evaluate([m0, m1, a, b], t) for t in points}
            words.append(word)
            for subset in combinations(points, 4):
                const = f.at_zero({t: word[t] for t in subset})
                linear = f.at_zero({t: f.mul(word[t] ^ const, f.inverse(t))
                                    for t in subset[:3]})
                assert (const, linear) == (m0, m1)
                recoveries += 1
        for x, y in combinations(points, 2):
            assert len({(w[x], w[y]) for w in words}) == 64
            pairs += 1
    print(f"Packed sharing, {pairs} full projections, {recoveries} reconstructions.")


def check_certificates():
    # Miniature analogue of the public verifier, including share selectors and
    # the private message. GF(8), 7 slots, threshold 3. Any two of three graphs
    # cover at least three slots. Use a noninjective toy G with disjoint shifts.
    rng = Random(1337)
    field = Field(3)
    sets = [{1, 2}, {1, 3}, {2, 4}]
    g = [0, 0, 1, 1]
    shift = 2
    cases = rejected = 0
    for payload in (0, 1):
        pairs = [(payload, rng.randrange(4))]
        pairs.extend((rng.randrange(2), rng.randrange(4)) for _ in range(4))
        public = [g[a] ^ (shift * k) for k, a in pairs]
        packed = [k * 4 + a for k, a in pairs]
        polys = [[m, rng.randrange(8), rng.randrange(8)] for m in packed]
        shares = {j: tuple(field.evaluate(poly, j) for poly in polys) for j in range(1, 5)}
        slots, seeds = {}, {}
        for j, vector in shares.items():
            for i, symbol in enumerate(vector):
                for t in range(3):
                    v = symbol >> t & 1
                    a = rng.randrange(4)
                    slots[j, i, t, v] = g[a]
                    slots[j, i, t, 1-v] = rng.randrange(2, 16)
                    seeds[j, i, t] = a

        def label(x, keys):
            return sum((keys[j][0] ^ ((x+j) & 1)) for j in sets[x]) % 2

        def witness(x, full):
            ids = range(5) if full else sets[x]
            keys = {j: (pairs[j][0], pairs[j][1] ^ 1) for j in ids}
            local = {} if full else {j: shares[j] for j in ids}
            return keys, local

        def verify(x, bit, keys, local):
            expected = set(range(5)) if not local else sets[x]
            if set(keys) != expected or (local and set(local) != sets[x]):
                return False
            if any(g[a] ^ (shift * k) != public[j] for j, (k, a) in keys.items()):
                return False
            for j, vector in local.items():
                for i, symbol in enumerate(vector):
                    for t in range(3):
                        if slots[j, i, t, symbol >> t & 1] != g[seeds[j, i, t]]:
                            return False
            return label(x, keys) == bit

        for x in range(3):
            keys, local = witness(x, False)
            for j in sets[x]:
                for i, t in product(range(5), range(3)):
                    corrupt = list(local[j])
                    corrupt[i] ^= 1 << t
                    assert not verify(x, label(x, pairs), keys, {**local, j: corrupt})
                    rejected += 1
        for x, y in combinations(range(3), 2):
            for modes in product((False, True), repeat=2):
                united, master = {}, None
                for index, full in zip((x, y), modes):
                    keys, local = witness(index, full)
                    assert verify(index, label(index, pairs), keys, local)
                    assert not verify(index, 1-label(index, pairs), keys, local)
                    if full:
                        master = keys
                    else:
                        united.update(local)
                if master is None:
                    assert len(united) >= 3
                    master = {i: divmod(field.at_zero({j: united[j][i] for j in united}), 4)
                              for i in range(5)}
                assert master[0][0] == payload
                assert all(verify(a, label(a, pairs), master, {}) for a in range(3))
                cases += 1
    print(f"Toy witnesses, {cases} mixed-mode recoveries, {rejected} bad share bits rejected.")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with assertions enabled.")
    check_selectors()
    check_shifts()
    check_all_unions()
    check_adaptive()
    check_packing()
    check_certificates()
