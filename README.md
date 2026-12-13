# Certified Algorithm Discovery Under Finite Resource Bounds

**Research preprint · Version 15 · 14 December 2026**

[Read the paper (PDF)](certified_algorithm_discovery_v15.pdf) · [Typst source](certified_algorithm_discovery_v15.typ) · [Threshold checks](checks/verify_proof_reuse.py) · [Test results](verification.txt)

## How many proofs teach you to find the next one?

Consider an experiment with a budget of two proof requests. You see a public Boolean formula with many pairs of restrictions. Both sides of each pair are unsatisfiable and have easy Extended Frege proofs. A hidden bit identifies the side with a short Resolution refutation.

You may ask for the bits at polynomially many inputs and request actual refutations at two inputs of your choice. Theorem 3.3 constructs a family where an efficient algorithm still has negligible advantage in predicting a fresh bit. Even knowing that bit gives negligible success in finding its refutation. Yet matching refutations at **any three distinct inputs** suffice to compute every bit and construct proofs on demand.

The theorem generalizes this example to every polynomial budget $q$ fixed before setup. It assumes ordinary one-way functions and proves a converse. Security up to $q$ uses the specified honest proof oracle. Recovery at $q+1$ works with arbitrary valid refutations on the matching sides. With probability at least $1-2^{-n}$ over honest setup, recovery and the exponential lower bound on all opposite sides hold simultaneously for sufficiently large $n$.

## How much public information does recovery require?

For a private message of $L$ bits, the answer depends on the assumptions. We count every setup-dependent public bit, including any proof reference string. The cost of expanding the key into a CNF is separate.

| Setting | Public key length | Where to read |
| --- | --- | --- |
| Any public encoding with computational hiding and recovery from all accepted qualifying tuples | $L+\omega(\log n)$ required, even in expectation on a uniform message | Theorem 3.16, pp. 30–31 |
| One-way functions, fixed threshold, setup failure at most $2^{-n}$ | $L+O_q(n^2)$ sufficient | Theorem 3.15 and the masking construction, pp. 28–30 |
| One-way functions, fixed threshold, setup failure at most $2^{-\lceil n^{1/d}\rceil}$ | $L+O_q(n^{1+1/d})$ for fixed positive integer $d$ | p. 31 |
| Perfectly binding, computationally hiding commitments and reusable, perfectly sound zero knowledge, under the interface in §3.16 | $L+O(n^\eta)$ for every fixed $\eta>0$ and polynomial threshold | Theorem 3.17, pp. 32–35 |

For $L=n$ the last construction attains the optimal leading term. The exact additive overhead under ordinary one-way functions remains open. The compact construction also covers weighted requests and rules involving overlapping groups of addresses. Its proofs can be large.

## Reading guide

| Pages | Result |
| --- | --- |
| 5–8 | Witness extraction and the single-distribution equivalence for one-way functions |
| 9–20 | The threshold theorem, adaptive proof queries and message recovery |
| 21–26 | An exact row minimum for a shared array with row leakage, erasures and errors, followed by weighted disclosure |
| 27–29 | A function field construction that controls storage for growing proof budgets |
| 30–36 | Public key bounds, the compact construction and general qualification rules |
| 37–44 | Certified programs, inverse parity and the canonical pair of Resolution |
| 45–53 | An unconditional separation between circuit encodings of the identity |
| 54–63 | Permutation tests, representations of the permanent and elimination width |
| 64–67 | Diagonal restrictions and errors in two groups |
| 68–77 | Slice rank under simultaneous real and modular errors, including the multi-prime comparison |
| 78–85 | Algebraic queries, IPS certificates and limits of the implications |
| 89–94 | What the finite tests cover |
| 95–96 | Separate conditional estimate using planar tensor geometry |

## Mathematical ingredients

**Graph restrictions.** A proof opens evaluations along a graph. A polynomial vanishing on every observed graph can still change the hidden message. One more graph forces an identity. Theorem 3.9 proves an exact bound within a one-symbol-per-row model. For growing $q$ with no row disclosure, Theorem 3.15 uses at most $O(\min(q^3n/\log(q+1), q^2n^2/\log^2 n))$ cells. The [graph and multiplicity discussion in OpenAI’s Dedekind zeta manuscript](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026/build/main.tex#L143-L208) motivated this approach. No result on zeta zeros is used.

**Tensor bounds.** Theorem 9.6 treats a balanced partition of the cells of an $m\times m$ Boolean matrix into three groups. A slice separates one group from the other two. Each term can choose its own separated group within that partition.

Suppose the permutation table is $T=Z+G+E$. Entries of $Z$ are multiples of $D^{-b}$, entries of $G$ are multiples of $D^q$, and the real error has Frobenius norm at most $c\sqrt{m!}$ for any fixed $0\le c<1$. For every integer base $D\ge2$ the paper gives the following lower bounds on $\log_2 \mathrm{srank}(Z)$.

| Conditions | Lower bound |
| --- | --- |
| $b/q=o(1)$ | $(\log_2(3/2)-o(1))m$ |
| $b/q\le 1/256$ | $(0.580427\ldots-o(1))m$ |
| Bounded $b/q$ and $q\log_2 D\ge 5m$ | $(h(1/3)-o(1))m$ |

Here $h(1/3)=0.918295\ldots$ is binary entropy. Dividing whole rows among the three groups shows the last exponent is sharp in the worst case. The full theorem also quantifies the improvement when the error shrinks exponentially.

**Why one test can compare multiple primes.** Lemma 9.6a selects a nonzero rational coordinate of an alternating sum on tensor powers. The same coordinate must obey a real size bound and every local divisibility condition. Even the approximating tensors can be different at the different primes. Appendix D.5 gives a four-copy example and an [executable check](checks/verify_valuation.py).

The motivation comes from [Alpöge’s discussion of iteration](https://alpo.ge/remark.pdf), [Rubinstein’s outline of the shortened proof](https://www.math.uwaterloo.ca/~mrubinst/alpoge_claude_grh/rh-outline.pdf) and the [adelic comparison in OpenAI’s math repository](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Adelic-comparison-for-tensors-and-Hodge-filtrations-December-11-2026/build/main.tex#L386-L422). The proof of Theorem 9.6 uses [spectrum estimation](https://arxiv.org/abs/quant-ph/0102027), Young symmetrizers and rational arithmetic. It is independent of any claim about RH and of OpenAI’s comparison theorems. Appendix E separately develops a conditional planar calculation using [Arithmetic tensor geometry](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex#L234-L275).

The cryptographic results build on [the proof analysis problem](https://arxiv.org/abs/2506.16956v2), [pseudorandom generation from one-way functions](https://doi.org/10.1137/S0097539793244708), and [secret sharing](https://doi.org/10.1145/359168.359176). Section 3.9 places the construction alongside [few-time verifiable random functions](https://eprint.iacr.org/2020/1222) and [signatures that reveal information on specified sets of messages](https://crypto.stanford.edu/~skim13/papers/daps.pdf).

**Status.** The manuscript has not been independently peer reviewed or formally verified. Priority remains open. The cryptography is a theoretical construction with substantial overhead. The arithmetic results identify where they rely on external bounds. The paper leaves P versus NP open.

## Run the checks

Use Python 3.10 or newer with assertions enabled. The checks use only the standard library.

```sh
python3 run_checks.py
```

This runs all ten programs, including [graph sharing](checks/check_graph_sharing.py) and [the key, curve and tensor checks](checks/verify_bounds.py). The [transcript](verification.txt) records the run with Python 3.14.6. These tests do not prove asymptotic security or reproduce every calculation in the manuscript. The toy tables have no cryptographic security.

## Build the manuscript

The source is self-contained. The distributed PDF uses the Typst 0.15.1 engine with Libertinus Serif, New Computer Modern Math and Helvetica Neue. Font substitutions may change the pagination.

```sh
typst compile certified_algorithm_discovery_v15.typ certified_algorithm_discovery_v15.pdf
```

To verify the distributed files before rebuilding, run `shasum -a 256 -c SHA256SUMS`.
