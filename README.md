# Certified Algorithm Discovery Under Finite Resource Bounds

**Research preprint · Version 13 · 13 December 2026**

[Read the paper (PDF)](certified_algorithm_discovery_v13.pdf) · [Typst source](certified_algorithm_discovery_v13.typ) · [Threshold checks](checks/verify_proof_reuse.py) · [Test results](verification.txt)

## How many proofs teach you to find the next one?

Consider an experiment with a budget of two proof requests. You see a public Boolean formula with many pairs of restrictions. Both sides of each pair are unsatisfiable and have easy Extended Frege proofs. A hidden bit identifies the side with a short Resolution refutation.

You may ask for the bits at polynomially many inputs and request actual refutations at two inputs of your choice. Theorem 3.3 constructs a family where an efficient algorithm still has negligible advantage in predicting a fresh bit. Even knowing that bit gives negligible success in finding its refutation. Yet matching refutations at **any three distinct inputs** suffice to compute every bit and construct proofs on demand.

The theorem generalizes this example to every polynomial budget $q$ fixed before setup. It assumes ordinary one-way functions and proves a converse. Security up to $q$ uses the specified honest proof oracle. Recovery at $q+1$ works with arbitrary valid refutations on the matching sides. With probability at least $1-2^{-n}$ over honest setup, recovery and the exponential lower bound on all opposite sides hold simultaneously for sufficiently large $n$.

## Reading guide

| Pages | Result |
| --- | --- |
| 5–8 | Witness extraction and the single-distribution equivalence for one-way functions |
| 9–13 | The threshold theorem, the common CNF, and the security games for adaptive queries |
| 14–16 | How graph intersections and secret sharing give recovery at any $q+1$ distinct inputs |
| 17 | An exact characterization when the gap must hold on every setup tape |
| 18–20 | Disclosure of a private string, learning from examples, and a packed construction |
| 21–28 | Certified programs, inverse parity, and the canonical pair of Resolution |
| 29–37 | An unconditional separation between circuit encodings of the identity |
| 38–58 | Permutation tests, tensor bounds, polynomial representations, and limits of the conclusions |
| 62–64 | Scope of the finite checks |

The cryptographic results build on [the proof analysis problem](https://arxiv.org/abs/2506.16956v2), [pseudorandom generation from one-way functions](https://doi.org/10.1137/S0097539793244708), and [secret sharing](https://doi.org/10.1145/359168.359176). Section 3.9 places the construction alongside [few-time verifiable random functions](https://eprint.iacr.org/2020/1222) and [signatures that reveal information on specified sets of messages](https://crypto.stanford.edu/~skim13/papers/daps.pdf).

**Status.** The manuscript has not been independently peer reviewed or formally verified. Priority remains open. The cryptography is a theoretical construction with substantial overhead. The arithmetic results identify where they rely on external bounds. The paper leaves P versus NP open.

## Run the checks

Use Python 3.10 or newer with assertions enabled. The checks use only the standard library.

```sh
python3 checks/verify_proof_reuse.py
python3 run_checks.py
```

The first command tests the selector clause, binding condition, graph unions, adaptive observations, packed sharing, and witness recovery on finite examples. The second runs all seven included programs. The [transcript](verification.txt) records the run with Python 3.14.6. These tests do not prove asymptotic security or reproduce every calculation in the manuscript. The toy tables have no cryptographic security.

## Build the manuscript

The source is self-contained. The distributed PDF uses the Typst 0.15.1 engine with Libertinus Serif, New Computer Modern Math and Helvetica Neue. Font substitutions may change the pagination.

```sh
typst compile certified_algorithm_discovery_v13.typ certified_algorithm_discovery_v13.pdf
```

To verify the distributed files before rebuilding, run `shasum -a 256 -c SHA256SUMS`.
