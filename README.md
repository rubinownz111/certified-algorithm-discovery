# Certified Algorithm Discovery Under Finite Resource Bounds

**Research preprint · Version 14 · 14 December 2026**

[Read the paper (PDF)](certified_algorithm_discovery_v14.pdf) · [Typst source](certified_algorithm_discovery_v14.typ) · [Threshold checks](checks/verify_proof_reuse.py) · [Test results](verification.txt)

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
| 64–70 | Diagonal restrictions and simultaneous numerical and modular errors |
| 71–78 | Algebraic queries, IPS certificates and limits of the implications |
| 82–86 | What the finite tests cover |

## Two mathematical ingredients

**Graph restrictions.** A proof opens evaluations along a graph. A polynomial vanishing on every observed graph can still change the hidden message. One more graph forces an identity. Theorem 3.9 proves an exact bound within a one-symbol-per-row model. For growing $q$ with no row disclosure, Theorem 3.15 uses at most $O(\min(q^3n/\log(q+1), q^2n^2/\log^2 n))$ cells. The [graph and multiplicity discussion in OpenAI’s Dedekind zeta manuscript](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026/build/main.tex#L143-L208) motivated this approach. No result on zeta zeros is used.

**Tensor bounds.** Lemma 9.4a uses sampling and progression-free sets to extract larger diagonals as the approximation improves. Theorem 9.6 combines an optimized planar contraction with [Arithmetic tensor geometry, Theorem 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex#L234-L275). Under its vanishing-error assumptions, the resulting lower bound on the base-two logarithm of slice rank is $(0.372972\ldots-o(1))m$. Corollary 9.6a gives a separate unconditional argument for any integer base at high accuracy. At zero numerical error its exponent is the binary entropy $h(1/3)=0.918295\ldots$.


The cryptographic results build on [the proof analysis problem](https://arxiv.org/abs/2506.16956v2), [pseudorandom generation from one-way functions](https://doi.org/10.1137/S0097539793244708), and [secret sharing](https://doi.org/10.1145/359168.359176). Section 3.9 places the construction alongside [few-time verifiable random functions](https://eprint.iacr.org/2020/1222) and [signatures that reveal information on specified sets of messages](https://crypto.stanford.edu/~skim13/papers/daps.pdf).

**Status.** The manuscript has not been independently peer reviewed or formally verified. Priority remains open. The cryptography is a theoretical construction with substantial overhead. The arithmetic results identify where they rely on external bounds. The paper leaves P versus NP open.

## Run the checks

Use Python 3.10 or newer with assertions enabled. The checks use only the standard library.

```sh
python3 run_checks.py
```

This runs all nine programs, including [graph sharing](checks/check_graph_sharing.py) and [the key, curve and tensor checks](checks/verify_bounds.py). The [transcript](verification.txt) records the run with Python 3.14.6. These tests do not prove asymptotic security or reproduce every calculation in the manuscript. The toy tables have no cryptographic security.

## Build the manuscript

The source is self-contained. The distributed PDF uses the Typst 0.15.1 engine with Libertinus Serif, New Computer Modern Math and Helvetica Neue. Font substitutions may change the pagination.

```sh
typst compile certified_algorithm_discovery_v14.typ certified_algorithm_discovery_v14.pdf
```

To verify the distributed files before rebuilding, run `shasum -a 256 -c SHA256SUMS`.
