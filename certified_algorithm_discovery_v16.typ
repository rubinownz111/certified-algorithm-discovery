#set document(title: "Certified Algorithm Discovery Under Finite Resource Bounds", author: "Anonymous",
  description: "Version 16. Adaptive reuse of Resolution proofs, inverse parity, tensor bounds and prediction for graph coloring.",
  keywords: ("Resolution", "proof complexity", "pseudorandom functions", "one-way functions", "parity", "circuit complexity", "IPS"))
#let ink = rgb("#162b36")
#let accent = rgb("#00655d")
#let muted = rgb("#48616b")
#let linecolor = rgb("#bfd0d0")
#let tint = rgb("#eef6f4")
#let sans = ("Helvetica Neue", "Arial")
#let smallcap(body) = text(font: sans, size: 8.6pt, weight: "bold", tracking: 0.8pt, fill: accent, body)
#let subhead(body) = block(above: 9pt, below: 4pt, sticky: true)[#text(font: sans, weight: "bold", size: 11.6pt, fill: accent, body)]
#let sub = subhead
#let run(title, body) = [#strong(title) #body]
#let result(title, body) = block(width: 100%, fill: tint, stroke: (left: 2pt + accent), inset: (x: 11pt, y: 8pt), above: 8pt, below: 8pt, breakable: false)[#text(font: sans, weight: "bold", size: 11pt, fill: accent, title) #linebreak()#body]
#let box = result
#let rule() = line(length: 100%, stroke: 0.6pt + linecolor)
#let rc(n) = link(label("ref-" + str(n)))[#text(fill: accent)[\[#n\]]]
#let refitem(n, body) = [#block(above: 11pt, below: 11pt)[#grid(columns: (19pt, 1fr), gutter: 3pt, text(font: sans, size: 9pt, fill: accent, weight: "bold", str(n)), body)]#label("ref-" + str(n))]
#let ext(url, words) = link(url, text(fill: accent, words))
#let external = ext
#let negl = math.op("negl")
#let poly = math.op("poly")
#let Res = math.op("Res")
#let EF = math.op("EF")
#let Ref = math.op("Ref")
#let PHP = math.op("PHP")
#let tagop = math.op("Tag")
#let Expect = math.bb("E")
#let Ftwo = math.bb("F")
#let FF = Ftwo
#let NF = FF
#let supp = math.op("supp")
#let wt = math.op("wt")
#let per = math.op("Perm")
#let dg = math.op("deg")
#let deg = dg
#let line-color = linecolor
#let teal = accent
#let qed = h(1fr) + text(fill: accent, size: 9pt)[■]
#let running() = {
  let n = counter(page).get().first()
  if n >= counter(page).at(<references>).first() { "References" }
  else if n >= counter(page).at(<physical>).first() { "Appendices" }
  else if n >= counter(page).at(<colors>).first() { "IV    /    Decision and prediction" }
  else if n >= counter(page).at(<positions>).first() { "III    /    Arithmetic representations" }
  else if n >= counter(page).at(<allmask>).first() { "II    /    Inverse parity" }
  else if n >= counter(page).at(<model>).first() { "I    /    Public search" }
  else { "Overview" }
}
#set page(paper: "a4", margin: (top: 22mm, bottom: 21mm, x: 24mm),
  header-ascent: 5mm, footer-descent: 5mm,
  header: context if counter(page).get().first() > 1 {
    set text(font: sans, size: 9pt, fill: muted)
    [Certified Algorithm Discovery #h(1fr) #running() ]
    v(3pt)
    rule()
  },
  footer: context {
    rule()
    v(3pt)
    set text(font: sans, size: 8.8pt, fill: muted)
    [Anonymous  #h(6pt) / #h(6pt) Version 16 #h(1fr) #counter(page).display("1") #text(fill: muted)[ \/ #counter(page).final().first()]]
  })
#set text(font: "Libertinus Serif", size: 12pt, fill: ink, lang: "en")
#set par(leading: 0.76em, spacing: 0.90em, justify: true)
#set heading(numbering: none)
#show heading.where(level: 1): it => block(above: 0pt, below: 10pt, sticky: true)[#text(size: 21pt, weight: "semibold", it.body)]
#show heading.where(level: 2): it => block(above: 0pt, below: 10pt, sticky: true)[#text(size: 18.2pt, weight: "semibold", it.body)]
#show math.equation: set text(font: "New Computer Modern Math")
#show math.equation.where(block: true): set block(above: 4.5pt, below: 4.5pt)
#set enum(indent: 0.3em, body-indent: 1.45em, spacing: 5pt)
#show table.cell: set par(justify: false)
#set table(stroke: (x: none, y: 0.45pt + linecolor), inset: (x: 5pt, y: 4pt), align: left)
#let tablehead(body) = text(font: sans, size: 9.5pt, weight: "bold", fill: accent, body)
#let diagram() = block(width: 100%, above: 11pt, below: 10pt)[
  #set text(size: 10.4pt)
  #let node(title, eq, bright: false) = block(width: 100%, fill: if bright {accent} else {tint}, inset: (x: 1pt, y: 7pt))[
    #set text(fill: if bright {white} else {ink})
    #align(center)[#text(font: sans, size: 9.5pt, weight: "bold", title) \ #eq]
  ]
  #grid(columns: (1fr, 15pt, 1fr, 15pt, 1fr, 15pt, 1fr), align: center+horizon,
    node([Triple gates], [$B(z)$]), [$arrow.r$], node([Sparse rows], [$u=A B(z)$], bright: true),
    [$arrow.r$], node([Inverse matrix], [$A^(-1) u$]), [$arrow.r$], node([Triple gates], [$B(A^(-1) u)=z$]))
  #v(3pt)
  #text(font: sans, fill: muted, size: 9.5pt)[Fixing the highlighted row outputs removes the two stages on the right. The probe still reads the original input.]
]
#let entry(loc) = context {
  let item = query(loc).first()
  block(above: 2.68pt, below: 2.68pt)[#link(loc)[#item.body #std.box(width: 1fr, text(fill: linecolor, repeat[. ])) #counter(page).at(loc).first()]]
}

#let dechter = "https://arxiv.org/abs/1302.3572"
#let bkm = "https://perso.ens-lyon.fr/pascal.koiran/Publis/briquel-koiran-meer.pdf"
#let schwartz = "https://pages.cs.wisc.edu/~cs787-1/Schwartz1980.pdf"
#let ki = "https://www.cs.sfu.ca/~kabanets/Research/poly.html"

#let hr = "https://users.math.cas.cz/~hrubes/PDFs/Mult.pdf"
#let bk = "https://perso.ens-lyon.fr/pascal.koiran/Publis/mfcs09.dichotomy_theorem.pdf"
#let st-url = "https://www.doc.ic.ac.uk/~itzamere/IPS-natProofs.pdf"

#let sha = "0a7d702ba75db81ba09de7600adeefcd637588c1"
#let root = "https://github.com/openai/math/blob/" + sha + "/"
#let atg = root + "preprints/Arithmetic-tensor-geometry-December-11-2026/"
#let perm = root + "preprints/Circuit-lower-bounds-for-Hamiltonian-cycle-and-the-permanent-November-24-2026/"
#let eg = root + "preprints/Euclidean-geometry-in-the-asymptotic-spectrum-of-tensors-November-24-2026/"

#let Var = math.op("Var")
#let Exp = math.bb("E")
#let rk = math.op("rank")
#let panel(body) = block(width: 100%, fill: tint, stroke: (left: 2pt + accent), inset: (x: 11pt, y: 8pt), above: 8pt, below: 8pt, breakable: false, body)
#let foot(body) = {
  v(1fr)
  block(width: 100%, above: 7pt, inset:(top:6pt), stroke:(top: .5pt + linecolor))[
    #set text(size: 9.3pt, fill: muted, font: sans)
    #set par(leading: .63em, justify: false)
    #body
  ]
}
#let th = tablehead
#let erh = root + "preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026/build/main.tex"
#smallcap[RESEARCH MANUSCRIPT   /   VERSION 16   /   14 DECEMBER 2026]
#v(9pt)
#block(width: 100%)[#set par(leading: 0.29em); #text(size: 29pt, weight: "bold")[Certified Algorithm Discovery\
Under Finite Resource Bounds]]
#v(5pt)
#text(font: sans, size: 13.1pt, fill: accent)[Adaptive proof reuse, tensor bounds and predicting graph colorability]
#v(7pt)
#rule()
#subhead[Abstract]
How many short proofs suffice to find another? Assuming one-way functions, we construct a public unsatisfiable CNF with two restrictions at every $n$-bit address. Both have easy Extended Frege proofs. One has a short Resolution refutation. On a common event of probability at least $1-2^(-n)$ the opposite sides all require at least $2^n$ lines.

For any polynomial budget $q$, an efficient observer may request honest proofs at $q$ adaptively chosen addresses and learn polynomially many labels identifying the short sides. It has negligible advantage predicting a fresh label. Even given that label, it has negligible success producing a fresh proof. Yet any matching proofs at any $q+1$ distinct addresses suffice to recover a private message and construct proofs everywhere on good setups.

In a shared array with $Q^(d+1)$ addresses on $Q$ columns, the optimal row count is $q d+b+t+e+2u$ when $q<Q$ and this count is at most $Q$. Here $b$ is the number of secret symbols, $t$ the number of leaked rows and $e,u$ the erasure and error budgets per report. For an $L$-bit message, arbitrary public encodings with universal recovery and computational hiding require $L+omega(log n)$ bits. Under perfectly binding commitments and reusable perfectly sound zero knowledge, $L+O(n^eta)$ bits suffice for every fixed $eta>0$.

We also construct an identity circuit with exponential Resolution bounds for wrong affine parity queries with nonzero mask. For the permutation predicate, a simultaneous valuation estimate gives the optimal worst-case slice exponent $h(1/3)$ with four divisibility bits per row, bounded relative denominator cost and fixed relative Frobenius error below one.

#sub[When does a prediction solve a decision problem?]
We construct lists of graphs on which a simple rule predicts 3-colorability with exactly $75%$ accuracy. A uniform deterministic polynomial-time predictor exceeding this on every list exists if and only if P = NP. Inverse polynomial advantage on a random list for every underlying graph characterizes NP = RP for randomized predictors.

#panel[We bound this advantage for sums of products sharing input bits. With a limited set of balanced cuts the bound tolerates arbitrary cancellation, even with modular decoding. With unlimited cuts a bound on cancellation suffices. For exact answers on all graphs, $L$ balanced cuts with $O(n^2 slash L)$ shared edges per product at a sufficiently small constant require $2^(Omega(n^2 slash L))$ terms. At a balanced gate of a polynomial-size circuit, the surrounding computation must depend on all but $O(n log n)$ of the possible edges on $n$ vertices for the specified exact task.]
#foot[Security claims use explicit computational assumptions. The prediction reductions and representation bounds are unconditional. Unrestricted Boolean P versus NP remains open.]


#pagebreak()
= Contents <guide>
For the cryptographic results, read §2 and §§3.2–3.17. Section 11 is self-contained.

#entry(<overview>)
#sub[Part I    /    Finding and checking witnesses]
#entry(<model>)
#entry(<transfer>)
#entry(<main>)
#entry(<reuse>)
#entry(<coverage>)
#entry(<threshold>)
#entry(<payload>)
#entry(<graph>)
#entry(<growing>)
#entry(<length>)
#entry(<compact>)
#entry(<policies>)
#entry(<synthesis>)
#entry(<canonical>)
#entry(<list>)
#entry(<noisy>)
#sub[Part II    /    Proof length under a change of circuit]
#entry(<allmask>)
#entry(<reserve>)
#entry(<expand>)
#entry(<repair>)
#entry(<transferall>)
#entry(<extension>)
#entry(<avg>)
#sub[Part III    /    From Boolean answers to formal polynomials]
#entry(<positions>)
#entry(<powers>)
#entry(<spread>)
#entry(<network>)
#entry(<width>)
#entry(<geometry>)
#entry(<hash>)
#entry(<slices>)
#entry(<volume>)
#entry(<states>)
#entry(<specialize>)
#entry(<oracle>)
#entry(<ips>)
#entry(<errors>)
#sub[Part IV    /    Decision and prediction]
#entry(<colors>)
#entry(<cuts>)
#entry(<mass>)
#entry(<contexts>)
#entry(<allgraphs>)
#entry(<private>)
#entry(<outlook>)
#sub[Appendices]
#entry(<physical>)
#entry(<appendix>)
#entry(<sat>)
#entry(<checks>)
#entry(<planar>)
#entry(<partition>)
#entry(<references>)

#foot[Sections 1–5 treat success under explicit clocks. Sections 6–7 prove length lower bounds without a hardness assumption. Section 8 states the external arithmetic hypothesis. Sections 9.2–9.5 and 10.1–10.2 are independent of it.]

#pagebreak()
= Introduction <overview>
A proof can reveal more than the truth of its conclusion. Suppose we publish a collection of contradictions, each with an easy Extended Frege proof. Can a reader who sees a few Resolution refutations learn which other contradictions have short Resolution proofs? Can the reader then write those proofs?

#sub[Learning from chosen proofs]
We encode the collection as restrictions of a single formula. Each address selects a set of keys. A label is the XOR of the corresponding pseudorandom function values at that address. The label determines which of two restrictions has a short refutation. On a good setup, every matching refutation reveals openings for the selected keys. The union of the opened sets determines exactly which further proofs can be assembled efficiently in the security experiment of Theorem 3.5. Sharing the keys across a grid gives the sharp threshold in Theorem 3.3 and the private message guarantee in Corollary 3.7.

The witness conversions come from the proof analysis problem #rc(1). Theorem 3.1 specializes the general equivalence for hard witness search #rc(2). Theorems 3.9 and 3.15 count rows and cells for graph disclosures. Theorems 3.16 and 3.17 bound the length of a public key even when no array is used. Corollary 3.18 extends the construction to other rules for disclosure.

#sub[Local proof length]
The canonical pair asks for a decision between formulas with short Resolution refutations and satisfiable formulas. Theorems 5.4–5.5 recover preimages from frequent sound or sufficiently correlated answers about inverse parity. Sections 6–7 show how to suppress short local proofs without changing a single output of the underlying circuit.


#sub[From Boolean decisions to formal polynomials]
On a second family of promised inputs, any separator recognizes permutation matrices. Summing the accepting assignments with independent formal weights recovers the permanent. Three different questions arise.
+ *Where must a polynomial reuse a variable?* Theorem 8.1 finds repeated powers on a matching inside any sufficiently dense set. It uses only inputs of weight at most $m$.
+ *How much information must survive a split of the inputs?* Theorems 9.2–9.3 count states and bound elimination width. Lemmas 9.4–9.4a and Theorem 9.6 treat simultaneous numerical and divisibility errors when any one of three fixed groups may be separated.
+ *How many coefficients can a small candidate get right?* Theorem 10.4 exhibits disjoint sets of coefficient positions on which every candidate must fail. Theorem 10.3 determines which degrees a certificate verifier must check.

#panel[*Logical scope.* A polynomial-time SAT decider would separate the canonical pair. Ruling out such separation would therefore suffice for P ≠ NP. The Boolean permutation test itself is easy. Section 11 gives a prediction threshold for 3-colorability and a full-domain bound via set intersection. Section 12 identifies the missing implication for general algorithms.]
#foot[All unmarked logarithms have base two. All asymptotics concern sufficiently large integer lengths. A family described as uniform has a deterministic polynomial-time constructor on the unary length.]

#pagebreak()
#set par(leading: 0.67em, spacing: 0.80em)
= 1. Public search on a clock <model>
A public input $Y$ specifies a task. A deterministic checker $J(Y,w)$ accepts a witness in time polynomial in $|Y|+|w|$. Write $S_Y^J = {w : J(Y,w)=1}$. For algorithm discovery one may take $w=(alpha,pi)$, where $alpha=(p,d,c)$ claims that $p$ decides a specified language on every input $x$ within $c(1+|x|)^d$ steps. Soundness means that every acceptance entails the claim on the declared promise. A fixed reject-all program and its fixed runtime certificate can be included or removed at constant description cost.

Fix an optimal conditional prefix machine $U$ with a read-once fair bit stream, at most one random bit read and one output bit written per step, and a separate failure state. A fixed executable prefix simulates a fixed source algorithm with polynomial time overhead, including output. The remaining bits supply independent fair coins. All bounds use uniform classical algorithms. Write $N=|Y|$ and use base-two logarithms.

#subhead[Two probabilities]
Production mass $m_t (S ∣ Y)$ is the probability that $U$ halts by step $t$ with output in $S$. Verified mass $mu_H^J (Y)$ is the probability that $U$ produces a string and the external checker accepts and returns it within $H$ total charged steps. Charge simulation, coin reads, output, and verification. A cutoff leaves the cost of a completed run unchanged. For a fixed checker there is a polynomial $D$ such that
$ mu_H^J (Y) <= m_H (S_Y^J ∣ Y), quad
   m_t (S_Y^J ∣ Y) <= mu_(D(N+t))^J (Y). $
Indeed, every verified run has completed production. Conversely, an output produced by time $t$ has length at most $t$, so checking and returning it costs polynomial time. Without a cutoff the halting mass is $m(S ∣ Y)=lim_(t -> infinity) m_t (S ∣ Y)$. A fixed enumerator prints the first public witness whenever one exists, giving $-log m(S_Y^J ∣ Y)=O(1)$ there regardless of the waiting time. #rc(9)

#result[Proposition 1.1. Verified mass and uniform search][
On a promise of nonempty witness sets, a uniform polynomial-time finder with success at least $2/3$ on every instance exists exactly when some polynomial horizon has a uniform inverse-polynomial verified mass. Equivalently, some polynomial horizon has a uniform positive constant mass. Production mass gives the same criterion for a polynomial-time checker.]

#run[Proof.][A finder with executable prefix length $a$ contributes at least $2^(-a) (2/3)$ at a polynomial verified horizon. Conversely, if each trial has success $p>=1/q(N)$, run $ceil(q(N) ln 3)$ fresh trials. Their joint failure probability is $(1-p)^r<=e^(-r p)$. The two time comparisons above transfer the conclusion to production mass. A finite set of small promised inputs can be hard-coded. The same prefix argument applies pointwise to any clocked finder and its actual success probability. #rc(5)]

#subhead[Ensembles]
An ensemble indexed by $n$ supplies $1^n$ when needed, with total public length between $n$ and a fixed polynomial in $n$. A nonnegative function is negligible if it is eventually below $n^(-a)$ for every constant $a>0$. Negligible mean verified mass at every polynomial horizon is equivalent to negligible average success of every uniform polynomial-time finder. In one direction sample the clocked experiment itself. In the other direction compile each finder with its fixed prefix.

#pagebreak()
#set par(leading: 0.76em, spacing: 0.90em)
= 2. Encoding witness search in Resolution <transfer>
Let $R(u,z)$ be a fixed polynomial-time relation with witnesses of a known polynomial-time computable length $1 <= k(u) <= poly(|u|)$. A length field and padding convert any known polynomial length bound to this form, including empty witnesses. Write $R_u={z:R(u,z)=1}$. We construct ordinary CNFs $G_u$ that publicly identify $u$. All formulas, caps, and proof strings use explicit bit encodings.

#result[Theorem 2.1. A common formula for two proof systems][
There are uniform polynomial-time maps with the following properties.

+ From any $u$, construct an unsatisfiable $G_u$ and an Extended Frege proof of $¬G_u$. The EF proof can also be computed from $G_u$ alone.
+ From $u$ and any $z in R_u$, construct a polynomial-length Resolution refutation of $G_u$.
+ If $R_u != emptyset$, any Resolution refutation $pi$ of $G_u$ yields some $z' in R_u$ deterministically in time polynomial in $|u|+|pi|$. This includes proofs longer than the planted one.
]

#subhead[The proof-complexity input]
A CNF is a conjunction of clauses. Resolution derives the empty clause by resolving earlier clauses on complementary literals. We allow weakening and record axiom and parent pointers. Extended Frege (EF) also permits definitions of intermediate Boolean computations. An EF proof of the negated CNF certifies its unsatisfiability.

Use the relativized unary $Ref_s (F)$ of Arteche, Atserias, de Rezende, and Khaniki, Definition 2.4. Its satisfying assignments encode a Resolution refutation of $F$ with at most $s$ lines. Three results about this *same encoding* supply the proof operations. #rc(1)

#run[Construction from an assignment.][Given a satisfying assignment of $F$ and unary $s$, one can write a Resolution refutation of $Ref_s (F)$ in polynomial time. This is Pudlák’s construction in the specified encoding. #rc(1) (Section 7 and Corollary 4.8).]

#run[Extraction from a refutation.][If $F$ is satisfiable, has $v$ variables and polynomially many clauses in $v$, and $s >= v^3$, a deterministic algorithm recovers a satisfying assignment from a Resolution refutation of $Ref_s (F)$ in time polynomial in $v,s,|pi|$. #rc(1) (Theorem 4.6).]

#run[Uniform Extended Frege construction.][For each fixed integer $d>0$ and sufficiently large $m$, there is a polynomial-time constructor from *any* 3-CNF $phi$ on $m$ variables to an EF proof of $¬Ref_(m^d) ("Disj"(phi,PHP_m))$. Here $PHP_m$ asserts an injection of $m$ pigeons into $m-1$ holes. The disjunction uses a fresh selector. Restricting it to the pigeonhole branch would turn a short refutation into a short refutation of $PHP_m$. The cited theorem formalizes this argument in EF and supplies the proof constructor. #rc(1) (Definition 5.2 and Corollary 5.4).]

The construction below uses one parameter choice for all three operations. For parallel assignment extraction see #rc(12).

#pagebreak()
== 2.1. Construction and proof of Theorem 2.1 <construction>
#run[Encode the relation.][From $u$, compile the fixed verifier on $k(u)$ unknown bits into a Boolean circuit. Use a basis of two-input AND and unary NOT, impose equivalence clauses for every gate, and force the acceptance output. The resulting 3-CNF $phi_u$ has a satisfying assignment for each valid $z$, found by evaluating the gates, and each satisfying assignment projects to a valid $z$. Use an ordered variable list, remove duplicate clauses, and add fresh fixed variables with unit clauses as needed. Thus the variable count $m$ exceeds $|u|$ and any fixed threshold below, and the number of clauses is polynomial in $m$.]

#run[Add the pigeonhole branch.][Write $C$ for clauses of $phi_u$ and $D$ for clauses of $PHP_m$, using the indexing of #rc(1), Definition 5.2, and a new selector $b$. Form]
$ Psi_u = ⋀_(C in phi_u) (¬b or C) and ⋀_(D in PHP_m) (b or D),
 quad s=m^8. $
With the usual pigeonhole variables the number $v$ of variables is at most $m+m(m-1)+1=m^2+1$. For large $m$, $s >= v^3$. The clauses of $Psi_u$ are polynomially many in $v$. Every satisfying assignment has $b=1$ and contains a satisfying assignment of $phi_u$. In the other direction set $b=1$ and assign any remaining free variables arbitrarily. The EF construction uses $d=8$ with respect to $m$. The extraction theorem uses the larger variable count $v$.

#run[Make the public input readable.][Let $K_u=Ref_s (Psi_u)$. To put $u$ into the ordinary CNF syntax, number the variables of $K_u$ with even indices. For each bit $u_j$, append a unit on fresh odd variable $2j-1$, positive for 1 and negative for 0. These units, ordered by $j$, form $tagop(u)$. Define]
$ G_u = K_u and tagop(u). $
The odd variables recover $u$ and have a known satisfying assignment. Relabeling, recomputing $K_u$, and printing the formula all take polynomial time. Only public data appear in the tag.

#run[Build the proofs.][The uniform EF constructor proves $¬K_u$ from $phi_u$. Renaming variables and the propositional inference $¬K_u => ¬(K_u and tagop(u))$ give an EF proof for $G_u$ in polynomial time. In particular $G_u$ is unsatisfiable for every $u$. Given $z in R_u$, extend it to a satisfying assignment of $Psi_u$. The assignment-to-proof map yields a Resolution refutation of $K_u$, also a refutation of $G_u$ after updating axiom pointers.]

#run[Extract the witness.][Verify a supplied Resolution proof of $G_u$, then restrict the odd variables to satisfy the tag. Resolution is closed under restrictions. Traverse the proof in order, deleting satisfied clauses and recording a derived subclause of each surviving clause. If a pivot disappears, reuse a surviving parent subclause. Otherwise resolve the two subclauses. The empty clause survives, and all surviving axioms belong to $K_u$. Undo the variable renaming. On a solvable $u$, Theorem 4.6 of #rc(1) now gives a satisfying assignment of $Psi_u$. Read off the $z'$ bits and verify $R(u,z')$. All steps are polynomial in the explicit input and proof lengths.]

#text(size: 9.4pt, fill: muted)[The inner parameter $s$ counts lines in a hypothetical refutation of $Psi_u$. An optional outer cap on the actual refutation of $G_u$ counts bits. These are separate quantities.]

#pagebreak()
= 3. One-way functions and average proof search <main>
A one-way function $f$ is deterministic and polynomial-time computable. For uniform $X in {0,1}^n$, every uniform probabilistic polynomial-time algorithm given $(1^n,f(X))$ finds a preimage with negligible probability. We may tag the input length in the output. A *joint generator* is a deterministic polynomial-time procedure that uses a fixed polynomially bounded number of fair bits at parameter $n$ and returns a public object and a valid witness on every tape. Only the public object and $1^n$ go to the finder. The one-way function may have collisions. #rc(2)

#result[Theorem 3.1. An equivalence on a single distribution][
Ordinary one-way functions exist if and only if there is a joint generator using $n$ seed bits at parameter $n$ and outputting pairs $(G,pi_R)$ with the following properties. Every $pi_R$ is a valid, polynomial-length Resolution refutation of $G$. A fixed deterministic polynomial-time algorithm constructs an EF proof of $¬G$ from $G$ on every sample. For $Y_n=(1^n,G)$ and every polynomial $H$,
$ Expect[mu_(H(n))^Res (Y_n)] = negl(n). $
Equivalently the same assertion holds for production mass of all valid Resolution refutations. For the same $Y_n$ there are a polynomial $H_E$ and a constant $c_E>0$ with $mu_(H_E (n))^EF (Y_n)>=c_E$ on every sample.
]

#run[From one-wayness to proofs.][Given a seed $x$, set $y=f(x)$ and $u=(1^n,y)$. The public relation checks $|z|=n$ and $f(z)=y$. Compute $G_u$ and use $x$ to generate $pi_R$ by Theorem 2.1. Both steps take polynomial time in $n$. The EF routine reads $u$ from the public units and constructs a proof. Compiling it into $U$ gives the same positive prefix weight on every sample.]

Suppose a Resolution finder succeeds with probability $p(n)$. An inverter given $(1^n,y)$ constructs $G_u$ itself, runs the finder on $(1^n,G_u)$, checks its proof, and applies the extractor. On every successful trial it obtains an $n$-bit $z$ with $f(z)=y$. Its success is at least $p(n)$. Computing $G_u$ needs only $y$ and $n$, and even an uncapped proof written in polynomial time has polynomial length. Taking the finder to be a verified universal trial proves the mean-mass bound. The time comparison in Section 1 gives the production bound.

#run[From hard proofs to one-wayness.][Write the generator as $x |-> (G(x),pi(x))$ and define $g(x)=⟨ 1^(|x|),G(x) ⟩$ with an unambiguous encoding. An inverter returning *any* seed $x'$ for the public value must have $|x'|=n$ and $G(x')=G(x)$. Rerunning the generator on $x'$ supplies a valid Resolution refutation. Nonnegligible inversion would give a uniform finder with nonnegligible average success, contrary to Section 1. Hence $g$ is one-way. The joint output matters here because replaying a seed supplies its proof. #rc(2) (Proposition 7.2).]

#pagebreak()
== 3.1. Quantitative transfer and consequences <consequences>
#run[Pointwise comparison.][On solvable $u$ write $mu_h^R (u)$ for verified mass of witnesses to $R$, and write $G(u)=G_u$ for the bare tagged CNF. There is a fixed nondecreasing polynomial $P$ and a constant $c>0$ such that, for all horizons $h$,]
$ mu_(P(|u|+h+1))^Res (G(u)) &>= c mu_h^R (u), \
  mu_(P(|u|+h+1))^R (u) &>= c mu_h^Res (G(u)). $
For the first inequality a fixed prefix reads $u$ from the formula, simulates the verified witness experiment, and converts its result into a refutation. For the second it constructs $G(u)$ from $u$, simulates the verified refutation experiment, and extracts a witness. Each operation, including the new outer check, costs polynomial time in $|u|+h+1$ on the counted trajectories. Neither program needs $h$ as input. Take the lesser prefix weight and a polynomial covering both simulations. Thus the comparison holds for whole success profiles under a polynomial change of clock. The constants can depend on $R$, the encodings, and the machine.

#run[Most sampled instances.][For each fixed polynomial $H$ and each $a>0$, Markov’s inequality gives]
$ Pr[mu_(H(n))^Res (Y_n) >= n^(-a)] <= n^a Expect[mu_(H(n))^Res (Y_n)] = negl(n). $
Thus the same distribution works for every fixed polynomial clock. Since each sampled formula has a proof, unbounded enumeration gives positive constant mass for both systems. The finite-time separation survives giving the Resolution finder the particular EF proof produced by the public constructor. A finder can compute that proof for itself. In particular, a uniform polynomial-time converter from these EF proofs to Resolution refutations would invert the underlying function on any fraction of inputs on which it succeeded.

#subhead[The worst-case threshold]
#run[Corollary 3.2.][Apply Theorem 2.1 to the satisfying-assignment relation on 3-CNFs $F$. A uniform polynomial-time Resolution finder succeeds with probability at least $2/3$ on all $G_F$ arising from satisfiable $F$ if and only if $"NP"="RP"$. The EF constructor succeeds also for unsatisfiable $F$.]

If $"NP"="RP"$, the question “does this prefix extend to a satisfying assignment?” has a one-sided randomized polynomial-time test. At each of the $k$ bit choices test the branch with next bit zero, with false-negative probability at most $1/(3k)$. Keep zero after a positive answer and choose one otherwise. Conditioned on the preceding answers being correct, each step fails with probability at most $1/(3k)$. Verify the result and construct the Resolution proof. Conversely run the finder, extract, and accept only an assignment verified against $F$. Clock the extractor and check its output even outside the promise. This is an RP test for 3-SAT. Proposition 1.1 gives the corresponding mass criteria. The prefix argument applies to every fixed verifier with a known polynomial witness bound. If $"P"="NP"$, it gives a deterministic finder.

The capped Atserias–Müller family also gives this threshold. Satisfiable $F$ map to formulas with a polynomial-bit refutation. On large unsatisfiable inputs the line lower bound exceeds that cap. A trial that verifies a capped proof therefore has one-sided error. The guarded construction above places an explicit EF proof within reach throughout the experiment. #rc(3)

#pagebreak()
== 3.2. What can one proof teach us about another? <reuse>
Suppose an observer sees a single unsatisfiable CNF with some variables designated as selectors. Fixing the selectors to $(x,b)$ gives two formulas per address $x$, one for each bit $b$. Both have publicly constructible Extended Frege proofs. We ask which one has a short Resolution refutation, and how much seeing refutations at other addresses helps.

#result[Theorem 3.3. A threshold for learning from proofs][
The following are equivalent.
+ Ordinary one-way functions exist.
+ For each polynomial-time computable, polynomially bounded integer $q=q(n)>=1$, there is a uniform polynomial-time sampler with the properties below. The sampler publishes the CNF with auxiliary public data and retains a secret. The addresses are all $n$-bit strings. All bounds below hold for sufficiently large $n$.
]

#run[Length.][For every sample and every address, the secret gives a bit $L(x)$ and a polynomial-bit Resolution refutation on side $L(x)$. With probability at least $1-2^(-n)$ over setup, *simultaneously for all addresses*, every refutation on side $1-L(x)$ has at least $2^n$ lines. Both the parent CNF and every restriction above have public polynomial-time EF proof constructors.]

#run[Up to $q$ proofs.][A uniform probabilistic polynomial-time observer can request labels $L(x)$ at polynomially many addresses and the sampler’s refutations at up to $q$ distinct addresses adaptively. Its prediction advantage at an address of its choice with neither kind of request is negligible. Even if given the target label, it has negligible probability of producing a Resolution refutation there, provided it has never requested a proof there.]

#run[Any $q+1$ distinct addresses.][On the same good setup event, *any* refutations on the matching sides at any $q+1$ distinct addresses suffice to compute every label and construct a short refutation at any requested address. The algorithm is polynomial in $n$ and the supplied proof lengths. The supplied proofs need not come from the oracle.]

#sub[Why counting distinct addresses matters]
For $q=2$, two chosen refutations still leave the observer unable to predict a third label. Any three refutations on matching sides at different addresses suffice for complete recovery. Each honest proof reveals part of a grid of keys and shares. Theorem 3.5 identifies what can be learned directly from the keys. Section 3.6 uses the shares to force reconstruction at the very next distinct address.

#foot[Security concerns the specified efficient proof oracle. An arbitrary party writing a proof could encode extra secrets in unused lines. Reconstruction applies to every valid matching proof. The sampler and its polynomial bounds may depend on $q$.]

#pagebreak()
== 3.3. A common formula with selector variables <selectors>
Theorem 2.1 converts witnesses into refutations. Here the inputs vary by assigning variables in a single CNF. Every false input will give the long side of the gap.

#result[Lemma 3.4. Simultaneous restrictions][
For a fixed polynomial-time relation $R_n(u,w)$ on strings of prescribed polynomial lengths, construct in time polynomial in $n$ an unsatisfiable CNF $H_n$ with selectors $U$. The parent and all $H_n |_(U=u)$ have uniformly constructible polynomial-size EF proofs of their negations. On a solvable $u$, witnesses and arbitrary Resolution refutations of the restriction convert in both directions as in Theorem 2.1. On an unsolvable $u$, every Resolution refutation has at least $2^n$ lines for sufficiently large $n$.
]

#run[Fix the verifier once.][Encode a circuit with data wires $a_i$ for $u_i$ and witness wires for $w$. Include all gate definitions and require acceptance. Introduce a fresh $d_i$ per data bit, a unit $¬d_i$, and a separate slot containing the unit $d_i$. This is the base 3-CNF $phi_*$, with ordered clause positions. To obtain $phi_u$, enlarge each slot to $d_i or ell_i$, where $ell_i=a_i$ for $u_i=1$ and $ell_i=¬a_i$ otherwise. Its models encode exactly accepting computations with input $u$. All slot positions are distinct. Pad once to $m>=n$ variables as in §2.1.]

#run[Expose only the changing clauses.][Begin with $Ref_(m^8)("Disj"(phi_*,PHP_m))$. In the restricted incidence encoding of #rc(1), Definition 2.4, only (Ref-3) depends on which literals occur in an input clause. For block $B$, slot $i$ after guarding, and literal $ell$, that clause reads]
$ D_(B,i,ell) = ¬"enable"_B or ¬"weak"_(B,i) or "lit"_(B,ell). $
Keep the entire base formula. For every block and slot add
$ (¬U_i or D_(B,i,a_i)) quad "and" quad (U_i or D_(B,i,¬a_i)). $
Fixing $U=u$ leaves precisely the incidence clauses for the enlarged slots. The selector for the pigeonhole branch is internal to the encoded disjunction and is distinct from the $U_i$. Every partial restriction on $U$ retains the base formula, hence inherits its public EF proof by propositional weakening.

#run[Verify the gap.][With all selectors fixed, use the maps of §2.1 without the tag, since $u$ is supplied. Reorder clauses and update axiom pointers if needed. For a false input both branches are unsatisfiable. With $v<=m^2+1$ variables in the disjunction and $s=m^8$, the Atserias–Müller bound in #rc(1), Theorem 1.6, gives $2^(Omega(s/v))$ lines #rc(3). Even the weaker $2^(Omega(s/v^2))$ bound there suffices. This exceeds $2^n$ for large $n$. #qed]

#pagebreak()
== 3.4. Which earlier proofs suffice? <coverage>
Let $x$ range over addresses with a fixed polynomial-length encoding. Associate to each $x$ an efficiently computable nonempty set $S_x subset.eq [D]$, with $D=poly(n)$. If proofs have been requested at the addresses in $A$, put
$ W(A)=union_(a in A) S_a. $
Call $x$ covered if $S_x subset.eq W(A)$. Label queries alone add nothing to $W$.

#result[Theorem 3.5. Adaptive proof reuse][
Assume one-way functions. For every such set family there is a sampler with the length and EF guarantees of Theorem 3.3. On good setups, arbitrary matching refutations at $A$ suffice to compute the label and a short refutation at every covered address. For any efficient adaptive observer with polynomially many label and honest proof queries, the following hold.
+ At an uncovered address whose label was never requested, prediction advantage is negligible.
+ At an uncovered address, producing a refutation on either side has negligible probability, even with the label.
]

#run[Setup.][Use a pseudorandom generator $G:{0,1}^n -> {0,1}^(4n)$ and a pseudorandom bit function $F_k(x)$ with $n$-bit keys and polynomial-length inputs. These follow from ordinary one-way functions #rc(27) #rc(28). Independently draw a uniform binary $4n times n$ matrix $T$ and $D$ independent uniform pairs $(k_j,s_j)$ of $n$-bit strings. Publish $P=(T,C_1,...,C_D)$, where over $FF_2$]
$ C_j=G(s_j)+T k_j, quad L(x)=⨁_(j in S_x) F_(k_j)(x). $
Only the $C_j$ and $T$ are public here. The displayed $L$ defines the answer oracle. This is a linear version of the random shift in Naor’s commitment #rc(29). Setup draws $T$ honestly.

#run[One event binds all keys.][Call $T$ good if $T h != G(s)+G(s')$ for all $h!=0$ and all seeds $s,s'$. For each fixed triple the equality has probability $2^(-4n)$, since $T h$ is uniform. Hence]
$ Pr[T " bad"] <= (2^n-1) 2^(2n) 2^(-4n)<2^(-n). $
On this event a string $C$ has at most one key in any valid opening $(k,s)$. Seeds may collide. The bound has no factor $D$ or number of addresses, because it holds for every string $C$ at once.

#foot[The observer receives $1^n$, the public data $P$, the formula, and the algorithms. Probabilities include the coins of setup and of the observer. Public EF proofs at arbitrary addresses can be computed locally. No security is assumed for a matrix chosen by the observer.]

#pagebreak()
== Encoding the queries and recovering the keys
#run[One template.][Apply Lemma 3.4 to the relation with public input $(P,x,b)$. A witness lists an opening $(k'_j,s'_j)$ for each $j in S_x$ in increasing order. Pad unused slots by zeros to a fixed length. Verify]
$ C_j=G(s'_j)+T k'_j quad (j in S_x), quad
  ⨁_(j in S_x) F_(k'_j)(x)=b. $
Reject malformed addresses. The published CNF is the restriction obtained by fixing just $P$. Its remaining selectors take $(x,b)$. Denote the fully restricted formula by $H[P,x,b]$. Auxiliary witness variables belong to the encoded verifier, so fixing an address never requires knowing a key.

#run[Proof oracle and length.][Return $L(x)$ and the refutation constructed from the selected openings by Lemma 3.4. This deterministic procedure uses only $P,x$ and the selected pairs. The matching input is always solvable. If $T$ is good, a witness on the opposite side would open at least one commitment to a different key. Lemma 3.4 gives the simultaneous lower bound. All selectors and the public data are known to every algorithm.]

#run[Reconstruction from arbitrary proofs.][For each supplied refutation on a matching side, apply the extractor of Lemma 3.4. For each index in the union retain any one recovered opening. On a good setup all occurrences agree on the key. Every retained seed works in its own equation, so openings from different extractions can be mixed freely. At a covered address compute the XOR and apply the forward map. This takes polynomial time in the total input length. Even a proof obtained by an unrelated search procedure supports the same reconstruction.]

#sub[A small example]
#table(columns: (.64fr,1.15fr,1.8fr),
  table.header(tablehead[Address],tablehead[Required keys],tablehead[After proofs at $a,b$]),
  [$a$], [1, 3], [Supplied],
  [$b$], [2, 3], [Supplied],
  [$c$], [1, 2], [Reconstructible],
  [$d$], [2, 4], [Key 4 remains hidden])
Even if a label query discloses $L(d)$, it supplies no opening for key 4. The next proof shows why a polynomial-time observer cannot obtain that opening. It also handles observers who choose their last address after reading the entire transcript.

#foot[Every restriction is unsatisfiable, including those corresponding to false statements about the keys. Unsatisfiability is therefore public throughout. The secret determines which restriction has a short Resolution refutation.]

#pagebreak()
== 3.5. Security under adaptive queries <security>
Let $A$ be the final set of proof requests and $B$ the set of label requests. In the prediction game the observer outputs $(x,b)$. Write $E$ for the event that $x$ is valid, $x in.not B$, and $S_x subset.eq.not W(A)$. Measure advantage by
$ abs(Pr[E " and " b=L(x)]-Pr[E]/2). $
For forgery the observer outputs $(x,b,pi)$. Require an uncovered valid $x$ and a verified Resolution refutation of $H[P,x,b]$. Allow $x in B$. These are joint probabilities, so selective aborts do not create a conditional security claim.

#run[Guess one missing index.][For either game let $j_*$ be the least member of $S_x without W(A)$ when defined. Before setup guess an independent uniform $J$ from $[D']$, where $D'$ is the least power of two at least $D$. Give zero score for a dummy guess, for $J!=j_*$ or for an ineligible output. Abort with zero score on any proof request involving $J$. Such a request permanently covers $J$, so the abort cannot discard a counted transcript. In the real game the guessed expectation is exactly the original signed expectation divided by $D'$. This uses the final transcript to define $j_*$ and never guesses a sequence of queries.]

#run[Hide the commitment.][Replace $C_J$ by a uniform $4n$-bit string. A generator distinguisher samples $k_J$ and uses its challenge plus $T k_J$ in that slot. It knows every key for answering labels and never needs $s_J$ to issue a proof. All other proofs use only the openings outside $J$, even though their public formulas contain $C_J$. This simulation also computes the final score.]

#run[Prediction.][Use signed score $bold(1)_E (bold(1)_(b=L(x))-1/2)$ with the guess filter. Once $C_J$ is uniform, replace $F_(k_J)$ by a random function via its oracle security. The simulator needs no $k_J$. On a counted transcript it has never queried this oracle at $x$ before scoring, since $x in.not B$ and proof requests involving $J$ abort. The missing summand is a fresh fair bit, even for the adaptively selected $x$. The final expectation is zero. Adding $1/2$ to the filtered score gives a valid acceptance probability. Thus prediction advantage is at most $D'(epsilon_G+epsilon_F)$ for the two efficient distinguishers just described.]

#run[Forgery.][On good setups a polynomial-time forgery must eventually be on the matching side by the line bound. Score a verified matching proof only if extraction gives a checked opening at $J$, retaining the guess filter. Use a polynomial cutoff for extraction and reject failures in every game. The score never tests whether $T$ is good. After hiding $C_J$, at most $2^(2n)$ strings can be opened for any fixed $T$. Thus forgery probability is at most $2^(-n)+D'(epsilon'_G+2^(-2n))$. This proves Theorem 3.5. #qed]

#pagebreak()
== 3.6. A threshold at any distinct addresses <threshold>
Theorem 3.5 protects a fresh address as long as one index remains missing. We want *any* $q+1$ distinct proofs to suffice. Simple coverage is expensive. If each set of $q$ addresses misses an index while any $q+1$ cover the universe, two different $q$-subsets cannot miss the same index since their union contains at least $q+1$ addresses. This costs at least $binom(2^n,q)$ indices. We instead arrange that the *number* of different indices crosses a threshold, and attach shares of the complete list of primary openings.

#sub[Separating the sizes of unions]
Put $r=(q+1)^2 n$, let $p$ be the least power of two at least $r$, and choose $r$ distinct rows in $FF_p$. Index a grid of $D=r p<2 r^2$ points by row and field element. Use the polynomial graph construction of cover-free sets #rc(30). For $x in {0,1}^n$ take
$ S_x = {(t,P_x(t)): t " is a chosen row"}, quad
 P_x(t)=sum_(i=0)^(n-1) x_(i+1) t^i. $
Each graph has $r$ points. Distinct graphs meet in at most $n-1$ points. Put $tau=q r+1$. Then
$ |A|<=q &=> |W(A)|<=q r<tau,   |A|=q+1 &=> |W(A)|>=(q+1)r-binom(q+1,2)(n-1)>=tau. $
The second inequality subtracts all pairwise intersections, which can only undercount the union. In particular $q$ proofs leave every fresh graph uncovered.

#sub[Sharing the primary openings]
Generate $P$ as in §3.4. Let $M$ be the $2 n D$ bits of all $(k_j,s_j)$ in order. Put $h=ceil(log_2(D+1))$ and pack $M$ with zero padding into $ell=ceil(2 n D/h)$ symbols of $FF_(2^h)$. Choose distinct nonzero field elements $alpha_j$ for the indices. For each symbol $m_i$, independently choose a uniform polynomial $f_i$ of degree at most $tau-1$ with $f_i(0)=m_i$. The share at $j$ is
$ V_j=(f_1(alpha_j),...,f_ell(alpha_j)). $
Any $tau$ shares recover $M$ by interpolation. Any $tau-1$ or fewer distinct shares are independent uniform vectors, even given $M$. For $a<tau$ evaluations, the first $a$ nonconstant powers give a square Vandermonde matrix times an invertible diagonal. Thus the random coefficients map onto all evaluation vectors with equal multiplicity #rc(34).

#foot[The two fields have polynomial order. In either degree one can enumerate binary monic polynomials and test divisibility by all monic polynomials up to half the degree to find an irreducible polynomial in polynomial time. Coefficients use a fixed number of independent bits.]

#pagebreak()
== Making every matching proof carry enough information
The verifier must force a local witness to reveal genuine shares. At the same time the public encoding of the shares must preserve privacy when the observer decides which ones to open *after* seeing the encoding.

#run[Two strings for each bit.][For each of the $B=D ell h$ share bits $v$, independently publish a pair of $4n$-bit strings $(Z_0,Z_1)$. Set $Z_v=G(a)$ for a fresh uniform $n$-bit seed $a$, and choose $Z_(1-v)$ uniformly. An opening of bit $b$ gives a seed $a'$ with $G(a')=Z_b$. Retain the honest seeds. Write $P^+$ for the enlarged public input. With probability at least]
$ 1 - (2^n-1)2^(-2n) - B 2^(-3n) >= 1 - 2^(-n) $
for all sufficiently large $n$, $T$ is good and no unused string is in the generator image. Indeed $B$ is polynomial, and each unused string hits a set of at most $2^n$ points. Fix this joint event for the reconstruction argument.

#result[Two ways to witness the same label][
Apply Lemma 3.4 once to a verifier on $(P^+,x,b)$ with a mode bit and padded witness. Both modes check primary openings for $S_x$ and require the resulting XOR at $x$ to equal $b$.
+ *Local mode* also checks the openings of all bits of $V_j$ for each $j in S_x$.
+ *Global mode* instead checks primary openings for all $D$ indices. No share opening is required in this mode.
]

The honest oracle always uses local mode. All restrictions have public EF proofs. On the joint event both modes force the correct label, so the opposite restriction requires at least $2^n$ lines. The verifier need not check interpolation. The sampler produces consistent shares, and the bit checks force every extracted local share to equal the one sampled.

#run[Reconstruction.][Extract witnesses from any matching proofs at $q+1$ distinct addresses. A single global witness suffices by itself. Otherwise the graph bound supplies at least $tau$ distinct, consistent shares, hence the entire string $M$. Use global mode at each new address. This is why the second mode is present. Reconstructing the primary openings does not in general recover the random seeds used to encode the shares. The algorithm constructs each requested proof separately in polynomial time. #qed]

#foot[The guarantee holds simultaneously for all choices of addresses and refutations on the joint event. For polynomial-length refutations the label can be read from the side they refute. Refutations on the exponentially long side are outside the recovery claim.]

#pagebreak()
== Why adaptive disclosures preserve privacy <privacy>
The following argument completes the forward implication of Theorem 3.3. There are at most $q$ distinct proof requests and no fixed polynomial limit common to all observers on the number of label requests.

#run[First replace the unused strings.][At each share bit replace the unused uniform string by an independent output of $G$. In one step a generator distinguisher knows the entire primary secret, all shares and all seeds on the designated sides. It can insert the challenge in the unused slot. Even when the observer requests a proof containing this very share, the local witness needs only the designated seed. The simulator can answer every query exactly and score the final prediction or verified forgery.]

Choose the challenge position uniformly among the next power of two at least $B$, padding by identical steps. The signed change in acceptance telescopes, divided by this power of two. For prediction, translate the signed score to an acceptance probability as in §3.5. This proves negligible total change under uniform security, without choosing a favorable position as advice.

#run[Then generate shares on demand.][Now both positions of every pair are independent generator outputs, with both seeds available to the simulator. Their joint law is independent of the share. The simulator can draw a fresh uniform vector on the first use of an index, cache it, and open that vector using the corresponding seeds. At most $q r=tau-1$ distinct indices occur. Conditional on the primary secret, any fixed sequence of that many distinct evaluations is uniform. Inductively, given the transcript, each next unseen evaluation is still uniform. The proof algorithm sees only the public data, selected primary openings and the selected share openings. It never reads the polynomial coefficients. Repeated and overlapping requests therefore have the exact joint law of the preceding experiment.]

#run[Reduce to one missing key.][Run the games of §3.5 with these simulated share pairs and cached vectors. A fresh address has a missing primary index. The simulator can answer every proof avoiding the guessed index, with no knowledge of its key or seed in the random-function experiment. For forgery, both modes still require a primary opening there. The length bound for the wrong side uses only binding of the primary keys, even when both share slots can be opened. Thus the estimates in §3.5 apply up to the negligible hybrid loss. #qed]

#sub[Converse of Theorem 3.3]
For $q=1$ map setup coins to the entire public output with $1^n$. Any preimage gives a valid refutation on one side at a fixed address by replay, even for an atypical seed. This wins the forgery game with no queries. For all input lengths $N$, pad setup to $n^c$ coins, take $n=floor(N^(1/c))$, ignore surplus bits and tag by $N$. A reduction at $n$ tries all $N$ in $[n^c,(n+1)^c)$ and verifies each inversion. The overhead is polynomial, and nonnegligible success along any subsequence contradicts security. #qed

#pagebreak()
== 3.7. Removing the exceptional setups <perfect>
The length gap in Theorem 3.3 holds on one event of overwhelming probability. Requiring it on *every* setup tape changes the cryptographic question.

#result[Theorem 3.6. Exact separation and commitment][
The sampler of Theorem 3.3 with the gap and reconstruction guarantees on every setup tape exists for every polynomial budget if and only if perfectly binding, computationally hiding noninteractive bit commitments exist without setup. For the implication to commitments, one fixed fresh address and prediction security without queries suffice.
]

A commitment is an efficient map $C(n,b;r)$ on a bit and uniform coins of fixed polynomial length. The two ranges are disjoint. The distributions for $b=0,1$ are computationally indistinguishable to uniform probabilistic polynomial-time algorithms given $1^n$. Opening reveals the bit and coins. Finitely many small lengths may use a public bit.

#run[From lengths to commitments.][At a fixed address $x_0$, publish the sampler’s public output and $t=b ⊕ L(x_0)$. Open with $b$ and the entire setup tape. Opposite openings would give short refutations on both sides of the same restriction, impossible once the polynomial bound is below $2^n$. For hiding, draw a uniform $t$, apply a bit distinguisher to the public output and $t$, and XOR its guess with $t$. This predicts $L(x_0)$ with absolute advantage half the distinguishing gap.]

#run[From commitments to lengths.][Mapping a uniform bit and coins to their commitment is one-way. A verified inversion recovers the bit by disjointness, and guessing fairly on failure gives advantage half the inversion probability. Use the padding argument of §3.6. Thus $G$ and $F$ are available. Make two changes.]

+ For every primary key bit publish an additional independent commitment to it. Require the corresponding openings wherever that key is checked. Include all these opening coins in $M$ before sharing, adjusting $ell$ accordingly. A global witness then contains all the primary data needed for future global proofs.
+ For share bit $v$ use independent commitments to zero in slot $v$ and to one in slot $1-v$. An opening of a selected slot must open it to zero. Now every honest setup tape binds both the primary keys and the shares.

For privacy first replace unused share slots by commitments to zero. Hiding and the proof of §3.6 give the same simulation. After guessing $J$ as in §3.5, replace its additional key commitments by commitments to zeros. The simulator knows $k_J$ at this stage and aborts before any proof requiring those openings. Both replacements use the uniform telescoping argument of §3.6. The remaining shift and function games proceed unchanged. #qed

#foot[The equivalence does not derive perfectly binding commitments without setup from ordinary one-way functions. See #rc(33) for the black-box limitation in that setting.]

#pagebreak()
== 3.8. Recovering a message from certificates <payload>
There is a cryptographic consequence even if the CNF is never constructed. Use $x$ as a message to be signed. A certificate consists of the bit $b$ and either a witness accepted by the verifier of §3.6 or a Resolution refutation of $H[P^+,x,b]$ within a fixed polynomial cap that covers honest and reconstructed proofs. The two formats may be mixed. Verification always includes the public input and the address.

#result[Corollary 3.7. Disclosure at the first excess message][
Assume one-way functions. Setup can take an additional private string $z in {0,1}^n$. Up to $q$ distinct messages may be certified adaptively, with polynomially many extra label queries. In this experiment any two efficiently chosen strings supplied before setup give computationally indistinguishable views. Prediction and forgery retain the guarantees of Theorem 3.3. Except with probability at most $2^(-n)$ over honest setup, *any* accepted certificates on $q+1$ distinct messages reveal $z$ and suffice to certify every message.
]

#run[Construction.][Choose an independent seed $s_0$ and publish $C_0=G(s_0)+T z$. Add $(z,s_0)$ to $M$ before sharing. Require an opening of $C_0$ in global mode only. All honest certificates use local mode. Repeated requests at the same address use the same witness, so either format is computable from it. In particular the honest refutation never uses the private string as a separate input.]

#run[Extraction.][The shift condition binds $C_0$ as well, because it holds for every string. The enlarged share count remains polynomial. The cap excludes the opposite side for all large $n$. Convert any supplied refutations to witnesses. A global opening recovers $z$ by binding. With only local witnesses the distinct addresses give $tau$ shares, which recover the enlarged $M$. Both cases supply all the data for global witnesses.]

#run[Privacy.][Run the share hybrids of §3.6 for each of the two candidate strings. The resulting simulator generates shares as needed independently of $M$. Now replace $C_0$ by a uniform string using the generator challenge shifted by $T z$. Neither the local witness nor the simulator requires $s_0$. The resulting view has exactly the same law for either candidate, including adaptive choices made after inspecting the public data. For prediction and forgery, generate $C_0$ honestly and use the simulated shares in §3.5. Any successful witness forgery gives a proof forgery by the forward map of Lemma 3.4. #qed]

#foot[There is one budget for the entire signing key. Verification and extraction concern honestly generated public keys. Reconstruction gives the ability to sign, with no claim to recover the original signing randomness. The construction is a polynomial-time existence result with large overhead.]

#pagebreak()
== 3.9. What the threshold means <learning>
#sub[Prediction after the challenge]
In a test of pseudorandomness, the observer may name a fresh target, receive either its label or an independent uniform bit, and continue requesting labels and proofs at other addresses within the same budget. It then guesses which bit it received. Theorem 3.3 bounds this distinguishing gap too.

To see this, simulate the challenge with a uniform bit $c$. If the test answers “real”, predict $c$, otherwise predict $1-c$. Conditional on the history at challenge time and the secret, let $a$ be its probability of answering “real” on the true bit and $d$ its probability on the opposite bit, including all later queries. The predictor succeeds with probability $(1+a-d)/2$. The difference in acceptance probabilities of the real and random experiments is $a-(a+d)/2$. This equals the predictor’s signed advantage. Averaging proves the claim for tests that obey freshness on both branches.

#sub[Learning the short side on a random input]
Suppose a learner using the allowed queries outputs, with noticeable probability, a polynomial-time hypothesis of accuracy at least $1/2+epsilon$ on uniform $n$-bit inputs for some inverse-polynomial $epsilon$. Accuracy includes fresh evaluation coins. Validate on $O(n/epsilon^2)$ independent examples obtained from the label oracle. Hoeffding’s inequality gives error at most $epsilon/4$ except with exponentially small probability. Use the hypothesis above an estimated $1/2+epsilon/2$ and guess fairly otherwise. On a fresh uniform test point this gives nonnegligible advantage. The probability of a repeat among the polynomially many earlier queries and the test point is negligible. This contradicts Theorem 3.3. After $q+1$ distinct matching proofs the reconstructed function is exact on good setups.

#sub[Relation to cryptographic constructions]
Cover-free families already support signatures with a bounded number of uses #rc(31). Verifiable random functions #rc(32) and their few-time variants #rc(35) address the pseudorandomness of certified values. The bit guarantee here is for honestly generated keys with a single exceptional setup event. Predicate authentication preventing signatures allow revealing private information on a qualifying set of messages #rc(36) #rc(37).

The construction combines adaptive access to unproved labels, a bound on the number of certified inputs, and recovery from arbitrary certificates past the bound. In the proof formulation the certificates can be ordinary short Resolution refutations of restrictions, even though the public EF proofs disclose no more than the public data. The threshold concerns the chosen family and proof oracle. It gives no lower bound for unrestricted decision algorithms or for proof systems in general.

#pagebreak()
== 3.10. One field element per index <packed>
Sharing all $2n D$ primary bits separately is expensive. We can share a short seed instead, using the gap between the maximum number of observed points and the minimum number available for recovery.

#result[Proposition 3.8. Size of the public data][
The construction of Theorem 3.3, including the private string in Corollary 3.7, can use $D h$ committed share bits, where $h=ceil(log_2(D+1))$. Its public strings before conversion to CNF have total length
$ 4n^2+4n(D+1)+8n D h $
bits, apart from parameter encoding. Before padding, a local witness needs $O(n r h)$ bits and a global witness $O(n D)$ bits. These are bounds for the cryptographic relation. The Resolution conversion has additional polynomial overhead.
]

#run[Pack the data.][Expand a uniform $n$-bit seed $rho$ into all $2n D$ primary bits by a pseudorandom generator of polynomial stretch #rc(27). Keep the extra seed $s_0$ independent. Pack $(rho,z,s_0)$ into $b=ceil(3n/h)$ field elements $m_0,...,m_(b-1)$ with zero padding. Here $b<=n$ since $D>=16$. Use one polynomial with $a=q r$ independent uniform coefficients $u_i$ in its upper positions, a form of packed secret sharing #rc(38).]
$ f(X) = sum_(i=0)^(b-1) m_i X^i + X^b sum_(i=0)^(a-1) u_i X^i. $
Each share is one value $f(alpha_j)$. On at most $a$ distinct nonzero points the random part is uniform by the Vandermonde argument of §3.6, with rows scaled by $alpha_j^b$. Any $q+1$ distinct graphs supply at least $a+b$ points since
$ r-binom(q+1,2)(n-1) >= n >= b. $
Interpolate to recover the seed and the private string. Recompute the primary openings and use global mode. A global witness supplied directly still suffices, even if it omits $rho$.

#run[Security and cost.][First simulate all shares on demand exactly as in §3.6. Only now replace the generator expansion by independent primary bits. A distinguisher receives the expanded string as its challenge and can answer all queries without the expansion seed, since the shares are simulated. This leaves precisely the primary-key games used above. Reversing the order would require opening shares of a seed unknown to the reduction. The public length counts the matrix, all shifted strings and two $4n$-bit strings per share bit. The local witness opens $r$ keys and $r h$ bits. The global witness opens $D+1$ shifted strings. #qed]

#pagebreak()
#[
#let K = math.italic("K")
#let F = math.bb("F")
== 3.11. The exact number of rows <graph>
Counting the cells in a union discards information about their positions. Instead, regard each address as a graph. A product vanishing on the requested graphs can still change the secret. One more graph forces a polynomial identity. The motivation comes from graph restrictions and vanishing orders in #rc(39). The argument uses no claim about zeta functions.

Let $Q$ be a prime power, $K=F_Q$, and $b,q>=1$, $d,t,e,u>=0$ integers. An address $x$ has a fixed public word $c_x in K^r$. A randomized dealer encodes a secret $m in K^b$ into a private array $A in K^(r times Q)$. The view at $x$ is the ordered list
$ V_x = ( A_(i,c_(x,i)) )_(i=1)^r. $
The same cell always returns the same symbol. All address words are fixed before the secret and coins are chosen. The word list need not be enumerated.

#sub[Requirements]
+ *Privacy.* The joint distribution of up to $q$ views and at most $t$ full rows is identical for every secret. Requests may depend on earlier answers and may repeat.
+ *Recovery.* Given any $q+1$ distinct addresses and their reported views, the decoder must recover $m$ for every dealer tape. In each reported view separately, an adversary may erase at most $e$ entries and change at most $u$ other entries. Erasure positions are known. Different reports may be damaged independently.

#box[Theorem 3.9. Exact minimum][
Suppose $1<=q<Q$ and there are $Q^(d+1)$ addresses. Put $R=q d + b+t+e+2u$. Every scheme satisfying both requirements has $r>=R$. If $R<=Q$, a linear scheme with $r=R$ exists. All algorithms for a specified address or a qualifying set run in time polynomial in the displayed dimensions and field operation costs.]

#sub[The array]
Put $s=b+t-1$, $L=q d+s$ and take $R$ distinct row coordinates $a_i in K$. Use all polynomials $P in K[X]$ of degree at most $d$ as addresses, with $c_(P,i)=P(a_i)$. Write
$ B(X,Y) = sum_(j=0)^q B_j (X) Y^j, quad deg B_j <= L-j d. $
Set the coefficients of $X^t,...,X^(t+b-1)$ in $B_q$ to the secret in order. Draw every other allowed coefficient independently and uniformly. Cell $(i,y)$ contains $B(a_i,y)$. A request for $P$ returns evaluations of the single polynomial
$ B(X,P(X)), quad deg B(X,P(X))<=L. $
Collisions need no special handling. They are exact equalities between values of the same bivariate polynomial.
#foot[The lower bound concerns this observation model even when the word list is nonlinear and the dealer uses correlated randomness. It does not apply to arbitrary ways of distributing secrets.]

#pagebreak()
== Hiding and decoding on graphs
#sub[Privacy by translation]
Fix distinct queried polynomials $P_1,...,P_k$, with $k<=q$, and disclosed row coordinates $U$ with $|U|<=t$. To change the secret by $delta in K^b$, choose $D$ of degree at most $s$ with the required high coefficients and with $D(a)=0$ for $a in U$. This is possible by taking the prescribed terms and interpolating a correction of degree less than $t$ on $U$. For $t=0$ the correction is zero.

Consider the translation
$ B mapsto B + D(X) Y^(q-k) product_(i=1)^k (Y-P_i (X)). $
Its added term at $Y^j$ has degree in $X$ at most $s+(q-j)d=L-j d$. The leading coefficient changes by $D$. Every queried graph is unchanged, as is every cell in the disclosed rows. Translation is a bijection between the two affine spaces of dealer tapes, so the observable distributions agree.

For adaptive privacy, fix the observer’s coins and a possible final transcript. Its probability equals the probability of obtaining exactly those answers on the fixed list of requests in that transcript, provided its choices agree with the recorded history. The translation preserves the entire list. Averaging over coins proves the adaptive claim.

#sub[Recovery despite damage]
Each report is a Reed–Solomon word of dimension at most $L+1$. After erasures at least $L+1+2u$ positions remain. To decode, find a monic polynomial $E$ of degree $u$ and a polynomial $N$ of degree at most $L+u$ satisfying at every surviving position
$ N(a_i)=v_i E(a_i). $
This linear system has a solution. Multiply the true trace $f$ by a monic locator vanishing on all errors, adding factors to reach degree $u$. For every solution $N-E f$ has at least $L+u+1$ roots, so $N=E f$. Divide to recover $f$. This is the Welch–Berlekamp argument #rc(40).

For $q+1$ distinct addresses, solve for the coefficients of $B$ from the decoded identities $B(X,P_i (X))=f_i (X)$. The true solution exists. The difference of two solutions has $q+1$ distinct roots in $K(X)$ as a polynomial of degree at most $q$ in $Y$. Hence the difference vanishes. Read the designated coefficients of $B_q$. #qed
#foot[Distinct polynomials remain distinct in the rational function field even when several coincide at one row. Row-by-row interpolation in $Y$ could fail at precisely those coincidences.]

#pagebreak()
== Why fewer rows cannot suffice
For a target address $x$ and a set $A$ of $q$ other addresses define its private coordinates by
$ I(x,A) = {i : c_(x,i) != c_(a,i) " for every " a in A}. $
These are the rows in which the target reads a cell still absent from the other views. Write $k=|I(x,A)|$.

#box[Lemma 3.10. Necessary number of private coordinates][
In any such scheme, each target and coalition satisfy $k>=b+t+e+2u$. This bound needs only fixed-query privacy and exact recovery.]

#run[Proof.][Disclose $min(k,t)$ rows chosen from $I(x,A)$ along with the $q$ views. Choose one observation of positive probability. Privacy makes it possible for every secret. For each of the $Q^b$ secrets pick one array consistent with the observation. The $q$ coalition views are identical in every chosen array. All target symbols outside the remaining $k-min(k,t)$ private coordinates are identical as well.]

The target words selected for two different secrets must have Hamming distance greater than $e+2u$. Otherwise erase up to $e$ differences and partition the rest into two sets of size at most $u$. On each set substitute symbols in one of the reports so that both secrets give the same received word. Supply the identical undamaged coalition reports. This contradicts exact decoding.

Consequently one can delete $e+2u$ more coordinates and still distinguish the $Q^b$ possibilities. If there are too few coordinates to delete, two secrets already violate the distance requirement. Counting gives $Q^(k-min(k,t)-e-2u)>=Q^b$, as claimed. #qed

#sub[From private coordinates to the row bound]
Put $l=b+t+e+2u$. Delete any $l-1$ rows. Every target retains a private coordinate against every coalition of $q$ others, the frameproof property #rc(41). If $r<q d+l$, the remaining rows can be split into $q$ blocks of size at most $d$, allowing empty blocks.

Each target must have a block where its projection is unique among all addresses. Otherwise choose another address matching it in each block. Enlarge this set of at most $q$ addresses to exactly $q$ others. Their union covers the target, a contradiction. Each block has at most $Q^d$ possible projections. This would give at most $q Q^d<Q^(d+1)$ targets. This proves Theorem 3.9. #qed
#foot[The same argument proves $r>=q d+l$ for any population greater than $q Q^d$. For smaller populations one must adjust $d$ in the converse. The proof is a distance bound followed by a private-projection count.]

#pagebreak()
== What each extra observation reveals
Assume the construction above and a uniform secret. After exactly $q$ distinct, undamaged graph views put $A(X,Y)=product_(i=1)^q (Y-P_i (X))$. Two candidate polynomials agree on these views exactly when their difference is $D(X)A(X,Y)$ with $deg D<=s$. Indeed each trace is determined by its samples. Dividing in $K(X)[Y]$ leaves the difference of the leading coefficients as the only multiplier, and every such multiplier respects the degree bounds.

#box[Proposition 3.11. Remaining uncertainty][
After the $q$ views, disclose additional cells in $a$ distinct rows, counting only rows with at least one new cell off the observed graphs. The remaining secret entropy, measured in base $Q$, is
$ max(0,b+t-a)-max(0,t-a). $
This holds for each consistent transcript of an adaptive observer.]

In each counted row $A$ is nonzero at the new cell, so agreement forces exactly one condition $D(a_i)=0$. The allowed multipliers form a space of dimension $max(0,s+1-a)$. Its kernel on projection to the secret coordinates consists of polynomials of degree below $t$ with the same roots. Subtract its dimension. The conditional distribution on a consistent affine fiber is uniform, including when the observations are selected adaptively as in the privacy proof. #qed

#sub[An example where counting cells gives the wrong order]
For $Q=2^h>=4$, take $d=1$, $q=Q-1$, $b=1$ and $t=e=u=0$. There are $Q$ rows. The $Q-1$ constant graphs with distinct values expose $Q(Q-1)$ cells and hide the secret. The $Q$ graphs $P_i (X)=i X+i^2$ for $i in F_Q$ recover it. At row zero, squaring is bijective. At each nonzero row $a$ the additive map $i mapsto i a+i^2$ has kernel $ {0,a}$, so those graphs jointly expose just $Q(Q+1)/2$ cells.

#let cells(pattern) = grid(columns:(14pt,)*4,rows:(14pt,)*4,gutter:2pt,..pattern.map(v=>rect(width:14pt,height:14pt,fill:if v==1 {accent} else {tint},stroke:.3pt+linecolor)))
#block(inset:7pt)[
#grid(columns:(1fr,1fr),gutter:12pt,
 grid(columns:(64pt,1fr),align:horizon,gutter:10pt,cells((1,1,1,0)*4),[ *Three addresses* \ 12 cells \ One symbol hidden]),
 grid(columns:(64pt,1fr),align:horizon,gutter:10pt,cells((1,1,1,1,1,1,0,0,1,0,0,1,1,0,1,0)),[ *Four addresses* \ 10 cells \ Secret recovered]))
]
#foot[Four-element field. Rows and columns are ordered $0,1,w,w+1$, with $w^2=w+1$. Dark cells are exposed. The second array uses $i X+i^2$. The recovery in this example follows from polynomial identities.]

#pagebreak()
== Weighted requests by multiplicity
One address can be worth several disclosures. For instance, if the budget is three, two distinct proofs of weight two can trigger recovery. A single proof of weight two combined with one of weight one must still preserve privacy.

Give address $P$ a fixed public integer weight $w_P in [1,q+1]$. In every cell store the coefficients in $U$ of
$ B(a_i,y+U) $
through order $max_P w_P-1$. The address returns the first $w_P$ coefficients at $y=P(a_i)$ in every row. These are Hasse derivatives in the second coordinate. An ordinary second derivative loses the coefficient of $U^2$ in characteristic two. The full row oracle may return all stored coefficients.

#box[Theorem 3.12. Threshold by total weight][
With the same $R$ rows, views of total distinct weight at most $q$ together with up to $t$ full rows have perfect adaptive privacy. Views of total distinct weight at least $q+1$ recover the secret. The allowance of $e$ erasures and $u$ substitutions applies separately to each reported coefficient list. Repeating an address has no effect.]

#run[Proof.][Let $W$ be the total weight of the distinct queried addresses. For $W<=q$, translate as in the privacy proof, replacing the added polynomial by]
$ D(X) Y^(q-W) product_P (Y-P(X))^(w_P). $
The degree bounds still hold. Its first $w_P$ coefficients at each requested graph are zero, as can be seen by setting $Y=P(X)+U$. In a leaked row $D$ vanishes, so every coefficient there is unchanged.

For recovery, the trace of order $j$ has degree in $X$ at most $L-j d$. Indeed a term $B_k (X)Y^k$ contributes $binom(k,j)B_k (X)P(X)^(k-j)$. Decode these lists by the same error decoder. Two possible polynomials now differ by a polynomial divisible over $K(X)$ by every $(Y-P(X))^(w_P)$. These factors for distinct addresses are pairwise coprime. A product of degree at least $q+1$ cannot divide a nonzero difference. Solve the resulting linear equations for all coefficients. #qed

#sub[What the weight costs]
The row count is unchanged. A weight-$w$ proof now uses $w$ symbols at each selected cell. The unweighted lower bound above applies to the one-symbol model. We make no matching storage claim for this extension.
#foot[The invariant is the number of vanishing conditions over a function field. Repeatedly returning a stored value supplies only one condition. Additional orders in the local expansion supply the others.]

#pagebreak()
== 3.12. Proof requests and full rows <rows>
Apply the polynomial scheme of §3.11 to the verifier of §3.10. Choose $Q=2^h$ of polynomial size with $Q^(d+1)>=2^n$, $b=ceil(3n/h)$ and $R<=Q$. Map each address injectively to a polynomial by padding its coefficient string. Let $D=R Q$. Store one primary pair in each cell. Use the entire array construction for the packed secret $(rho,z,s_0)$ and commit to the required share bits as in §3.6. A weight-$w$ witness opens the first $w$ coefficients at every graph cell, but still uses one primary pair there.

#box[Corollary 3.13. Adaptive row disclosure][
Under one-way functions, the prediction, forgery and private-message guarantees of Corollary 3.7 hold with total distinct proof weight at most $q$ and up to $t$ adaptively selected full rows. On the same good event as in §3.6, arbitrary matching proofs of total distinct weight at least $q+1$ recover the message and enable global proofs. A row reveals all its primary pairs, share values and their designated opening seeds.]

#run[Proof.][Use the same two modes and include $C_0$ as in §3.8. On a good setup all local openings are genuine. A global witness suffices immediately. Otherwise Theorem 3.12 recovers the packed secret. Polynomially many additional bit slots keep the joint failure probability at most $2^(-n)$ for large $n$.]

First replace unused slots as in §3.6. Now use one independent dealer for a zero secret and answer *all* share requests from its array, using the two available seeds per bit. This preserves correlations at overlaps. Conditional on the primary data and slot seeds, the transcript argument of §3.11 gives exactly the required law. Only now replace the expansion of $rho$ by independent primary pairs. For message privacy replace $C_0$ by uniform as in §3.8.

A fresh graph has at most $q d$ rows in common with the queried graphs and loses at most $t$ further rows. Since $R>q d+t$, it contains an unopened primary index. Apply the guessed-index argument of §3.5, aborting also when a row request opens the guess. This proves both fresh-target bounds. #qed

#sub[Cost of one share per cell]
For unit weights the length is $4n^2+4n(D+1)+8n D h$ bits. With maximum weight $w$ multiply only the last term by $w$. For example at $n=128$, $q=8$ and $Q=256$, take $d=15$, $b=48$ and no row leakage or damage. The exact row count is $168$, giving $43,008$ cells and $374,407,680$ public bits. Section 3.10 with its displayed parameters uses $169,869,312$ cells.
#foot[Damage allowances refer to the lists of field elements after witness extraction. They give no guarantee that an altered proof can still be parsed. Full-row disclosure excludes the master seed and other dealer coins.]

#pagebreak()
== 3.13. Replacing the line by a curve <curves>
A polynomial graph uses at most $Q$ distinct rows. The following variant obtains more rows while preserving the product that hides the secret. Write $K=F_Q$. On a smooth projective curve of genus $g$ over $K$ take $N$ rational evaluation points and a separate rational point $P_infinity$. Write $V_a$ for the space of functions with only a possible pole at $P_infinity$ of order at most $a$, together with zero. Put $V_(-1)={0}$. Pole bounds add under multiplication. A nonzero element of $V_a$ has at most $a$ evaluation zeros.

#box[Corollary 3.14. A threshold from a one-point code][
Set $k=ceil(n/(log_2 Q))$, $b=ceil(3n/(log_2 Q))$, $d=k+g-1$, $s_0=t+2g-1$ and $s=s_0+b$. If $N>q d+s$, then $N Q$ cells suffice for $n$-bit addresses and $3n$ secret bits with $t$ leaked rows. The result of Corollary 3.13 applies to undamaged reports when evaluated bases are efficiently available and parameters have polynomial size.]

#run[Construction.][Choose a $k$-dimensional subspace of $V_d$ for addresses, available by Riemann–Roch. Use the graph of each chosen function on the $N$ points. Choose $B_q$ uniformly in a coset of $V_(s_0)$ in $V_s$ specified by the secret. This quotient has dimension $b$. Choose $B_j$ for $j<q$ independently and uniformly in $V_(s+(q-j)d)$. The cell at point $P$ and column $y$ stores the prescribed coefficients in $U$ of $sum_j B_j (P)(y+U)^j$.]

#run[Privacy.][Evaluation of $V_(s_0)$ on any $a<=t$ disclosed points is onto. Imposing these zeros lowers the dimension by $a$ by Riemann–Roch, since the residual divisor has degree at least $2g-1$. Thus any change of coset has a representative vanishing on the disclosed rows. Use this representative as $D$ in Theorem 3.12. Each term still satisfies the pole bound by multiplication.]

#run[Recovery.][Every trace is in $V_(s+q d)$, so its evaluations determine it. For qualifying addresses the difference vanishes by the same multiplicity argument, now over the function field. Solve directly in evaluated bases for all coefficient functions. The zero count bounds each pairwise graph intersection by $d$. As $s>=t$, the proof of Corollary 3.13 still leaves a missing primary cell. #qed]

#sub[Why the spacing of lengths matters]
A tower with many points compared with the genus controls the alphabet. When $q$ grows, successive curves in the tower can be too far apart. We next insert intermediate fields and compute the needed bases without dividing by a group order in characteristic two.
#foot[The arithmetic of the code uses the packed secret length before masking a longer private message. Section 3.15 treats the extra public bits for that message.]

#pagebreak()
== 3.14. A growing disclosure threshold <growing>
#box[Theorem 3.15. Uniform size bounds][
For polynomially bounded $q>=1$ and $t>=0$ one can take
$ D=O(q^3 n/(log(q+1))+q^2 t+q^4) $
cells in Corollary 3.14. With $t=0$, allowing also the polynomial graphs gives
$ D=O(min(q^3 n/(log(q+1)), q^2 n^2/(log^2 n))). $
For unit weights and $t=0$ this gives $O(min(q^3 n^2,q^2 n^3/(log n)))$ public bits. The implicit constants are independent of $q$.]

Choose the least power of two $ell$ with $ell-1>=2(q+2)$ and set $Q=ell^2$. The Garcia–Stichtenoth tower #rc(43) #rc(44) starts with $K(x_1)$ over $K=F_Q$ and adjoins at level $i+1$ a root of
$ x_(i+1)^ell+x_(i+1)=x_i^ell/(x_i^(ell-1)+1). $
The level-$i$ genus is at most $ell^i$. There are $N_i=ell^i (ell-1)$ split evaluation points starting with $x_1 in K without F_ell$. Indeed the right side is the norm divided by the trace, a nonzero element of $F_ell$. Its $ell$ preimages under the trace all lie outside $F_ell$. Above infinity there is one rational pole. Inductively $x_i$ has a simple pole there, so the right side does too. A pole upstairs forces the ramification index to be a multiple of $ell$, hence exactly $ell$, and the new variable again has pole order one.

#sub[Intermediate fields]
The step is Galois with translations by $F_ell$. Use a flag of binary subspaces and for $a=1,2,4,...,ell$ take the fixed field of a subgroup of order $h=ell/a$. This is the tower densification method #rc(45). There are $N=a N_i$ evaluation points and the pole remains totally ramified. Riemann–Hurwitz gives
$ g-1 <= (g_(i+1)-1)/h <= a ell^i-1/h, quad "hence" quad g<=a ell^i=N/(ell-1). $
The last inequality uses integrality. Take the first such length at least $2(q k+b+t)$. Then
$ q d+s=q k+b+t+(q+2)g-q-1 < N. $
The lengths start at $ell(ell-1)$ and double. Consequently $N=O(q k+b+t+q^2)$. Multiplying by $Q=Theta(q^2)$ gives the first bound.
#foot[Full steps alone multiply the length by $ell$. The intermediate levels reduce that rounding factor to two. At fixed $q$ and $t=O(n)$ the cell count is linear in $n$.]

#pagebreak()
== Computing the code and choosing the alphabet
#sub[Downstairs functions from upstairs evaluations]
The selected length need not be a full tower level. To compute a basis of $V_j$, $0<=j<N$, at the intermediate field, use a basis with pole bound $h j$ at level $i+1$. Evaluate at its $h N$ split points, using the one-point algorithms in #rc(44). These evaluations are injective because $h j<h N$.

Impose equality of values on each orbit of the translation subgroup. The conditions are linear in the basis coefficients. A solution is fixed by every subgroup element, since the difference from its translate vanishes at every evaluation point and has the same pole bound. Conversely every invariant satisfies these equations. The fixed functions descend, with pole order divided by $h$ at infinity by total ramification and no poles elsewhere. Thus solving and retaining one coordinate per orbit gives exactly an evaluated basis downstairs. A complement for the secret quotient follows by elimination. All full lengths, field sizes and linear systems used here are polynomial in the input parameters.

#sub[Two choices of alphabet]
For $t=0$ the tower bound is $O(q^3 n/(log(q+1)))$ whenever $q log(q+1)<=n$. For larger budgets one can use a line with a larger field. In fact the following choice works for all $q$. Let $M=(q+3)n$ and choose a power of two
$ 4M/(log M) <= Q < 8M/(log M). $
For large $n$, $h=log Q>=(log M)/2$. With $d=ceil(n/h)-1$ and $b=ceil(3n/h)$ one has
$ R=q d+b <= M/h+1 <= Q. $
Since $h>=(log n)/2$, $D=R Q=O(q^2 n^2/(log^2 n))$. If $q log(q+1)>n$ and $q<=n$, then $(n log(q+1))/q < log^2 (q+1)<=log^2 (n+1)$. For $q>n$ the same ratio is at most $log(n+1)$ by monotonicity of $log(x+1) slash x$. Thus the line attains the smaller bound up to constants in this range. In the other range compare the two constructions directly. Multiplying by the bit costs of §3.12 gives the asserted public length. #qed

#sub[An intermediate regime]
Take $q=floor(n^(1/2))$. The tower gives $O(n^(5/2)/(log n))$ cells and $O(n^(7/2))$ public bits with unit weights. The displayed line choice gives $O(n^3/(log^2 n))$ cells. These are upper bounds on constructions. The row converse of Theorem 3.9 fixes the observation model and does not prove either cell count optimal.
#foot[The construction uses only evaluation matrices for one-point spaces. An averaging projection onto invariants would require division by $h$, which can be zero in the field.]

#pagebreak()

== 3.15. How short can the public key be? <length>
Let $n$ index the experiment and $L=L(n)>=1$ denote the number of private bits, polynomially bounded. Fix the verifier, the address domain, the qualification rule and all length parameters independently of the private string. Count every setup-dependent public bit, including public parameters and reference strings. A fixed algorithm that expands this key into a CNF is free. Transmitting that CNF in full would be a different cost.

#box[Theorem 3.16. An unrestricted lower bound][
Suppose one fixed qualifying list admits honest certificates, and on good setups a public decoder recovers the private string from *every* accepted tuple on this list. Let the probability of a bad setup be at most $delta$ for each string. If keys have length at most $B$, a test using $j>=1$ independent setups has chosen-message distinguishing gap at least
$ (j(1-delta)^2)/(2^(B+1-L)+j) - (j+1)delta. $
With fixed-length keys replace $B+1$ by $B$. For negligible $delta$, computational hiding implies $B-L=omega(log n)$.]

#run[Proof.][Good keys for different private strings have disjoint supports. Otherwise take an honest qualifying tuple for the first string. Public verification accepts it under the common key. Decoding that same tuple must give both strings. This argument requires recovery from arbitrary accepted certificates.]

Draw a uniform $z$ and challenge on $z$ versus its bitwise complement. Accept if the received key equals one of $j$ independent keys for $z$. In the second case a match requires at least one bad setup. In the first, write $p_(z,v)$ for the probability of key $v$ and a good setup on $z$. With $M=2^L$ and at most $K$ possible keys, acceptance is at least
$ 1/M sum_(z,v) p_(z,v) (1-(1-p_(z,v))^j)
  >= j/M sum_(p>0) p^2/(1+j p)
  >= (j M(1-delta)^2)/(K+j M). $
Here $(1-p)^j<=1/(1+j p)$. Cauchy–Schwarz uses at most $K$ positive terms by disjointness and total mass between $M(1-delta)$ and $M$. Take $K=2^(B+1)-1$ or $2^B$. Even $j=1$ contradicts hiding on any subsequence of logarithmic overhead. #qed

#sub[Long messages under ordinary one-way functions]
In Corollary 3.14 use a fresh uniform $n$-bit key $k$ as the private string and append $z xor H_L (k)$ for a pseudorandom expansion $H_L$. Recovery first obtains $k$. To hide $z$, change the inner private input to zero while retaining the mask. The reduction samples $k$ itself and uses chosen-input hiding. Now replace the independent expansion by uniform. Prediction and forgery reductions can generate the mask with the known chosen inner input.
#foot[This costs $L$ extra bits. For fixed $q$ and $t=O(n)$, §3.14 gives $L+O_q (n^2)$ bits in total. This attains the optimal leading term for $L/n^2 -> infinity$. The lower bound itself assumes no array or algebraic structure.]

#pagebreak()
== The distribution of public lengths
#sub[Short keys must be rare]
The argument of Theorem 3.16 also controls variable lengths, even when a few outputs are exceptionally long. For a uniform message let $mu_B$ be the probability of a key of length at most $B$. Let $Delta$ be the signed gap of the single-sample comparison used in that theorem, without any length cutoff. We have
$ max(0,mu_B-delta)^2 <= 2^(B+1-L) (Delta+2delta). $
Indeed the good mass on keys of length at most $B$ is at least $M(mu_B-delta)$, spread over fewer than $2^(B+1)$ positive entries of the good-probability table. Its contribution to the same-message collision probability is at least the sum of the squares of these entries divided by $M$. A different-message collision still has probability at most $2delta$.

For negligible failure and computational hiding, $mu_B$ is therefore negligible for $B=L+floor(c log n)$ for every fixed $c>0$. Since $L$ is polynomially bounded, multiplying this tail probability by $B$ still gives a negligible quantity. The expected key length for a uniform private message exceeds $L$ by $omega(log n)$ as well. The same negligible lower tail holds for any efficiently sampled message. Otherwise a test could challenge on that message versus a uniform one and distinguish by the public length alone.

#sub[Keeping the address length fixed]
For ordinary one-way functions one can also reduce the upper bound by changing the security parameter. This changes the exceptional probability. Keep $n$-bit addresses, the $2^n$ proof gap and fixed $q$, but take seed length $lambda=ceil(n^(1/d))$ for a fixed positive integer $d$. Let $t=O(n)$. In §3.13 use $k=ceil(n/(log_2 Q))$ as before and $b=ceil(3lambda/(log_2 Q))$. The tower still uses $O_q (n)$ cells. In the long-message construction the mask has a $lambda$-bit seed. The public length is
$ L+4lambda^2+4lambda(D+1)+8lambda D log Q=L+O_q (n^(1+1/d)). $
The binding estimate of §3.6 gives failure at most $2^(-lambda)$ eventually. All games run in polynomial time in $lambda$ by the uniform parameter argument at the end of §3.16. This includes evaluating the bit function on $n$-bit inputs. The Resolution conversion itself uses the outer parameter $n$.

For each fixed $xi>0$ this attains the optimal leading term on messages of length at least $n^(1+xi)$ by choosing $d>1/xi$. The next construction gives the leading term even for $L=n$, at the price of stronger assumptions.
#foot[The lower bound counts all setup-dependent public information available to verification and decoding. An independent external source of free public randomness is outside this accounting convention.]
#pagebreak()

== 3.16. A compact key for weighted disclosure <compact>
We can remove the grid from the public key using noninteractive zero knowledge. The proof must be sound even against unlimited computation. Computational soundness alone would leave open the existence of short refutations of the opposite side.

#box[Theorem 3.17. Public length independent of the threshold][
Assume the primitives below. For all $n$-bit addresses, a polynomial budget $q$, and efficiently computed integer weights $1<=w_x<=q+1$, the guarantees of Corollary 3.7 hold for $L$ private bits with the budget measured by total distinct weight. The length gap and recovery hold on every honest setup tape for large $n$. For each fixed $eta>0$ the total key length can be
$ L+O(n^eta). $
In particular for $L=n$ its ratio to the minimum tends to one. The result allows polynomial growth in witness length, circuit size and verification time.]

#sub[Hypotheses and parameters]
Use a security parameter $lambda$. Assume a pseudorandom generator with polynomial stretch, a pseudorandom bit function, and perfectly binding, computationally hiding noninteractive bit commitments as in §3.7. Commit to strings by independent bit commitments. Write $C(v;r)$ with fixed-length coins $r$.

Assume a reusable noninteractive zero-knowledge proof system for circuit satisfiability with perfect completeness and perfect soundness on every honestly generated reference string, and adaptive multi-theorem computational zero knowledge. A simulated reference string and a simulator can replace the string and honest proofs of adaptively supplied true statements without their witnesses. The reference string has length polynomial in $lambda$ independent of circuit size. All algorithms have polynomial clocks. These are stronger hypotheses than those of Theorem 3.3.

See Groth, Ostrovsky and Sahai #rc(46), §2 and Theorem 2, for the circuit proof interface under a subgroup decision assumption. Figure 2 there generates the reference string before the circuit is specified. Here the dealer samples the reference string as part of the public key. No security is claimed for a malicious dealer. The theorem assumes the stated interfaces explicitly.

#sub[The principle]
One commitment lets a reconstructed key certify any address. A second binds the randomness that determines every local disclosure. The certificate carries its share in the clear and a zero-knowledge proof of consistency. Verification of this proof becomes part of the witness relation in Lemma 3.4.
#foot[Only the reference string must be independent of the circuit size. No succinctness of the zero-knowledge proofs is required. Public parameters for the commitment, if used, must be counted and satisfy the same perfect binding and hiding requirements.]

#pagebreak()
== The verifier and the matching refutations
Choose independent uniform $lambda$-bit strings $k,a$ and independent opening coins $r,s$. A pseudorandom function under $k$ provides a bit $l_x$, a $lambda$-bit tag $v_x$ and a common $L$-bit pad $p$. Use separate injective input encodings for the label at $x$, each tag position at $x$ and each pad position. Publish
$ sigma, quad C_1=C(k;r), quad C_2=C((a,r);s), quad c=z xor p, $
where $sigma$ is the independent proof reference string. No proof is included in the public key.

#sub[The sharing polynomial]
Use $F_(2^h)$ with $h$ the least power of two at least $max(n+1,lambda+|r|)$. Encode $x$ as a distinct nonzero point $alpha_x$ and $(k,r)$ as one element $u$ by fixed bit padding. Expand $a$ into $q h$ pseudorandom bits and parse them as $A_1,...,A_q$. Set
$ f(X)=u+sum_(i=1)^q A_i X^i, quad
 d_x= ( [U^j] f(alpha_x+U) )_(0<=j<w_x). $
A uniform field construction starts with $b=1$ in $F_2$. If $b$ has absolute trace one, adjoin a root $y$ of $Y^2+Y+b$ and replace $b$ by $b y$. The polynomial has no root in the old field, since $Y^2+Y$ has trace zero. The relative trace of $y$ is one, so the new $b$ again has absolute trace one. Recursive arithmetic costs polynomial time in $h$.

#sub[Two witness formats]
+ *Local.* Supply $v_x,d_x$ and a proof under $sigma$ that there exist $k,r,a,s$ opening both commitments as displayed, with the claimed label, tag and list computed by the stated circuits. The statement includes the public commitments, address and claimed values. The honest oracle uses this format.
+ *Global.* Supply $v_x,k,r$. Verify $C_1$, the label and the tag directly.

Apply Lemma 3.4 to this relation, with the public data fixed. Perfect soundness and binding force the correct label and tag in both formats. In local mode they also fix $r$ and $a$, so all local lists come from the same polynomial. Any global witness gives $(k,r)$ immediately. Otherwise the difference of two polynomials consistent with a qualifying set is divisible by
$ product_x (X-alpha_x)^(w_x). $
Its degree is at most $q$, so it is zero. Solve by linear algebra to recover $u$, unpad $(k,r)$, decrypt $c$ and issue global witnesses. This works on all matching refutations via the extraction in Lemma 3.4.
#foot[Without binding $r$, two openings of the same key could give different constants. Over $F_5$ the traces of two constant polynomials $0,1$ at points $1,2$, respectively, interpolate to $X-1$. Its constant $4$ is neither opening. The second commitment prevents this inconsistency.]

#pagebreak()
== Adaptive security of Theorem 3.17
#run[What to score.][Use the signed prediction score of §3.5. For forgery, extract the tag from the final witness, converting a refutation by Lemma 3.4 if necessary. Score one only if the output verifies and the tag equals the true $v_x$ at an address with no certificate query. In the real game this counts every efficient successful forgery for large $n$. The opposite side requires exponentially many lines. In intermediate games the extra tag test is retained even when soundness is lost. Use a polynomial clock for extraction, returning failure on timeout.]

#run[Simulate before changing the statement.][Replace $sigma$ and the honest local proofs by the multi-theorem simulator. At this step the reduction knows witnesses for every request, including those chosen in response to prior proofs. It can run the public map to Resolution. From now on run the simulator algorithm directly on the specified statements with its fixed clock, using a dummy output if conversion fails. No guarantee concerning simulated proofs of false statements is used.]

+ Change $C_2$ to a commitment to zeros of the same length. The reduction knows $a,r$ and needs no opening of $C_2$ to answer requests. Replace the expansion of $a$ by independent uniform field elements. The seed is no longer used elsewhere.
+ Conditional on any $u$, the lists at fixed distinct points of total weight $W<=q$ are jointly uniform. The map from the $q$ nonconstant coefficients has rank $W$. To prescribe an arbitrary change in those lists with constant unchanged, impose residue zero modulo $X$ and the desired residues modulo the coprime powers $(X-alpha_x)^(w_x)$. The Chinese remainder theorem gives a polynomial of degree at most $W$. Hence sample fresh uniform lists on first request and cache them. Conditioning on the fixed request path proves exact adaptive equality as in §3.11.
+ Change $C_1$ to a commitment to zeros. The reduction knows $k$ for the scoring tests, while the simulated lists use no opening coins. Finally replace the pseudorandom function by a random function. The reduction can evaluate all labels, pad positions and target tags through this oracle. Every change is negligible by the respective assumption.

The last game hides the message perfectly. A fresh label is fair, and even when the target label is supplied the unqueried tag is independent uniform. Its guessing probability is $2^(-lambda)$. This tag test avoids any requirement that a set near the weight budget can be completed by requests of a prescribed weight.
#foot[The same experiments apply to raw witnesses, honest refutations or both. The computational claim concerns the honest oracle. The universal recovery guarantee uses soundness only on real public keys.]

#pagebreak()
== Accounting for every public bit
Let $A(lambda)$ be the total length of the two commitments, the reference string and any setup parameters other than the mask. In particular the second commitment includes a commitment to *all* the first opening coins. Their length is polynomial in $lambda$. None of these lengths depends on $q,n,L$ at fixed $lambda$.

#run[Polynomial security.][Let $A(lambda)<=C lambda^c$ eventually. Fix an integer $d$ with $c/d<eta$ and put $lambda=ceil(n^(1/d))$. Then public length is $L+A(lambda)$, and every computation above remains polynomial in $lambda$. The exponential proof gap in Lemma 3.4 is indexed by $n$ itself. The negligible functions in $lambda$ are negligible in $n$.]

For uniform security, a reduction given $lambda$ may have many candidate $n$ with that value. Here is the selection argument. A nonnegligible signed gap in one transition gives an inverse-polynomial absolute gap for some such $n$ infinitely often. Guess a fixed sufficient exponent for this polynomial in the reduction. Estimate both experiments for every candidate $n$ by independent local runs, since both distributions can be sampled, including the ideal random function by caching. There are at most $lambda^d$ candidates. Hoeffding’s inequality and a union bound give simultaneous errors below one eighth of the target gap except with exponentially small probability using polynomially many samples. Select the largest estimated absolute gap and its sign. One fresh challenge now distinguishes with inverse-polynomial advantage. This proves the stated uniform conclusion. #qed

#sub[What remains between the bounds]
#table(columns:(1.27fr,1.21fr,1.05fr),
 table.header(th[Assumptions],th[Public bits],th[Parameters]),
 [Hiding and universal recovery], [$L+omega(log n)$ required], [Any encoding],
 [One-way functions], [$L+O_q (n^2)$ sufficient], [Fixed $q$, $t=O(n)$],
 [Theorem 3.17], [$L+O(n^eta)$ sufficient], [Every fixed $eta>0$])
The lower bound concerns excess bits beyond the private message. The leading term for an $n$-bit message is settled under the stronger assumptions. The optimal additive overhead under ordinary one-way functions remains open.

#sub[Conditional sharpness of the scale]
Allow native perfectly binding string commitments. If the combined length $A(lambda)$ is linear and all transitions have advantage $2^(-Omega(lambda))$ against nonuniform circuits of size $2^(o(lambda))$, take any efficiently computed, polynomially bounded $lambda(n)=omega(log n)$. The circuits implementing the reductions at length $n$ have size polynomial in $n$ and $lambda$, hence $2^(o(lambda))$. The sum of the losses is negligible in $n$. This gives $L+O(lambda)$ bits under these extra assumptions.
#foot[The last implication is a parameter tradeoff. It does not assert that bitwise commitments or the cited circuit proof construction attain linear total length and exponential security.]

#pagebreak()

== 3.17. Beyond a single threshold <policies>
#box[Corollary 3.18. General disclosure rules][Theorem 3.17 holds for any fixed, efficiently decidable monotone qualification rule with the following sharing algorithms. Given a secret $(k,r)$, one polynomial-length random tape and an address, compute its share in polynomial time. Every unqualified set has the same joint share law for all secrets. Every qualifying set recovers the secret in polynomial time in the input length, for every tape. The oracle permits requests as long as their set remains unqualified.]

Expand $a$ to the sharing tape. Prove correct generation of each supplied share in local mode. Binding fixes the secret and tape, so recovery is exact. After replacing the expansion by random bits, use a single independent sharing of zero for all requests. The transcript argument gives the same law, even for overlapping observations. The tag test and all public lengths are unchanged. #qed

#sub[An example with overlapping populations]
Suppose certificates are issued at addresses in two public sets $A$ and $B$. Require two distinct addresses in $A$ and three distinct addresses in $B$. Some addresses belong to both. An address in the intersection may contribute to both counts, and requesting it repeatedly still supplies just one observation per count.

Write the secret as $u$. Choose a uniform string $v$ of the same length and share $v$ on $A$ with threshold two, using a degree-one polynomial. Independently share $u xor v$ on $B$ with threshold three, using a degree-two polynomial. Use the nonzero address encoding of §3.16. Each local certificate includes whichever of these evaluations apply. With both thresholds met, interpolation recovers both strings. If either threshold fails, its observed shares have a distribution independent of its input. The other input is marginally uniform, so the joint law is independent of $u$ even at overlapping addresses.

#sub[Composition]
Use the formula construction of Benaloh and Leichter #rc(49). Take a uniform polynomial-size monotone formula with polynomially bounded positive weighted thresholds on efficiently recognizable address sets as leaves. At a conjunction split the input into two uniformly masked strings as above. At a disjunction send the same input to both children. Use independent tapes in the child schemes. At each leaf use the sharing polynomial and coefficient lists of §3.16. Return every applicable leaf share at the queried address.

Induction on the formula proves recovery for qualifying sets. For a failed disjunction both child laws are constant in the input and conditionally independent. For a failed conjunction the masking argument applies even if the other child succeeds. This proves privacy for every unqualified set and completes the example. The formula affects the cost of generating and verifying certificates. Its description is fixed independently of setup.
#foot[The two commitments bind one opening and one tape seed for the entire policy. Publishing a separate pair of commitments for every clause would change the public length.]
]
#pagebreak()
= 4. Certifying a program by its behavior <synthesis>
For a unique witness, a lookup program can store the witness, check an index format and return the indexed bit. A checker verifies the witness and compares the program to the fixed compiler output. Conversely, running any correct implementation on all $k$ indices recovers the witness under a common execution clock. A single wrong coordinate can spoil the assembled witness. Change the queries to all parity masks. For $r,z in Ftwo_2^k$, put
$ chi_z (r)=⟨ z,r ⟩ = ⨁_(j=1)^k z_j r_j. $
If $R_u={z}$, the target language accepts precisely the length-$k$ strings $r$ with $chi_z (r)=1$. If $R_u$ has several members, the public specification permits *any one* of these parity functions. Each successful program must correspond, exactly or approximately, to one fixed valid $z$ across the probe distribution. This relational specification covers ordinary many-to-one functions. Uniqueness gives a single public language.

#subhead[A checker for exact programs]
Use programs that evaluate acyclic XOR circuits on $k$ bits, with constants, and reject strings of other lengths. Impose a fixed polynomial encoding-size limit $b(|u|)$ large enough to include a direct parity circuit for every valid $z$. For example such a circuit uses at most $k$ XOR gates beyond its inputs. The fixed interpreter validates the circuit and provides a common polynomial bound $B(|u|)$ on every designated probe. It also has a uniform polynomial bound in $|u|+|x|$ on all input strings $x$, from which the per-core constants of Section 1 can be computed.

Verify a circuit by propagating an affine form $(a_0,a_1,...,a_k)$ at every wire. At an input wire use its coordinate vector. At a constant wire use the constant term. At an XOR gate add the two parent vectors over $Ftwo_2$. Accept if the output constant is zero, the output coefficients form a $z$ satisfying $R(u,z)$, and the size and syntax checks pass. Induction on the gate order proves soundness for every input. The checker uses polynomial time and accepts different circuits with the same behavior, including circuits with cancellations or shared subexpressions. An accepted circuit itself can serve as the certificate. Given $z$, the direct circuit always passes.

#subhead[The approximate search objective]
Allow a campaign to return arbitrary program code $C$, including randomized programs. Run it from a fresh initial state with independent coins on each mask. A malformed output or timeout counts as an error. Define $A_(B,epsilon) (u)$ to contain the codes for which some $z in R_u$ satisfies
$ Pr_(r,omega) [ C(r,omega) " returns " chi_z (r) " within " B(|u|) " steps" ]
  >= 1/2 + epsilon, $
where $r$ is uniform and $0<epsilon<=1/2$. Here $B$ and a rational advantage schedule are computable in polynomial time. In the efficient applications $B$ is polynomially bounded and $1/epsilon$ is polynomially bounded. The production event is meaningful without a certificate of the code’s agreement. The next theorem converts such an untrusted program into a verified witness and hence an exact certified program.

#pagebreak()
== 4.1. Recovering a witness from a noisy program <decoder>
#result[Theorem 4.1. Clocked recovery with explicit query cost][
If $C in A_(B,epsilon) (u)$, there is a uniform randomized algorithm that outputs a verified member of $R_u$ with probability at least $3/4$. It uses $k M$ invocations of $C$, each stopped at $B(|u|)$ source steps, where $d$ is least with $M=2^d-1 >= k/epsilon^2$. It checks at most $M+1$ candidate witnesses. All additional work is polynomial in $|u|, |C|, B(|u|)$ and $1/epsilon$.
]

#subhead[Decoder]
+ Draw $d$ independent uniform masks $v_1,...,v_d in Ftwo_2^k$. For every nonzero $a in Ftwo_2^d$ form $v(a)=⨁_(i:a_i=1) v_i$.
+ For each coordinate $j$ and nonzero $a$, cache one answer $g_(j,a)$ from $C(e_j+v(a))$, using fresh coins for this call. Here $e_j$ is the $j$th unit vector. Replace failures by zero.
+ Try all $b in Ftwo_2^d$. Form $z'(b)$ whose $j$th bit is the majority over $a != 0$ of $g_(j,a) ⊕ ⟨ a,b ⟩$. Return the first $z'(b)$ for which $R(u,z'(b))=1$. If none passes, report failure.

#run[Proof.][Fix one witnessing $z$ before drawing the masks. For the guess $b_i=⟨ z,v_i ⟩$ we have $⟨ a,b ⟩=chi_z (v(a))$. A correct answer on query $e_j+v(a)$ then casts a vote for $z_j$. For fixed $j$, each queried mask is uniform. Any two distinct nonzero coefficient vectors $a,a'$ are linearly independent over $Ftwo_2$, so their two subset sums are independent uniform masks. Fresh call coins preserve pairwise independence of the correctness indicators. Replacing failures by a fixed bit can only increase the probability of matching the target from its value when all failures counted as errors.]

The mean number of correct votes per coordinate is at least $M(1/2+epsilon)$ and its variance is at most $M/4$. Chebyshev’s inequality bounds the probability of a wrong majority by $1/(4M epsilon^2)$. A union bound over the $k$ coordinates gives failure at most $k/(4M epsilon^2)<=1/4$. On the complementary event the correct guess produces $z$ unless an earlier guess already produced a valid witness. By minimality, $M+1<2(k/epsilon^2+1)$. Caching uses $k M=O(k^2/epsilon^2)$ calls even though the same votes are used in all guesses. This is the elementary Goldreich–Levin list decoder with a public witness test and a charged per-probe clock. #rc(4)

#run[Why the common clock matters.][A program storing only $u$ could otherwise enumerate witnesses afresh on every call and answer perfectly. Bounding the discovery campaign alone does not bound this execution time. A description printed in $t$ steps has length at most $t$, so interpreting it for $B$ source steps per query incurs only polynomial overhead in $t+B+|u|$.]


#subhead[An exhaustive two-bit check]
For $k=2$ and $epsilon=1/4$, the decoder uses six random masks. For each admissible pair of a witness and a deterministic four-entry answer table, enumerate all $4^6=4096$ ordered mask tuples. For each tuple, run the decoder with the public test $z'=z$ and count the lists containing $z$.

#table(columns: (1.45fr, 0.7fr, 1.3fr), inset: (x: 6pt, y: 3.5pt),
  table.header(tablehead[Flipped probe], tablehead[Pairs], tablehead[Successes per 4,096 tuples]),
  [None], [4], [4,096],
  [One of 01 or 10], [8], [4,032],
  [One of 00 or 11], [8], [3,970],
)

#pagebreak()
== 4.2. Synthesis thresholds and an example <example>
Let $p_t (u)=m_t (A_(B,epsilon) (u) ∣ u)$ count production of approximate programs. For fixed task parameters there are constants $c_1,c_2>0$ and nondecreasing polynomials $P_1,P_2$ such that, with $N=|u|$,
$ mu^R_(P_1 (N+t+B(N)+ceil(1/epsilon)+1)) (u) &>= (3/4)c_1 p_t (u), \
  p_(P_2 (N+h+1)) (u) &>= c_2 mu_h^R (u). $
For the first inequality a fixed prefix runs the producer and applies Theorem 4.1, then the outer checker verifies its answer. The converse prefix runs the verified witness procedure and writes the exact parity program. The public clock covers that program. Compiling an exact circuit after extraction yields a constant multiple of the same success probability as verified circuit mass at a polynomially enlarged horizon.

#run[Average case.][For the preimage relation at $u=(1^n,f(X))$ under an ordinary one-way function, every polynomial-time campaign has negligible probability of producing even an approximate program for *any* valid preimage, for each fixed inverse-polynomial advantage. A successful campaign followed by the decoder would invert $f$. Each public sample admits a short exact circuit. If $f$ is injective on each input length, each sampled specification defines one language. A length-preserving one-way permutation is a special case. #rc(4)]

#run[Worst case.][Take $R$ to be satisfaction on uniquely satisfiable CNFs. If $"NP"="RP"$, the prefix search of Corollary 3.2 builds an exact program. Conversely, apply Valiant–Vazirani isolation to an arbitrary satisfiable formula. With inverse-polynomial probability the result has a unique assignment. Use equivalence clauses for the hash gates so that extending an assignment to their auxiliary variables is unique. A finder with success at least $2/3$ on that promise, followed by the decoder, recovers a satisfying assignment with conditional probability at least $1/2$. Project it to the original variables and verify it. Unsatisfiable inputs never pass. Polynomial repetition gives an RP algorithm. Thus permitting inverse-polynomial prediction advantage leaves the same worst-case threshold. #rc(6)]

#subhead[Why reading the coordinates can fail]
For $k=3$ take $z=101$ and flip its correct parity answers on masks $100$ and $101$. The noisy function has agreement $6/8$ with the true parity. Reading only the unit probes gives $001$.

#table(columns: (1.8fr,) + (0.53fr,) * 8, inset: (x: 3pt, y: 4pt),
  table.header(tablehead[Probe], ..("000","001","010","011","100","101","110","111").map(x => tablehead(x))),
  [$chi_(101)$], [0],[1],[0],[1],[1],[0],[1],[0],
  [Noisy answer], [0],[1],[0],[1],[0],[1],[1],[0],
  [$chi_(001)$], [0],[1],[0],[1],[0],[1],[0],[1],
)
Checking all eight parities gives exactly three with agreement at least $6/8$, namely $001$, $011$, and $101$. The relation $(z_3,z_1,z_2)=(1,1,0)$ selects $101$. At exactly $1/2$ agreement the constant-zero program qualifies for every nonempty witness set, since each nonzero parity is balanced. A positive advantage is essential.

#pagebreak()
= 5. The canonical pair of Resolution <canonical>
For $Y=(G,1^L)$ let $A$ consist of inputs with a Resolution refutation of $G$ of bit length at most $L$. Let $D$ consist of inputs with satisfiable $G$. Both are NP sets and they are disjoint. A one-sided separator has a polynomial clock, accepts each $Y in A$ with probability at least $2/3$, and never accepts on $D$. Its behavior on the remaining unsatisfiable formulas is unrestricted.

#result[Proposition 5.1. One-sided separation and promise zero error][
The following are equivalent. (i) The pair $(A,D)$ has a one-sided randomized polynomial-time separator. (ii) For some fixed sound, polynomial-time refutation checker $Q$, the verified $Q$-proof mass is uniformly inverse-polynomial on $A$ at a polynomial horizon. (iii) A randomized algorithm decides which side holds with zero error and polynomial expected time on the promise $A union D$. In (ii), $Q$ may be required to include Resolution. Its proofs may exceed $L$.]

#run[Proof.][From a separator, define a second proof rule in addition to Resolution. Fix a polynomial $t(N)$ bounding the separator’s coin use. A proof $(1^L,omega)$ passes if $|omega|=t(|Y|)$ and replay on $(G,1^L)$ with tape $omega$ accepts. On satisfiable $G$ every tape rejects, since every finite tape has positive probability. The rule is sound. On $A$, sampling a tape supplies a proof with probability at least $2/3$. Conversely sample and verify $Q$-proofs repeatedly as in Proposition 1.1. On $D$ soundness gives zero acceptance.]

To see (iii), construct a polynomial map $sigma$ that exchanges the two promise sides. Given $(G,1^L)$ form $H=Ref_(s') (G)$, where $s'=poly(|Y|)$ covers any refutation within the bit cap in the chosen line encoding. If $Y in A$, then $H$ is satisfiable. If $Y in D$, a satisfying assignment of $G$ yields a Resolution refutation of $H$ within a fixed polynomial bit bound $q(|Y|)$. Thus $sigma(Y)=(H,1^(q(|Y|)))$ exchanges the sides. This is the symmetry construction of Pudlák. Run fresh one-sided tests on $Y$ and $sigma(Y)$ in each round. On the promise only the correct side can announce success, and it does so with probability at least $2/3$. Conversely, truncate an expected-polynomial zero-error solver at three times its promise expectation bound, accepting only a completed answer for $A$. Off-promise behavior of the zero-error solver is immaterial. #rc(1) #rc(7)

#subhead[What a promise reduction gives]
The parity-game winner problem reduces to this pair #rc(8). Thus a promise zero-error separator would put parity games in ZPP, the class of zero-error expected-polynomial-time languages. Recent work reports deterministic polynomial-time algorithms for these games #rc(18). We retain the reduction as an example and do not rely on hardness of parity games. Deterministic separation corresponds to weak automatability of Resolution #rc(7) #rc(13).

Theorem 3.1 explains the quantifier over proof systems. On its generated family one can take $Q=EF$ and write a proof efficiently. A lower bound for weak automatability requires an obstruction to *every* eligible $Q$ on the canonical promise.

#pagebreak()
== 5.1. A density criterion for weak automatability <density>
Let $f$ now be a length-preserving one-way *permutation*. Draw $x,r$ independently and uniformly from ${0,1}^n$ and put $y=f(x)$. Build the ordinary circuit CNF $F_(y,r)$ for
$ exists z in {0,1}^n : f(z)=y and ⟨ z,r ⟩=0. $
Use both directions of every gate equivalence. For parity zero, $F_(y,r)$ is satisfiable. For parity one, it is unsatisfiable because $x$ is the unique preimage. For an integer polynomial $q$ put $Y_(y,r)=(F_(y,r),1^(q(n)))$. Let $delta_q (n)$ be the probability, over these draws, that $F_(y,r)$ has a Resolution refutation of bit length at most $q(n)$. This is the unconditional density among all pairs $(y,r)$.

#result[Theorem 5.2. A density criterion from inverse parity][
For every fixed sound polynomial-time refutation checker $Q$ and every polynomial horizon $H$, $Expect_(x,r) [mu_(H(n))^Q (Y_(f(x),r))]=negl(n)$. If the canonical pair has a one-sided polynomial-time separator, then $delta_q (n)$ is negligible for every polynomial $q$. Consequently, a single one-way permutation and a single cap with inverse-polynomial density infinitely often would rule out that separator.]

#run[Proof.][Consider any efficient randomized test that announces 1 only upon evidence that the CNF is unsatisfiable. Let $a_y$ be its probability of announcing 1 over a random mask and its coins. Use its output bit as a prediction of $chi_x (r)$, giving 0 on silence. If $x != 0^n$, exactly half the masks have parity zero, and all announcements occur on parity one. Agreement is exactly $1/2+a_y$. If $x=0^n$, the test is always silent and agreement is one.]

Write $p=Expect_y a_y$. For $0 < epsilon < 1/2$, $Pr_y [a_y>=epsilon]>=(p-epsilon)/(1-epsilon)$ whenever the right side is positive. If $p>=2epsilon$ infinitely often for a fixed inverse-polynomial $epsilon$, at least an $epsilon$ fraction of those images have advantage at least $epsilon$. Run Theorem 4.1 with the test as a fresh randomized oracle on each requested mask, building its CNF on demand. Check candidates by $f(z)=y$. The inverter succeeds with probability at least $(3 epsilon)/4$ at those lengths, contradicting one-wayness. Thus $p$ is negligible.

A verified $Q$ trial stopped at $H(n)$ is such a test. Its mean announcement rate is exactly the stated mean mass. A one-sided canonical separator is also such a test and its mean announcement rate is at least $(2/3)delta_q (n)$. These two substitutions prove the theorem.

#run[What remains to prove.][The density is a statement about the *existence* of short Resolution proofs. The proof-size hypothesis permits arbitrarily expensive construction. For coordinate masks, if every nonzero inverse bit has a short refutation, repeating the one-sided separator on each coordinate $O(log n)$ times and taking the OR recovers the inverse with high probability by a union bound. Random masks give a different family and tolerate inverse-polynomial coverage. Establishing this density for a concrete one-way permutation remains open. Collisions complicate sampling, but §5.3 shows that the density implication itself survives.]


#pagebreak()
== 5.2. Short proofs despite hardness in every sound system <all-systems>
The density argument also gives an ensemble supported entirely on unsatisfiable formulas. The generator supplies a short certificate for every sampled formula.

#result[Corollary 5.3. Joint generation with hardness in every sound system][
Assume a length-preserving uniform one-way permutation exists. There is a polynomial-time joint generator of unsatisfiable CNFs and short refutations in one fixed, globally sound system $Q_f$ that includes Resolution. For *every* fixed globally sound polynomial-time refutation checker $Q$ and *every* polynomial $H$, the mean verified mass of $Q$-refutations on these public inputs is negligible. This holds when $Q=Q_f$ and when $Q=EF$.
]

#run[Construct the generator.][In the experiment of Theorem 5.2 the event $chi_x (r)=1$ has probability $(1-2^(-n))/2 >= 1/4$ for $n>=1$. Conditional on this event, $x$ is uniform over nonzero strings and $r$ is uniform on the affine hyperplane $chi_x (r)=1$. To sample in strict polynomial time, draw $x$ uniformly and replace $0^n$ by $e_1$. Take the first set bit $j$ of $x$, draw the other $n-1$ bits of $r$ uniformly, and choose $r_j$ to force the parity to one. Replacing the zero draw by a fresh uniform nonzero string would give the exact conditional law. The two samplers can differ only on that zero draw, so their total variation distance is at most $2^(-n)$. This uses exactly $2n-1$ random bits. Output the formula $F_(f(x),r)$ and retain $x$ to make the proof.]

#run[Define a globally sound checker.][Besides ordinary Resolution, $Q_f$ accepts a tagged tuple $(1^n,y,r,z)$ for a CNF $F$ when the lengths are correct, $F$ equals the recomputed $F_(y,r)$, $f(z)=y$, and $chi_z (r)=1$. Injectivity forces every preimage of $y$ of that length to be $z$. The formula requires a parity-zero preimage, so this rule always certifies an unsatisfiable formula. The generator supplies $z=x$ and the entire certificate has polynomial length.]

#run[Transfer hardness to the positive samples.][Fix $Q$ and $H$. A verified search on the bare formula is an eligible test in the proof of Theorem 5.2, with the security parameter supplied as usual. Its mean success on the distribution conditioned on parity one is at most four times its unconditional mean. Replacing the conditional sample by the strict-time generator adds at most $2^(-n)$. Both terms are negligible. The same reasoning applies to production followed by a polynomial-time proof check. Soundness here is required on every satisfiable CNF. A rule sound only under a promise that its input is unsatisfiable could accept an empty certificate.]

#subhead[The outstanding Resolution length bound]
The joint generator gives short $Q_f$ proofs on every sample. If Resolution were weakly automatable, then for each fixed polynomial cap the probability that a sampled formula *admits* a Resolution refutation within that cap would be negligible. Conversely, a noticeable density for one cap would preclude even a one-sided randomized separator. Corollary 6.4 shows that circuit design alone can make the density zero. The first distribution in Theorem 3.1 already has short Resolution proofs on every sample and a public EF proof constructor.

#pagebreak()
#set text(size: 11.8pt)
== 5.3. Recovering a whole preimage list <list>
There is a stronger consequence of one-sidedness. An announcement gives an exact linear equation on *every* preimage. This permits recovery without predicting parity on silent probes. It also removes injectivity from the density criterion.

#result[Theorem 5.4  /  One-sided announcements for an arbitrary function][
Let $f$ be polynomial-time computable on $n$ bits. Use the same gate encoding of $f(z)=y$ and even parity as in §5.1. Use a uniform polynomial-time circuit construction for $f$. Fix $y$ in its image and an efficient randomized test on uniform masks $r$ that can announce only if $F_(y,r)$ has no model. Write $a_y$ for the announcement probability. Given a lower bound $a_y>=alpha>0$, one can list *all* length-$n$ preimages of $y$ with probability at least $1-eta$ using at most
$ n ceil((2/alpha) ceil(log_2 (n/eta))) $
test calls and at most $2/alpha$ candidate evaluations, for $0<eta<1$. The remaining work is polynomial in $n,1/alpha,log(1/eta)$ for efficiently given parameters.]

#run[Proof.][Each announcement certifies $⟨r,z⟩=1$ for every preimage $z$. In particular, if the preimages span a linear space of dimension $d$, then $a_y<=2^(-d)$. Indeed the equations on $r$ imposed by $d$ independent preimages have joint probability $2^(-d)$. Additional equations can only reduce it.]

Start with no rows. While the current row span has uniform mass $2^("rank"-n)<alpha/2$, draw fresh masks and run the test with fresh coins. Retain the first announced mask outside the span and use it as a new row with right-hand side one. Each trial increases rank with probability at least $alpha/2$, conditionally on the entire history. Stop with failure after $ceil((2/alpha) ceil(log_2 (n/eta)))$ unsuccessful trials at a stage. A stage fails with probability at most $exp(-ceil(log_2 (n/eta)))<=eta/n$. Sum over at most $n$ stages.

At exit, the affine system is consistent because it contains every preimage. Its solution set has size $2^(n-"rank")<=2/alpha$. Enumerate that space by elimination and retain precisely the strings mapping to $y$. This proves the theorem. #qed

#sub[Consequence for ordinary one-way functions]
If the mean announcement probability over $y=f(X)$ were at least $2 alpha$ infinitely often for inverse-polynomial $alpha$, at least an $alpha$ fraction of images by sample weight would satisfy the hypothesis. Running the bounded algorithm with $eta=1/4$ would invert with probability at least $3 alpha/4$. Thus the mean verified mass is negligible for *any* one-way function. If a one-sided separator exists, its announcement rate is at least two thirds of the short-proof density, so that density is negligible too. The joint generator of Corollary 5.3 still uses injectivity. A single odd preimage alone cannot certify unsatisfiability in the presence of collisions.

#sub[When can there be any such masks?]
For fixed $y$ in the image, the fraction of masks making the formula unsatisfiable is either zero or exactly $2^(-d)$. It is zero precisely when an odd number of preimages sum to zero. Such a dependency adds their equations to $0=1$. Conversely, if no odd dependency exists, assigning one to every preimage extends linearly to their span. Its extensions to the ambient space give exactly $2^(n-d)$ masks.

#pagebreak()

== 5.4. Noisy announcements and simultaneous recovery <noisy>
One-sided soundness in Theorem 5.4 means that every announced equation is true throughout the fiber. We now allow errors that may depend on the particular preimage. Fix an image $y$ and write $A(r,omega)$ for a randomized announcement bit on a uniform mask. For each preimage $z$ set
$ p=Pr[A=1], quad e_z=Pr[A=1 " and " ⟨r,z⟩=0]. $

#result[Theorem 5.5  /  Recovery with per-preimage error][
Let $0<gamma<=1/2$. If $p-2e_z >= gamma$ for every preimage, the fiber has at most $1/(4gamma^2)$ elements. Given $gamma$ and $0<eta<1$, a randomized algorithm lists the entire fiber with probability at least $1-eta$ in time polynomial in $n,1/gamma,log(1/eta)$ and the running time of the test. The list contains no false candidates.]

#run[Proof.][Put $g(r)=Expect_omega (-1)^(A(r,omega))$ and $psi_z (r)=(-1)^(⟨r,z⟩)$. The zero vector cannot satisfy the hypothesis because $e_0=p$. For nonzero $z$ the parity is balanced, giving]
$ Pr[A=⟨r,z⟩]=1/2+p-2e_z, quad
  Expect_r g(r) psi_z (r) = 2(p-2e_z). $
The $psi_z$ are orthonormal. Projecting $g$ onto the span of the characters belonging to the fiber gives
$ 4 gamma^2 abs(f^(-1)(y)) <= sum_(z in f^(-1)(y)) (Expect_r g(r) psi_z (r))^2 <= Expect_r g(r)^2 <= 1. $

Perform every guess in the decoder of Theorem 4.1, retaining all candidates verified by $f(z)=y$. For any fixed preimage the correct guess recovers it with probability at least $3/4$. The guesses for distinct preimages need no independence. Repeat the entire decoder with fresh randomness
$ max(1,ceil(log_4 (1/(4 gamma^2 eta)))) $
times and take the union. The probability of omitting some preimage is at most $eta$ by the size bound and the union bound. #qed

#sub[Comparison of hypotheses]
If the probability of announcing a false equation for at least one preimage is at most $b$, then every $e_z<=b$, and $p>2b$ suffices with $gamma=p-2b$. The per-preimage statement also allows different error events for different witnesses. In the sound case, Theorem 5.4 gives the candidate bound $2/p$ and avoids decoding every parity guess.

#sub[An average-case consequence]
Fix an efficiently computable test for images of a one-way function. If an inverse-polynomial fraction of sampled images satisfied the hypothesis for an inverse-polynomial $gamma$ at infinitely many lengths, running the list algorithm with $eta=1/4$ and returning any verified candidate would invert on a nonnegligible fraction. Thus even this noisy form of simultaneous correlation is rare. The argument requires no advance information about which images satisfy the hypothesis.
#pagebreak()

#set text(size: 12pt)
= 6. Every nonzero parity mask is hard <allmask>

Fix a Boolean circuit $C$ on $n$ data bits. Its *gate CNF* has a variable for every wire value and a clause for each forbidden gate tuple. Pin the outputs to $y$. Add a private circuit on the same inputs $z$, with output pins demanding $R z = beta$ over $FF _2$. Call this formula $F(C,y,R,beta)$. A probe is *affine* when every probe wire computes an affine form of $z$. We use fan-in at most two, allowing XOR, constants and copies. Gates of the forward circuit can be nonlinear. The probe shares only primary inputs with that circuit. Write $S$ for the minimum number of lines in a DAG Resolution refutation, with weakening allowed.

#result[Theorem 6.1  /  All outputs and all nonzero masks][
There is a polynomial-time-uniform family $H_n$ of polynomial-size circuits computing the identity. Fix any constant $b_0>0$. For every sufficiently large $n$, take any $x$, any nonzero $r$ and the wrong bit $beta != ⟨r,x⟩$. Any private affine implementation of this probe with at most $b_0 n$ gates satisfies
$ S(F(H_n,x,r,beta)) >= 2^(c_(b_0) n), quad c_(b_0) > 0. $
The same bound holds for every consistent system of at most 94 affine equations that $x$ fails to satisfy, with the same probe budget. The direct identity has an $O_(b_0) (n)$-line proof in every such case. ]

#sub[Why one linear layer is insufficient]
If the first stage computes $u=A z$ by short XOR chains, a probe can copy one row. Once $u$ is fixed, this particular probe can be easy. The nonlinear stage first replaces disjoint triples $(a,b,c)$ by $(a,b,c ⊕ a b)$. One parity alone cannot determine the third output of a triple. Many such triples can act together even when a proof line names intermediate parities of the entire input.

#diagram()
#sub[Three steps in the proof]
We show that a short list of affine observations leaves many third outputs freely assignable (§6.1). We give each small group of matrix rows many triples that occur just once in those rows (§6.2). Finally we use these triples to repair a missing row while keeping a narrow proof line false (§6.3). The inverse stage disappears under a restriction (§6.4). The proof uses no computational hardness assumption.

#pagebreak()
== 6.1. Prescribing many nonlinear bits <reserve>
Let $f(a,b,c)=c ⊕ a b$. Its two fibers, meaning the sets of triples with specified output bit, are
$ U_0={000,100,010,111}, quad U_1=U_0+001. $
The three nonzero vectors of $U_0$ form a basis of $FF _2^3$. Consequently, in either fiber the differences from its indicated translate of $000$ span the entire input space. We will need this property even when observations involve several triples at once.

#result[Lemma 6.2  /  Affine observations][
Let $E$ index disjoint triples $z_j$ and let $L$ be a list of $h$ affine forms in their bits. There is a set $J subset.eq E$, depending only on the linear parts, with $|E without J|<=h$. Starting at any assignment, one can prescribe all the values $f(z_j)$ for $j in J$ arbitrarily and simultaneously, preserving $L$ and leaving the triples outside $J$ unchanged.]

#run[Proof.][Write the linear part as $sum_j L_j z_j$ and set $V_j="im"(L_j)$, $W_I=sum_(j in I) V_j$. Choose $J$ minimizing $dim W_J+|E without J|$. The choice $E$ costs at most $h$. Write $r=dim W_J$, $p=|J|$. Comparing with the empty set gives $r<=p$. Comparison with each $I subset.eq J$ gives]
$ dim W_I >= |I|-(p-r). $

For each $j in J$ take the three vectors $L_j (100),L_j (010),L_j (111)$, and add to each list the same $p-r$ independent dummy vectors in a complementary space. Every nonempty collection of lists now spans at least as many dimensions as there are lists in the collection. We can choose one vector per list independently in the linear algebra sense. Here is a proof of this form of the independent transversal theorem. #rc(17)

If a proper nonempty collection is tight, solve it by induction and quotient by its span. The dimension condition for the other lists follows by adjoining the tight collection. Otherwise choose a nonzero vector in the first list, quotient by it and use the unit of slack in every remaining nonempty collection. The empty and singleton cases are immediate. Lifting the chosen vectors preserves independence.

At least $r$ of the $p$ representatives must be drawn from the original lists. They form a basis of $W_J$ from distinct blocks. Start each block in its prescribed fiber at $000$ or $001$. The discrepancy from the old observation vector lies in $W_J$. Express it in this basis. In each selected block, add the corresponding basis direction of $U_0$ if its coefficient is one. The fiber stays fixed and the discrepancy vanishes. #qed

#sub[Why the discarded triples must be chosen first]
Suppose a clause names many parities shared across blocks. A particular falsifying assignment might offer several ways to change a third output. Choosing a flexible block from that assignment would be circular, since the argument needs to remove its row *before* finding the assignment. Minimizing the dimension expression depends only on the observed linear forms. It selects the same usable blocks for every possible falsifying assignment.

#pagebreak()
== 6.2. An explicit supply of private triples <expand>
Partition the first $3 floor(n/3)$ inputs into triples. Any remaining bits pass through unchanged. We construct an invertible binary $n times n$ matrix $A$ applied *after* the triple transformation $B$. A triple is private to a row set $T$ if exactly one occurrence from that triple appears across its row lists, and that occurrence reads the third transformed bit.

#result[Lemma 6.3  /  Sparse rows at every length][
For an absolute $rho>0$ and all sufficiently large $n$, one can construct $A$ deterministically in polynomial time with at most $D=513$ entries per row list. Each set of $1<=t<=rho n$ rows has at least $95t$ private triples.]

#run[Local construction.][Set $eta=2^(-28)$, $Delta=16^512$, $Q=Delta/64$. Fix a bipartite graph on $Delta$ ports and $Q$ slots, each port listing 256 slots. Every $l<=eta Delta$ ports together visit at least $192l$ slots. To prove existence sample each list entry independently with replacement. For a fixed $l>=1$ the failure probability is at most]
$ binom(Delta,l) binom(Q,192l) (192l/Q)^(256l)
   <= [e^193 12288^64 (l/Delta)^63]^l < 2^(-600l). $
Summing gives less than one. Fix the first successful table by finite exhaustive search. At least $128l$ slots occur exactly once for each such collection, since $256l$ occurrences cover at least $192l$ slots. These are absolute constants. The search makes the construction impractical, but its cost is independent of $n$.

#run[Connecting the tables.][We use a local graph and spectral mixing, in the spirit of #rc(16). Take $s=ceil(sqrt(n/Delta))$, $M=s^2$. On pairs modulo $s$ use the four permutations]
$ (a+2b,b), quad (a+2b+1,b), quad (a,b+2a), quad (a,b+2a+1) $
and their inverses. Add eight stay labels. By the Margulis–Gabber–Galil estimate #rc(15), the lazy transition is positive semidefinite with all nonconstant eigenvalues at most $(1+5 sqrt(2)/8)/2 < 0.95$. Join two copies of the vertex set by all length-512 labeled walks. This bipartite multigraph has degree $Delta$ and normalized nonconstant singular values at most $lambda=0.95^512 < eta/8$.

Put a separate local table at every vertex, matching its incident edges bijectively to the ports. Assign a distinct input triple to every slot at every vertex. This fits because $2M Q=M Delta/32<n/8$ for sufficiently large $n$. Select any $n$ edges as rows, possible since $M Delta>=n$. Each row reads 256 transformed third bits at each endpoint.

#pagebreak()
#set par(leading: 0.68em,spacing: 0.77em)
== Counting the private triples <count>
Put $rho=eta^2/8$. Take $t<=rho n$ selected edges. On each side call vertices incident to more than $eta Delta$ of them heavy. The sets $U,V$ of heavy vertices on the two sides each have size at most $t/(eta Delta)$. The number of graph edges between them, with multiplicity, is bounded by
$ Delta (|U| |V| / M + lambda sqrt(|U| |V|))
  <= (rho/eta^2 + lambda/eta)t <= t/4. $
Indeed, write each indicator as its mean plus a perpendicular vector and apply the singular-value bound to the second term. Since $t<=rho M Delta$, the first term has the indicated bound. Every selected edge outside this group has a light endpoint. Thus the sum of selected degrees over light endpoints is at least $3t/4$. Their tables supply at least $128 dot 3t/4=96t$ slots used exactly once. Slots belonging to distinct tables represent distinct triples.

#sub[Making the map invertible]
Take row multiplicities modulo two to form the raw binary matrix. Process its diagonal in order. Toggle position $(j,j)$ if necessary so the leading $j times j$ determinant is one. Changing that entry adds the preceding leading determinant, which is one, starting with the empty determinant. No earlier minor changes. The final matrix $A$ is invertible. Implement a toggle by appending one transformed input to its row list, even if an earlier occurrence cancels it.

Among the $96t$ triples just counted, at most $t$ contain the diagonal positions of the selected rows. Discard these triples. At least $95t$ remain private, and every list has length at most 513. Walk enumeration and elimination have polynomial cost with the constants fixed. This proves Lemma 6.3. #qed

#sub[What the construction buys]
Privacy is relative to the chosen rows. Other rows may read the same triples. The next argument works because its entailment test temporarily drops all those other rows. Counting occurrences before cancellation also protects the private gates that compute each XOR.

#result[A small instance of the nonlinear step][
With $a ⊕ b ⊕ c=0$, the triples $000$ and $101$ give $f=0$ and $f=1$, respectively. For either fiber all seven nonzero linear forms on the triple take both values. Lemma 6.2 extends that freedom to linear observations shared across triples.]

#sub[A smaller construction with random choices]
For the all-mask assertion with a single equation, draw 32 distinct triples independently per row, uniformly without replacement within a row. Write $M_0=floor(n/3)$. For $t<=2^(-16)n$, the probability that some $t$ rows visit at most $24t$ triples is at most
$ binom(n,t) binom(M_0,24t) (24t/M_0)^(32t) <= [e^25 96^8 (t/n)^7]^t. $
Here $M_0>=n/4$ for large $n$. The bracket is below $1/2$ throughout this range and tends to zero at each fixed $t$. Summing gives $o(1)$ by a geometric tail bound. Outside this failure event there are at least $16t$ single occurrences and $15t$ survive diagonal correction. This gives a random construction with $D=33$ and at least $15t$ private triples throughout the indicated range with high probability.

Separately, at $n=288$ we checked all 3,981,552 sets of one, two or three rows of a fixed sample. The minima were 31, 24 and 17, respectively. This checks the weaker inequality of $5t$ on those sizes only.

#pagebreak()
#set par(leading: 0.76em, spacing: 0.90em)
== 6.3. From local repairs to wide clauses <repair>
Consider the residual formula with the local gates for $B$, the private probe and its pins, and separate XOR chains imposing the rows of $A B(z)=u$. Each chain has private internal wires and a fixed terminal value. Let $P$ denote the block and probe constraints, and $D_i$ the clauses for row $i$. For a clause $K$ define
$ mu(K)=min { |T| : P and and.big_(i in T) D_i models K }. $
Here $mu$ counts rows, independently of the search probabilities of §1. The probe equations are consistent and have count $q<=94$. The whole formula is inconsistent.

#sub[The repair inequality]
Fix a minimum witnessing set $T$ with $1<=t=|T|<=rho n$. Let $w$ be the width of $K$. Mark every row of $T$ whose private wire occurs in $K$, and every triple whose input or local gate occurs in $K$. A marked row removes at most $D$ of the private triples from consideration. A marked triple removes at most one. Altogether this removes at most $D w$ triples. Primary bits outside the triples will stay fixed.

Keep fixed the $q$ requested parities and the affine values of all probe wires in $K$. On the remaining private triples these are at most $q+w$ affine observations, with all other inputs treated as constants. Apply Lemma 6.2. If $95t>D w+q+w$, there is a retained triple in an unmarked row $i$. Crucially, the retained set can be chosen before we choose an assignment.

Minimality supplies an assignment satisfying $P$ and all rows of $T$ except $i$, and falsifying $K$. Prescribe the old third outputs on every retained triple except the chosen one. Choose that one to make row $i$ correct. The lemma realizes the prescriptions while preserving all recorded parities. Recompute the local and probe gates and row $i$. Every other row of $T$ sees unchanged values at all its ports. Private wires of omitted rows can be left alone. All literals of $K$ remain false, contradicting entailment. Therefore
$ 95t <= (D+1) w+q. $

#sub[Crossing the threshold]
The empty clause needs positive measure since $P$ is satisfiable. If $mu(bot)<=rho n$, the inequality at $w=0$ would give $95<=q$, contradicting $q<=94$. Thus $mu(bot)>rho n$. Initial clauses have measure at most one. Resolution adds at most the two parent measures, by taking a union, and weakening cannot increase measure. With $k=floor(rho n/2)>=2$, the first line of measure at least $k$ has measure at most $2k$. Its width is at least $(95k-q)/514=Omega(n)$. This proof works regardless of the number of affine probe gates.

#pagebreak()
== 6.4. Proof length and composition <transferall>
The residual formula has initial width at most three and $O(n+g)$ variables for $g$ probe gates. The Ben-Sasson–Wigderson size–width theorem #rc(14) bounds minimum width by $w_0+O(sqrt(V log S))$ for initial width $w_0$ and $V$ variables. Hence any refutation has $log S=Omega(n^2/(n+g))$. For $g<=b_0 n$ this gives $S>=2^(Omega_(b_0) (n))$. An XOR implemented by a constant-size private Boolean gadget also works if a named internal probe wire is charged for its at most two affine parents in the repair inequality.

#sub[Putting the residual formula inside the identity]
Compute $B$, then $u=A B(z)$, then $A^(-1) u$, then $B$ again. The triple transformation is its own inverse. A polynomial-time procedure constructs the circuit from $1^n$ using Lemma 6.3 and Gaussian elimination. Use wires for the finitely many smaller lengths. To refute the query at output $x$, restrict each middle terminal to $A B(x)$ and the inverse-stage gates to their values on that vector. Use distinct wires for stage outputs, inserting copies if necessary. The inverse constraints disappear, leaving precisely the residual formula with row terminals fixed. The unique row solution $x$ violates the probe.

A restriction cannot increase proof length. Process a refutation in order, retaining a derived subclause for each surviving line. A fixed pivot lets one use the parent with false pivot. If a surviving pivot is missing in a retained parent, reuse that subclause. Otherwise resolve the retained parents. The empty clause survives. Thus the lower bound transfers. For direct wires the output units already give $x$. Propagating the probe yields a conflict in linear size. This proves Theorem 6.1. #qed

#result[Corollary 6.4  /  The same function can have zero short-proof density][
Prepend $H_n$ to any polynomial-size permutation circuit $C_n$. Every inconsistent query of Theorem 6.1 at output $C_n (x)$ inherits the lower bound. For each polynomial bit cap, $delta_q (n)$ in Theorem 5.2 is exactly zero for all sufficiently large $n$.]

Fix the outer gates at their evaluation on $x$ and continue with the same restriction. Knowledge of $x$ is needed only for the existence of the restriction. More generally the argument works for any function at an output in its image if every preimage violates the probe. For a consistent parity system, the direct identity still has a short proof whenever the pinned input violates it. This excludes a proof-density argument based on the function alone.

#pagebreak()
== 6.5. How far the bound extends <extension>
#sub[Linear size and constant depth for a permutation]
Stop the circuit immediately after the sparse layer. The resulting permutation $z mapsto A B(z)$ uses $O(n)$ gates and constant depth, since every list has at most 513 inputs. Its pinned gate CNF is the residual formula, before substituting the terminal units. Thus every inconsistent affine probe in Theorem 6.1 requires exponentially many lines even as a function of the full number of gates and clauses, for a linear-size probe. The inverse is computable in polynomial time.

The same permutation has a polynomial-size circuit for which all these refutations are short. Realize $A$ by reversing the elementary row operations reducing it to the identity. A swap rewires two registers. The update $v_i <- v_i ⊕ v_j$ leaves $v_j$ in place. From the pinned outputs the XOR gate clauses determine the previous register by unit resolution. Reverse propagation through all $O(n^2)$ operations recovers $B(z)$. The first two bits of each triple determine their AND, so the third XOR recovers $c$. The probe propagates forward to a contradiction.

#sub[Optimal exponential order]
For any polynomial-size forward circuit and inconsistent probe, branch on all $n$ primary bits. Under each branch, gate clauses propagate the unique consistent values to a false pin. Lift the propagation proof by adjoining negations of the branch decisions. Resolving back up the tree, keeping subclauses when a pivot is absent, gives at most $2^n poly(n)$ lines. Thus the exponent in Theorem 6.1 has the largest possible order in $n$.

#sub[Arbitrarily many fixed equations]
For any fixed $q_0$, replace 256 by a multiple $d$ of four large enough that $3d/8-1>q_0$. Require $3d l/4$ slots for $l$ ports. The bracket in the local union bound becomes
$ e^(1+3d/4) (48d)^(d/4) (l/Delta)^(d/4-1). $
Choose $eta$ so this is below $1/4$ and $48d eta<1$ for $l<=eta Delta$. Increase the walk length, adjusting $Delta$ accordingly, to make $lambda<=eta/8$. Light endpoints give at least $3d t/8$ private slots before diagonal correction. The proof applies with $D=2d+1$. The family may depend on $q_0$.

#sub[Which intermediate computations are covered?]
The proof still works if every probe wire is a function of at most $c$ affine forms of the original input, for fixed $c$. For each named wire preserve its forms. The repair bound becomes $95t<=(D+c)w+q$. Linear width follows. An unrestricted nonlinear circuit for parity can have intermediate wires outside this class. Section 7 controls such wires by keeping every input they read unchanged.

#pagebreak()
= 7. Nonlinear probes with extra input access <avg>
A circuit may compute a parity using nonlinear intermediate values. We now restrict only the set of inputs read by the probe. The same matrix and triple gates work for this model. Put $rho=2^(-59)$ as in §6.2 and $k=floor(rho n/2)$. For an input mask $r$, write $R=supp(r)$.

#result[Theorem 7.1  /  One exceptional set for every output][
Fix $b_0>0$. For the fixed $H_n$ of Theorem 6.1, all but a $2^(-Omega(n))$ fraction of masks have the following property. At *every* output $x$, refuting the wrong parity requires $2^(Omega_(b_0)(n))$ Resolution lines for *every* private fan-in-two Boolean probe with at most $b_0 n$ gates reading only $R$ and at most $k$ additional input positions. Every nonzero mask of weight at most $92k$ also has this property.]

#sub[Which rows admit repairs?]
Fix, for each row set $T$ of size $k<=t<=2k$, exactly $95t$ of its private triples. Record their third *input* positions, before the transformation $B$. The record depends only on $T$ and the circuit. Call a mask good when more than $2t$ of these positions lie outside $R$ for every such $T$. A nonzero mask of weight at most $92k$ leaves at least $3t$ free and is good.

For a uniform mask, on the record for one $T$ the chance that at most $2t$ positions lie outside $R$ is at most
$ 2^(-95t) sum_(j=0)^(2t) binom(95t,j)
  <= 2^(-95t) (95e/2)^(2t) < 2^(-79t). $
The middle inequality follows by multiplying the sum by $(2/95)^(2t)$ and using the binomial theorem. Since $k>=2^(-61)n$ for sufficiently large $n$, there are at most $(e n/t)^t < 2^(63t)$ choices of $T$. A union bound over $t$ gives failure probability at most $2^(1-16k)$. We may exclude the zero mask separately.

#sub[Why the empty clause still needs many rows]
Use the restriction to the forward row system in §6.4. Its measure of the empty clause depends only on which primary assignments can be extended consistently to all probe gates and pins. For a private circuit implementing the specified parity, these assignments are precisely the inputs satisfying the parity equation. Replacing the probe by an affine XOR chain preserves this measure for every row subsystem. Section 6.3 at width zero therefore gives $mu(bot)>rho n$ even for the nonlinear implementation.
#foot[The good masks depend only on the forward rows. The probe, its extra read positions and the pinned output may all depend on the mask. For context on XOR encodings, propagation and parity chains see #rc(25) and #rc(26).]

#pagebreak()
== 7.1. Keeping the whole probe fixed
Take a good nonzero mask. A proof contains a first clause of measure at least $k$, witnessed by a minimal set $T$ of $k<=t<=2k$ rows. After allowing the probe to read $k$ extra positions, more than $t$ recorded third inputs still lie outside its read set.

A literal naming a private row wire marks the recorded positions private to that row, at most 513 in all. A literal naming a triple gate or primary input marks at most one triple. A probe literal needs no protection because we will leave all its inputs unchanged. If the width were less than $t/513$, some recorded, unread third input would remain in an unmarked triple of an unmarked row $i$.

Remove that row. By minimality, there is an assignment satisfying the probe and the other rows of $T$ while falsifying the clause. Flip the chosen third bit if necessary. Since $f(a,b,c)=c ⊕ a b$, this changes exactly the required transformed output without changing $a,b$. Recompute the triple and row $i$. Privacy preserves the other rows. The probe and every clause literal keep their values, contradicting entailment. The width is at least $k/513$, and the size–width theorem proves Theorem 7.1. #rc(14) #qed

#result[Corollary 7.2  /  A fixed linear permutation][
For the same matrix $A$ one may drop the nonlinear transformation altogether in the almost-every-mask assertion. Both $z mapsto A z$ and the identity implemented as $A^(-1) A z$ satisfy the conclusion for all but $2^(-Omega(n))$ of the masks, uniformly over outputs and probes with the same read budget.]

#run[Proof.][The recorded positions now occur once as raw inputs. For the linear system $A z=b$ the measure of the empty clause is exactly $wt(A^(-"T")r)$. Indeed a row subset fixes the parity precisely when it spans $r$. Otherwise a null vector of the subset changes the parity. In the row basis the representation is unique and its support gives the minimum subset.]

For uniform $r$, the dual vector is uniform. Its weight is at most $2k$ with probability at most $2^(-n)(e n/(2k))^(2k)=2^(-Omega(n))$. Exclude also the masks failing the private-position test. The same repair now flips a raw bit. Fixing the inverse stage to its evaluation at the pinned output transfers the lower bound to the identity. #qed

#sub[The quantifier over masks]
For a purely linear layer a probe can reproduce a particular row by its XOR chain. Pinned to opposing values, the two identical chains admit a short proof by deriving equality of corresponding gates successively. This explains why the nonlinear transformation is needed for the all-mask conclusion in §6.
#foot[The number of primary inputs controls the exponent. The forward permutation uses a constant number of gates per row. The gates for the inverse disappear under restriction.]

#pagebreak()
= 8. Boolean answers and the permanent <positions>
A polynomial-time SAT decider would separate the canonical pair by rejecting satisfiable formulas and accepting unsatisfiable ones. We investigate what can be deduced from the separator’s forced answers on an explicit family of inputs. For sufficiently large $m$ abbreviate
$ l=log_2 m, quad u=log_2 l, quad B(m)=(l/u)^2. $

#sub[The external arithmetic input]
We use the following quantitative statement from #rc(19), Theorem 1.1 and its sparse supports corollary. Over every field of characteristic three, for all sufficiently large $k$, size at least $2^(c B(k))$ is required even if only the degree-$k$ component must equal $per_k$. Moreover there is a bipartite graph with $k$ vertices on each side and maximum degree three whose perfect matching polynomial has the same bound for a common constant $c>0$.

The circuits are nonuniform. Binary additions, subtractions and multiplications cost one gate each. Variables and field constants are free. The cited bound allows Zariski closure of the degree component. We use only the implication for exact formal coefficients, with no constraint on other degrees. The growth rates in this section, §§9.6–9.7 and §10.3 are conditional on this quantitative input.

#sub[Two Boolean predicates]
The $m^2$ entries of $X$ select edges of a complete bipartite graph. Let $P_m (X)$ be one exactly when each vertex has degree one. Also let $T_m (X,b)$ require each marked vertex to have degree one and each unmarked vertex to have degree zero or two, with one mark bit per vertex. Thus $T_m (X,bold(1))=P_m (X)$. Both take $O(m^2)$ Boolean operations.

#result[Theorem 8.1  /  Disjoint repetitions in every dense set][
Fix $K$ and $0<epsilon<1$. Let an arithmetic circuit of size at most $m^K$ over $FF_3$ compute $g$ agreeing with $P_m$ on every Boolean input of weight at most $m$. For every set $E$ of at least $m^(1+epsilon)$ positions, some monomial of $g$ on at most $m$ distinct variables has exponent at least two on $Omega_(epsilon,K)(l/u^2)$ edges of $E$ sharing no row or column. Moreover at most $m 2^(O_K (sqrt(l) u))$ positions have individual degree at most one in $g$. We call these positions affine.]

The assertion concerns the polynomial after cancellation, before imposing Boolean equations. The monomial may depend on $E$. For $T_m$ fix all marks to one, then lift a surviving monomial. The same conclusion holds with support counted only on edge variables.
#foot[When a field is specified, polynomial equality refers to formal equality. A Boolean representative is a polynomial required to agree only at the indicated Boolean points.]

#pagebreak()
== 8.1. Pinning the data inside the promise

The input to a separator is $(F,1^L)$. It must return 1 if the CNF $F$ has a Resolution refutation of bit length at most $L$, and 0 if $F$ is satisfiable. On the other unsatisfiable formulas it can choose either answer. This is the deterministic version of the canonical pair used in §5. #rc(13)

#sub[A restriction with one sign bit for each datum]
Build a fixed fan-in-two Boolean circuit for $T_m$. At each vertex, keep three flags for exactly zero, one or two incident bits seen. When processing a bit, update them from the preceding flags. A vertex with count above two has all flags zero. Test the terminal condition and take the AND across all vertices. This uses $O(m^2)$ gates.

Encode the circuit by clauses giving its gate truth tables. Pin its input and terminal bits to the supplied data with unit clauses, and pin its output to zero. If $T_m=0$, the true gate values give a satisfying assignment. If $T_m=1$, process the gates in topological order. The clause for the actual parent values gives the correct output unit in at most two resolutions with already available units. The final output unit contradicts its pin. The resulting refutation uses $O(m^2)$ lines of constant width.

Use fixed-width variable indices and a separate sign bit per literal. Choose a single cap $L=O(m^2 log(m+1))$ large enough for these proofs, including binary parent pointers and the input clauses. For fixed $m$, the CNF and unary cap have fixed length. Only the signs of the input units vary. Each data bit occupies its own sign position up to complementation. This also fixes the encoding convention under which the individual-degree conclusion is stated.

#box[Consequence for an exact separator][
After fixing the constant positions and replacing the sign bits by their data bits or complements, a separator’s Boolean answer equals $T_m$ for *every* input. A polynomial-size arithmetic separator over $FF _3$ restricts to a polynomial-size circuit for some such $g$. An ordinary Boolean circuit can be arithmetized with AND as multiplication and NOT as $1-x$. This guarantees agreement on bits while leaving its formal individual degrees unrestricted.]

#sub[What the permanent records]
Let $P_k$ be the indicator of a $k times k$ permutation matrix. For any function on bit strings there is a unique multilinear polynomial agreeing on all strings, obtained by multilinear interpolation in each coordinate. In the interpolation formula for $P_k$, each accepting matrix contributes its $k$ selected variables times the product of $1-x$ for the unselected positions. Its total-degree-$k$ component is exactly $per_k$. This is an instance of weighted Boolean counting and multilinearization. #rc(21)

#sub[The distinction in dimension two]
When every vertex is marked there are exactly two accepting matrices, the diagonal and the antidiagonal. Their multilinear indicator has quadratic component $x_(11)x_(22)+x_(12)x_(21)$. Cubing the indicator preserves every Boolean value over $FF_3$ and erases that entire component. Thus reading the homogeneous part directly is insufficient.

#pagebreak()
== 8.2. Low-support monomials determine the cost <powers>
Let $g$ be a division-free arithmetic circuit output over $FF_3$. For each surviving monomial with exponent vector $alpha$, let $S_alpha$ be its support and $R_alpha$ its set of edges with exponent at least two. Put
$ cal(D)_d (g) = union.big_(alpha : abs(S_alpha)<=d) {A : A subset.eq R_alpha}, quad H_d (g) = abs(cal(D)_d (g)). $
Only monomials on at most $d$ distinct variables enter this count.
#result[Lemma 8.2  /  Multilinearization through a cutoff][ Suppose a size-$s$ circuit agrees with $P_m$ on inputs of weight at most $m$. There is a circuit of size $O((s+m^2+1)(1+H_m (g)^(log_2 3)))$ whose degree-$m$ component is $per_m$. This holds for any fixed bipartite graph with $m$ vertices per side.]
*Proof.* For edge $i$ define $M_i p=(1-x_i)p|_(x_i=0)+x_i p|_(x_i=1)$ and $Delta_i=M_i-I$. These operators commute at distinct indices. On a monomial, $Delta_i$ vanishes for exponent zero or one. Otherwise it replaces $x_i^a$ by $x_i-x_i^a$. Every term left has the original support. Consequently
$ [product_i M_i g]_(<=d) = [sum_(A in cal(D)_d (g)) (product_(i in A) Delta_i)g]_(<=d). $
Here brackets select homogeneous degrees. A term on more than $d$ variables cannot enter either side. Expand each $Delta_i=M_i-I$ and collect equal products. The coefficient of $product_(i in T) M_i$ is $sum_(A in cal(D)_d (g), A supset.eq T) (-1)^(abs(A)-abs(T))$. It can be fixed nonuniformly. Only $T$ in the family can occur, and its product takes $2^abs(T)$ weighted evaluations of $g$.

For every downward closed family $cal(D)$ and $lambda=log_2 3$,
$ sum_(T in cal(D)) 2^abs(T) <= abs(cal(D))^lambda. $
Split at one coordinate, deleting that coordinate in the part containing it. The two families have sizes $a>=b$ by downward closure. Induction gives $a^lambda+2b^lambda <= (a+b)^lambda$, since $(a+b)^lambda-a^lambda$ is increasing in $a$ and equals $2b^lambda$ at $a=b$. The empty ground set starts the induction. Each weighted evaluation costs $O(s+m^2+1)$.

A multilinear coefficient on $S$ is the alternating sum of the values on subsets of $S$. Hence agreement up to weight $m$ fixes degrees through $m$. All lower degrees vanish. A degree-$m$ coefficient is one precisely for a perfect matching. This proves the lemma. Extracting that degree explicitly would cost an extra $O((m+1)^2)$ factor.

#sub[A lower bound on simultaneous repetitions]
The hypothesis #rc(19) gives degree-component border size at least $2^(c B(m))$ for $per_m$ in characteristic three. This covers exact computation of just degree $m$ with arbitrary other degrees. Thus $log H_m=Omega(B(m))$ for polynomial $s$. If at most $r$ variables repeat together on supports of size at most $m$, then $H_m <= (m^2+1)^r$. It follows that $r=Omega(l/u^2)$.

#sub[Two refinements]
If the repeated positions on each small support lie in one of $p$ fixed sets of at most $b$ positions each, $H_m<=p 2^b$. Consequently $log p+b=Omega(B(m))$ for polynomial-size circuits. The example $x^3 y + x y^3$ repeats both variables separately, yet its mixed correction vanishes.

#pagebreak()
== 8.3. Odd paths inside any dense set <spread>
We need to preserve the row and column sides when mapping a hard matching instance into a specified set of positions. This guarantees that an ordinary perfect matching predicate suffices, even if the paths have different lengths.

#result[Lemma 8.3  /  A bipartite subdivision][
Let $E$ be a nonempty subset of the $m^2$ cells with $e=abs(E)$ and $L=ceil(log(2m))$. For an absolute $c_0>0$ set $k=floor(c_0 e/(m L^3))$. Every simple bipartite graph with $k$ vertices per side and maximum degree at most three occurs as a subdivision inside $E$ with branch vertices on their prescribed sides. The paths are odd and of length $O(L^2)$.]
#sub[Routing inside the prescribed positions]
Suppose $k>=1$. Choose an induced subgraph $J$ of the bipartite graph $E$ maximizing $a/n^(1+1/L)$, with $a$ edges on $n>0$ vertices. Comparing to the full graph and deleting a single vertex give minimum degree $delta >= a/n >= e/(4m)$. If $S$ has $0<x<=n/2$ vertices and its closed neighborhood has $y$ vertices, maximality gives
$ a(y/n)^(1+1/L) >= a - a(1-x/n)^(1+1/L) >= a x/n. $
Indeed, all edges touching $S$ are in its closed neighborhood. Thus $y>= (1+rho)x$ for $rho=2^(1/(L+1))-1=Theta(1/L)$.

After deleting at most $rho delta/4$ vertices, every remaining vertex has a ball of radius one of size at least $delta/2$. While a ball has size at most $n/2$, its next size grows by a factor at least $1+rho/2$ by the preceding inequality. Two balls of size greater than $n/2$ intersect. Thus any two survivors have distance $O(L^2)$.

Choose $c_0$ sufficiently small. Each side has at least $delta$ vertices and hence at least $k$. Select $k$ branch vertices per side in $J$. Route the at most $3k$ edges successively, avoiding all other branch vertices and all used internal vertices. At each step only $2k+O(k L^2)<=rho delta/4$ vertices need be excluded. Every path is odd because its endpoints are on opposite sides.

No two interiors meet, and no branch vertex occurs inside a path. This proves the lemma. #qed

#sub[The two local states]
For a path with edges $e_1,dots,e_(2j+1)$, each internal vertex forces its two adjacent indicators to sum to one. Exactly two patterns remain.
#table(columns:(1fr,1fr,1fr),
  table.header(tablehead[First edge],tablehead[Selected indices],tablehead[Ends covered]),
  [Present], [$1,3,dots,2j+1$], [Both],
  [Absent], [$2,4,dots,2j$], [Neither])
Thus choosing a branch edge fixes every indicator on its path. Even lengths would have covered exactly one end, breaking the matching reduction.

#pagebreak()
== 8.4. Proof of the repetition theorem
Apply Lemma 8.3 to the sparse hard graph of §8. Let $J$ be its subdivision. The two sides of $J$ have the same size $d$ because each odd path introduces equally many internal row and column vertices. Pin the edges of an arbitrary perfect matching of the two unused vertex sets to one. Pin every other edge outside $J$ to zero. Call the resulting polynomial $p$.

#sub[Why small support survives]
Any assignment of weight at most $d$ to the free edges has full weight at most $m$. Thus $p$ agrees with the perfect matching test of $J$ throughout this range. Every nonzero monomial of $p$ on at most $d$ edges comes from at least one monomial of $g$ with identical exponents on $J$ and at most $m-d$ additional positions. Edges pinned to zero cannot occur there.

Use Lemma 8.2 and extract the degree-$d$ matching polynomial explicitly. Keep homogeneous components through degree $d$ at each gate and use truncated convolution at products. This costs a factor $O((d+1)^2)$. Keep the first edge variable on each path as its weight and set every other path weight to one. The alternating patterns give a bijection of perfect matchings, so the result is the sparse hard polynomial. The order of operations matters because setting variables to one can mix degrees.

#result[The comparison][
For sufficiently large $k$ the circuit bound gives
$ 2^(c B(k)) <= C (m^K+m^2+1)(d+1)^2 (1+H_d (p)^(log_2 3)). $
If $e>=m^(1+epsilon)$, then $log k=Theta_epsilon (l)$ and $log H_d (p)=Omega_(epsilon,K)(B(m))$.]
As in §8.2, one monomial on at most $d$ edges repeats $Omega_(epsilon,K)(l/u^2)$ edges of $J$. The subdivision has maximum degree three. Select one repeated edge and discard it and all repeated edges incident with it, deleting at most five each time. This gives the asserted matching. Lift the monomial through the pinning.

#sub[Counting the affine positions]
Now take $E$ to be *all* positions of individual degree at most one. The empty case is immediate. Then $H_d (p)<=1$. For $k$ above the external threshold the comparison gives $B(k)=O_K (l)$. Since $k<=m$, $log k=O_K (sqrt(l) u)$. Substituting the definition of $k$ gives $e<= m 2^(O_K (sqrt(l) u))$. Bounded $k$ gives $e=O(m L^3)$ directly. This finishes Theorem 8.1. #qed

#sub[Corollary 8.4. Many distinct repeated matchings]
Under the same assumptions, $cal(D)_m (g)$ contains $2^(Omega_K(B(m)))$ distinct matchings, each of size $r=floor(c_K l/u^2)$ for a sufficiently small $c_K>0$. To see this, choose $E$ uniformly among sets of $a=ceil(m^(3/2))$ cells. Theorem 8.1 with $epsilon=1/2$ puts at least one such matching inside every $E$. A fixed matching lies in $E$ with probability at most $(a/m^2)^r$. Thus there must be at least $(m^2/a)^r$ matchings. Each is witnessed by a single monomial, which can witness several matchings.

#pagebreak()
== 8.5. Small circuits for the Boolean predicate
#sub[How a small Boolean algorithm evades the restriction]
For each vertex interpolate the three indicators for seeing exactly $j$ selected edges, $j=0,1,2$. Start at $(1,0,0)$. On a fresh edge variable $x$ update all three by
$ a'_j = (1-x)a_j + x a_(j-1), quad a_(-1)=0. $
Only the algebraic identity and its values at 0 and 1 are needed. Each entry is multilinear in that vertex’s incident bits. With terminal flag $b_v$, the local output is $b_v a_1 + (1-b_v)(a_0+a_2)$. Multiply all $2m$ local outputs. Each edge occurs in the factors of its two endpoints. The resulting $O(m^2)$-size circuit agrees with $T_m$ on every Boolean input and has individual degree at most two in every edge.

#sub[Proposition 8.5. Many positions can remain affine]
Polynomial-size circuits can keep $Omega(m log m)$ edge positions affine at once. Partition row and column indices into corresponding blocks of size $r=floor(log_2 m)$, with a possible shorter remainder. Track the joint counts in $0,1,2$ at the $2r$ vertices of each block while processing its internal edges. Discard overflows. For each edge $x$, weight skipping it by $1-x$ and taking it by $x$. This gives at most $9^r$ states and preserves multilinearity in internal edges. Complete each vertex’s count using the preceding recurrence on its external edges, then sum over the internal count states and multiply the block outputs. Each block costs $O(r^2 9^r)$ gates beyond the $O(m^2)$ preprocessing across all blocks. On Boolean inputs the computation is exact. Each internal edge occurs in a single block, giving the claimed number of affine positions.

#sub[An unconditional statement about input access]
At the all-zero matrix with no terminals, the graph test accepts. Flipping any one edge makes both endpoints have degree one, so the test rejects. The promised encodings differ in one sign bit per flip. A deterministic exact separator must read all $m^2$ edge signs on the all-zero input. Each accepting tape of a one-sided separator must also read them all. Otherwise that tape would accept a satisfiable query. Thus the expected number of reads there is at least $(2/3)m^2$. The test itself admits a linear scan in its data length.

#sub[Why one-sided randomness poses no obstacle to a circuit argument]
At encoded length $ell$ take $ell+1$ independent tapes, using each tape on every input, and OR the answers. The probability of missing some promised positive input is at most
$ 2^ell 3^(-(ell+1))<1. $
No tape accepts a satisfiable input. Fixing a successful list at each length gives exact nonuniform Boolean circuits of polynomial size from a polynomial-time one-sided separator. Uniformly selecting the tapes would be another problem. This conversion suffices for the arithmetic arguments, all of which allow nonuniformity.

#sub[What a decision lower bound would require]
The predicate admits fast algorithms with repeated powers, including the explicit construction above. Deducing a small formal permanent would require a property of the full separator beyond recognition of this test. A direct promise reduction also faces a restriction. Both sides have polynomially checkable certificates. Mapping SAT to one side and UNSAT to the other would therefore place UNSAT in NP.

#pagebreak()
= 9. Using the full Resolution promise <network>

Take any $k>=1$ promised inputs $(H_i,1^(L_i))$ and rename their variables apart. Write $s_i$ for their forced answers. Both operations below have polynomial encoding size and polynomial unary proof caps in the total input length.

#sub[Disjunction of separator answers]
Make the conjunction of all child formulas. If any short-refutable child is present, use its refutation inside the conjunction. If all are satisfiable, their models combine by disjointness. The separator answer for the new query is therefore $or.big_i s_i$.

#sub[Conjunction of separator answers]
Introduce fresh selector bits $t_1,dots,t_k$ and form
$ G=(t_1 or dots or t_k) and and.big_(i, D in H_i) (not t_i or D). $
If some child is satisfiable, set just its selector to 1 and extend its model. If all have short refutations, append $not t_i$ to every clause in child $i$’s proof. Every resolution step lifts, and its last line is the unit $not t_i$. Resolve these units against the selector clause to derive the empty clause. Reindexing and copying the guarded proof lines costs polynomially many bits. Thus the new answer is $and.big_i s_i$. The side-exchange map in Proposition 5.1, also gives negation on promised inputs. Each operation can feed later queries whenever the total construction stays polynomial.

#sub[A family with a known answer on every matrix]
Let $P_m (a)$ be the predicate that the Boolean matrix $a$ has exactly one 1 in every row and every column. For each of its $2m$ rows or columns, take fresh local variables $y_1,dots,y_m$ and pin them by units to that row or column. Add the $m$ clauses
$ C_j=not y_j or or.big_(h!=j) y_h quad (1<=j<=m). $
Clause $C_j$ forbids exactly the pattern with a single 1 in position $j$. When there are zero or at least two 1s, all clauses are satisfied by the pins. When there is one 1, resolve its forbidden clause against the $m$ pins to obtain the empty clause. Polynomial unary caps cover every such proof and every guarded combination. The verifier replays all eight resulting refutations and checks satisfying assignments for the other 520 matrices at $m=2,3$.

Use the guarded construction on those $2m$ formulas. Its forced answer is exactly $P_m (a)$. The construction uses a polynomial number of bits, including the caps. A polynomial-time separator and the construction together can be expanded into a polynomial-size Boolean network $D_m$. The same reasoning applies to a polynomial-time computation with successive Boolean queries, provided its final answer is $P_m$ on every Boolean matrix. An assumed exact separator can be inlined in each call.

The predicate also has a direct polynomial-time Boolean algorithm. Consequently the existence of a small network for this test alone gives no evidence for a small arithmetic permanent. The next step must exploit how the network is organized or extract more from the full separator.

#pagebreak()
== 9.1. An exact conversion from the gates

#box[Theorem 9.1. Weighted Boolean gate assignments][
Let $D_m$ be a bounded-fan-in deterministic Boolean network computing $P_m$. Suppose its graph of interacting wire values admits the elimination order of width $w$ defined below. Its gates and wires give a division-free circuit over $FF _3$ of size $O(N 2^(w+1))$ for $per_m$. Here $N$ counts wires, gates and initial factors. There is no bound on individual degrees in any arithmetic encoding of $D_m$.]

Give each original data bit $a_(i j)$ and each gate output a single Boolean variable. Every use of a wire refers to that same variable. For each gate use a table equal to one if its local inputs and output obey the truth table and zero otherwise. Include a table forcing the final output to one. Finally, attach to each input a table of formal weights
$ W_(i j) (0)=1, quad W_(i j) (1)=X_(i j). $
Let $z$ denote the internal wire values and $T(a,z)$ the product of the gate tables and the acceptance table. Determinism gives exactly one consistent extension of every input. That extension contributes precisely when $a$ is a permutation matrix. Summing gives the formal polynomial
$ sum_(a,z) T(a,z) product_(i,j) W_(i j) (a_(i j))
  = sum_(pi in S_m) product_(i=1)^m X_(i,pi(i)) = per_m (X). $
In particular, higher powers in a gatewise arithmetic encoding never have to be simplified. Counting each shared data bit once is essential to the identity.

#sub[Cost of summing the assignments]
Join two wire variables if any initial table mentions both. Choose an order. To eliminate a bit, multiply all tables that mention it, sum over its two values, and replace those tables by the result. The new table joins all remaining neighbors into a clique. Let $w$ be the greatest number of remaining neighbors at a step, including edges added at earlier steps. Each bucket uses at most $2^(w+1)$ assignments per table consumed. Every initial or generated table is consumed once, apart from the final scalar factors that are multiplied together. This gives the asserted gate bound with sharing. An order can be supplied nonuniformly. This is the usual bucket-elimination construction applied over a polynomial ring. #rc(23)

#sub[The quantitative consequence]

With $N=m^(O(1))$, width $O(log m)$ would give a polynomial-size permanent. We next prove a near-matching lower bound on the width of every such network directly from the Boolean predicate. The proof needs no permanent lower bound.

#pagebreak()
== 9.2. Can intermediate tables be compressed?

A row-by-row computation gives a precise test. For a set of columns $U$, let $d(U)$ be the total weight of matchings of the first $abs(U)$ rows onto $U$. Then
$ d(emptyset)=1, quad d(U)=sum_(j in U) d(U without {j}) X_(abs(U),j). $
At $U={1,dots,m}$ the output is the permanent. This uses $O(m 2^m)$ arithmetic gates and preserves formal coefficients with no restriction on a separator’s individual degrees. Can queries certifying equivalence merge the many column sets in the middle?

#result[Theorem 9.2  /  Rank for arbitrary balanced cuts][
Color the entries red and blue, with red fraction $p in [1/3,2/3]$. Form the matrix of the predicate with one index for each color’s bit assignment. Over any field it has rank $R$ with
$ log R >= m h(p) - (log m)/2 - O(1), $
where $h(p)=-p log p-(1-p)log(1-p)$. The same holds for the coefficient matrix of the formal permanent. Whole-row cuts attain the bound within a constant factor in rank.]
#sub[Counting the red entries of a random permutation]

For a uniform permutation $pi$, let $X$ count the selected cells of one color occupying a fraction $p$ of the matrix. Then
$ Exp X=m p, quad Var X <= m^2 p(1-p)/(m-1). $
To see this, subtract row and column means from its indicator matrix and add back the grand mean, giving $A$ with zero row and column sums. This orthogonal projection has squared Frobenius norm at most $m^2 p(1-p)$. Expanding $Exp (sum_i A_(i,pi(i)))^2$ gives $norm(A)_F^2/m$ from equal rows and $norm(A)_F^2/(m(m-1))$ from distinct rows.
#sub[The exact two-color rank]
For a red and blue cut, record the sets of rows and columns covered by red edges of a permutation. Call the pair of sets its state. Every red partial matching in a state combines with every blue partial matching on the complements. Nonmatching partial inputs give zero rows or columns. After reordering, the nonzero part of the compatibility matrix consists of disjoint all-ones blocks, one per realizable state. Its rank over any field is exactly the number of states. This also describes the squarefree coefficient matrix of the permanent.

Since the support of the state distribution has size $R$,
$ log R >= Exp log binom(m,X) >= m h(p) - (log m)/2 - O(1). $
Indeed a state with $X=j$ covers at most $j!(m-j)!$ permutations, so its information content is at least $log binom(m,j)$. Average and bound entropy by log support size. Stirling gives $log binom(m,j)>= m h(j/m)-(log m)/2-O(1)$ uniformly. Finally $h(p)-Exp h(X/m)$ is expected binary relative entropy, at most $Var (X/m)/(p(1-p) ln 2)$ by $ln x<=x-1$. For $j$ whole red rows every $j$-set of columns is feasible and the rank is exactly $binom(m,j)$. #qed

Each product of a red function and a blue function has rank at most one. Even factors with arbitrary powers give rank at most one on the squarefree coefficient submatrix. Thus one fixed balanced cut forces exponentially many products. Section 9.5 allows the cut to vary.

#pagebreak()
== 9.3. Nearly one bit per column <width>
#result[Theorem 9.3  /  Minimum elimination width][
For every network in Theorem 9.1, every elimination order has
$ w >= m - (log m)/2 - O(1). $
A polynomial-size network attains $w<=m+O(1)$. The lower bound also holds with nondeterministic auxiliary bits whenever the feasible assignments project exactly to permutation matrices.]
An order of width $w$ gives a tree decomposition with bags of at most $w+1$ wire variables. Use each eliminated variable and its remaining neighbors as a bag, attached to the bag of its earliest remaining neighbor. Those neighbors form a clique after elimination, so the parent contains them all. Bags containing any given wire form a connected subtree. Join any separate roots to an empty root.

Write $n=m^2$. Assign unit weight for each data bit to one bag containing it. Choose a tree node whose removal leaves branches of weight at most $n slash 2$ each, by moving toward an overweight branch until none remains. Delete its bag $B$ from the interaction graph. Each remaining component belongs to a single branch and contains at most $n slash 2$ data bits.

Make each remaining component a color and give each input in the bag its own color. Every color fraction $p_i$ is at most $1/2$ for $m>=2$. Summing the variance bounds gives $Exp sum_i (X_i-m p_i)^2 <= m^2/(m-1)$. At least half the permutations therefore have all $X_i<=M=ceil(m/2+2sqrt(m))$.

Fixing the bag gives a Cartesian product of feasible local inputs, since the truth constraints separate. In each nonempty product every color covers fixed sets of rows and columns. Otherwise switching one local choice would duplicate or omit a row or column. A product containing a counted permutation covers at most $product_i X_i! <= M!(m-M)!$ permutations for large $m$. Moving units to the largest part up to the cap only increases this factorial product.

There are at most $2^(w+1)$ bag assignments, even if the products overlap. Consequently $2^(w+1)>=binom(m,M)/2$. Stirling’s estimate at a distance $O(sqrt(m))$ from the midpoint gives the lower bound.

Conversely read entries in row order, retaining one “already seen” bit per column, one for the row and a failure bit. Reject duplicate ones and empty rows. With $m$ nonempty rows and no duplicates every column is then used. Successive live sets, enlarged by the constant number of wires for each update, cover every gate. Eliminating at last use keeps the width at most $m+O(1)$. #qed

#sub[Checks on the actual output circuit]
For a finite check, we used local row and column tables followed by three cubings of the Boolean output. Expansion over $FF_3$ verified every coefficient for the indicated elimination orders.

#table(columns: (0.75fr, 1.05fr, 1.15fr, 1.25fr),
  table.header([Dimension], [Formal monomials], [Width of chosen order], [Constructed DAG gates]),
  [$2 times 2$], [2], [5], [24],
  [$3 times 3$], [6], [9], [1,265],
  [$4 times 4$], [24], [15], [7,599])

#pagebreak()
== 9.4. Large diagonals under approximation <geometry>
Reshape the whole truth table $T$ of $P_m$ into two or three groups of cells, one tensor index for each group’s complete bit assignment. We measure error relative to $norm(T)_F=sqrt(m!)$. This normalization matters because a uniformly random bit matrix almost always fails the test.
#result[Lemma 9.4  /  Sampling a diagonal][ For two colors with fractions in $[1/3,2/3]$ put $a=h(1/3)$. For three colors with sizes differing by at most one put $a=log(3/2)$. If $norm(E)_F<=epsilon sqrt(m!)$, one can select $r=2^(a m-o(m))$ indices per color such that $T$ restricts to the order-$r$ diagonal and $norm(E')_F^2<= (4+o(1))epsilon^2 r$ on this same restriction. The diagonal equals one when all indices agree and zero otherwise.]
*Proof.* Group permutations by their selected counts $x_i$ in each color. By the variance estimate of Theorem 9.2 and Markov’s inequality, with probability at least $3/4$ all counts are within $4sqrt(m)$ of their means. There are at most $(m+1)^3$ types. Those of probability below $1/(4(m+1)^3)$ together have mass at most $1/4$. Thus some remaining typical type of mass $p$ has average squared error on its permutations at most $2epsilon^2$. Draw $N=floor(2^(a m-m^(2/3)))$ independent uniform permutations of this type and list their projections in each color.

Mix the projections using indices from this list. In a hybrid entry, group colors drawn from the same sample index together. If group $j$ supplies $b_j$ edges, its specified projection has probability at most $(m-b_j)!/(p m!)$, by counting completions. For $v$ distinct indices, independence bounds the probability of a permutation, and the expected squared error, respectively by
$ U = m! product_(j=1)^v ((m-b_j)!)/(p m!), quad epsilon^2 U. $
For two distinct indices $U=p^(-2)/binom(m,b_1) <= 2^(-h(1/3)m+O(sqrt(m)))$. For three, each $b_j=m/3+O(sqrt(m))$, so Stirling gives $U<=2^(-2m log(3/2)+O(sqrt(m)))$. The $O(N^v)$ hybrid entries therefore contribute $o(N)$ expected accidental permutations and $o(N)epsilon^2$ expected squared error. The $N$ diagonal entries contribute at most $2N epsilon^2$ expected squared error.

By Markov, the accident count is $o(N)$ with probability tending to one, by taking the geometric mean of $N$ and the expected count as threshold when that count is positive. Thus some draw has $o(N)$ accidents and at most $4N epsilon^2$ total squared error. Remove one sample index from each surviving accident, in all colors. The remaining $r=N-o(N)$ indices give the claim. A duplicate projection would create an accident, so this is an actual subtable.

#foot[Here and below, a diagonal of order $r$ has side length $r$ in every mode. The argument also applies to the tensor of squarefree coefficients of the permanent. Approximation on the full table alone would give no useful estimate on a single preselected minor.]

#pagebreak()
== Larger diagonals at higher accuracy <hash>
The three-group exponent in Lemma 9.4 comes from accidental permutations. We can remove those accidents by imposing an arithmetic progression condition on row and column sets. Errors outside the support of the permutation predicate are unrestricted by that condition. We control their cost by sampling *before* imposing it.

#box[Lemma 9.4a. Accuracy and diagonal size][
Put $a=log(3/2)$, $H=h(1/3)$ and $gamma(kappa)=min(H,a+kappa)$. For fixed $kappa>0$, assume $norm(E)_F<=2^(-kappa m) sqrt(m!)$ and a balanced three-group partition as in Lemma 9.4. There is a diagonal restriction of order $r=2^(gamma(kappa)m-o(m))$ with $norm(E')_F^2=o(r)$. For $E=0$ the exponent $H$ is optimal in the worst partition.]

#run[States.][Fix a typical type $(x_1,x_2,x_3)$ of probability $p>=1/(4(m+1)^3)$ as in Lemma 9.4. A state $s$ of color $i$ is the binary incidence vector of the row and column sets of a matching of size $x_i$ using that color. Let $d_i (s)$ count such matchings. An edge consists of three states whose sum is the all-ones vector $bold(1)$ of length $2m$. Any pair determines the third. Every choice of one matching per state of an edge gives a permutation, hence]
$ sum_((s_1,s_2,s_3) " edge") product_i d_i (s_i) = p m!. $
#sub[Sampling with the matching multiplicities]
Put $L=2^(gamma(kappa)m-m^(2/3))$, $c_i=(m-x_i)!/(m!)$ and $U=m! c_1 c_2 c_3$. Independently retain each state of color $i$ with probability $L c_i d_i (s)$, and if retained give it one uniformly random matching as representative. These are valid probabilities for large $m$ because
$ c_i d_i (s) <= 1/binom(m,x_i) = 2^(-H m+O(sqrt(m))). $
The expected edge count is $M=p L^3 U$. Given that a vertex of color $i$ survives, the expected number of incident edges is at most $L^2 U$. In fact the other two matching counts summed as products over its completions are at most $(m-x_i)!$. Even conditioning on an entire edge surviving, this bounds the expected number of *other* edges through that vertex, since they use two new vertices.

Stirling gives $U=2^(-2a m+O(sqrt(m)))$. Thus $L^2 U$ grows exponentially for fixed $kappa>0$. The expected number of ordered pairs of distinct incident edges is at most $3M L^2 U$.
#foot[Each particular matching in color $i$ is selected with probability $L c_i$, regardless of how many other matchings have the same state. This cancellation is what permits a bound for errors on the entire truth table.]

#pagebreak()
== Isolating edges without enlarging the error
Let $P$ be the least odd integer at least $12 L^2 U$. In $ZZ slash P ZZ$ take a set $S$ of size $P 2^(-O(sqrt(log P)))$ such that $x+y=2z$ in $S$ implies $x=y=z$. We use the progression method of Behrend and Coppersmith–Winograd #rc(47).

For completeness take $d=ceil(sqrt(log P))$ and $b=floor((P slash 3)^(1 slash d) slash 2)$. Encode the $d$-vectors of digits $0,...,b-1$ in base $2b$. They represent integers below $P slash 3$, so the equation has neither wraparound nor carries. Restrict to one squared Euclidean norm with at least $b^d/(1+d b^2)$ vectors. A nonconstant midpoint would have smaller norm. This gives the claimed size.

#sub[Three dependent hashes]
Choose independent uniform offsets $u,v$ and a uniform vector $w$ of length $2m$ over the residue ring, independently of the sampling. Use
$ H_1 (s)=u+w dot s, quad H_2 (s)=v+w dot s, quad
 H_3 (s)=(u+v+w dot (bold(1)-s))/2. $
Keep states with hashes in $S$. For an edge the three hashes must then agree. It survives with probability $pi=abs(S) slash P^2$, since the first two hashes are independent uniform even given $w$. Conditional on this event, $w$ is still uniform. A second edge sharing one state requires a changed state in another color to keep its old hash. That linear equation has probability $1/P$ since a nonzero difference has a coordinate $plus.minus 1$ and two is invertible.

Discard all edges meeting any other surviving edge. If $J$ is the isolated edge count, then
$ Expect J >= pi M (1-(3L^2 U)/P) >= (3 pi M)/4 = L 2^(-O(sqrt(m)+log m)). $
The selected representatives form a diagonal. A permutation on a mixed triple would give a surviving edge incident to one of the isolated edges.

#sub[Charging all numerical errors]
Even *before* hashing, the expected squared error on the sampled representatives is at most $L^3 U 2^(-2 kappa m)$. This follows by multiplying the three inclusion probabilities $L c_i$ for each entry. The bound is at most $L 2^(-2m^(2/3)+O(sqrt(m)))$. Write $V$ for the final squared error. Thus some outcome has $J-2^(sqrt(m)) V >= (Expect J)/2$. It has $V=o(J)$ and the required order, trimming if needed by averaging over subsets of indices. #qed
#foot[When $m$ is divisible by three, split the rows into three equal blocks. Two diagonal entries with the same column set in the first block would allow a mixed permutation by exchanging that block. Thus $r<=binom(m,m/3)$. Since $H-a=1/3$, the bound reaches this exponent at $kappa=1/3$.]

#pagebreak()

== 9.5. Two simultaneous errors
Suppose the full table admits a decomposition $T=Z+G+E$. The approximation $Z$ has bounded denominators. The entries of $G$ are divisible by a large integer but may have unbounded absolute value. The residual $E$ has small Frobenius norm.

#result[Proposition 9.5  /  Two groups][
In the two-color case of Lemma 9.4 let $D>=2$ be an integer, $Z in D^(-b) ZZ$ and $G in D^q ZZ$ entrywise, with integer $b>=0$, $q>=1$. If $norm(E)_F<=sqrt(m!)/8$, then the real rank of $Z$ is at least
$ q/(5(q+b)) dot 2^(h(1/3)m-o(m)). $
This includes the choice $D=3$.]

#run[Proof.][Apply Lemma 9.4 to restrict to $I_r=Z'+G'+E'$ with $norm(E')_F<=sqrt(r)/2$. We give the determinant argument of #rc(20), Theorem 2.1, for an arbitrary integer base. Put $s=rk(I_r-E')$, $R=rk Z'$. The kernel accounts for at least $r-s$ in the squared error because $E'$ acts as identity there. Hence $s>=3r/4$. Assume $R<=s$, as otherwise the conclusion follows.]

Choose a nonzero minor of order $s$ in $Z'+G'$. Expanding by rows, at most $R$ rows can come from $Z'$ in any nonzero term. The minor is an integer multiple of $D^(q(s-R)-b R)$. On the other hand the submatrix has Frobenius norm at most $sqrt(s)+sqrt(r)/2$. The geometric mean of its singular values is at most their root mean square. Comparing these estimates yields
$ D^(q(s-R)-b R) <= (1+1/sqrt(3))^s. $
Since $log_D (1+1/sqrt(3))<2/3$, this gives $R >= r q/(5(q+b))$. Restriction cannot increase rank. #qed

#sub[Allowing different separated groups]
Fix three groups $A,B,C$ as in Lemma 9.4. Write $Z$ as the sum of $R$ terms of the form
$ f(A)g(B,C), quad f(B)g(A,C), quad "or" quad f(C)g(A,B). $
The functions may differ in each term. Over a field the minimum such $R$ is the slice rank. No fixed matrix flattening of all three kinds of terms need have small rank.

#sub[Exact computation over any field]
For $T$ itself, $R>=r$ follows by restriction to the diagonal of Lemma 9.4. If there are $a<r$ terms separating $A$, annihilate their first factors by a vector with at least $r-a$ nonzero coordinates. This exists since the annihilator has dimension at least $r-a$ and projects onto that many free coordinates. Contracting leaves a diagonal matrix of rank at least $r-a$. Each remaining term contributes at most one, proving the assertion. This argument works over $FF_3$.

#pagebreak()
#[
#set par(leading: 0.76em, spacing: 0.90em)
#show math.equation.where(block: true): set block(above: 7pt, below: 7pt)
== Slice rank under two simultaneous errors <slices>
Let $T$ be the permutation table for three groups whose sizes differ by at most one. A slice can separate any of these groups. Write
$ T=Z+G+E, quad Z in D^(-b) ZZ, quad G in D^q ZZ $
entrywise, with integers $D>=2$, $q>=1$ and $b>=0$, possibly depending on $m$. Write $R$ for the complex slice rank of $Z$, $P=q log D$ for the number of bits of divisibility and $epsilon=norm(E)_F slash sqrt(m!)$. Put $a=log(3/2)$ and $H=h(1/3)$. Any lower bound on $R$ holds also for real decompositions.

#box[Theorem 9.6. Uniform comparison for integer bases][
Fix $theta,kappa>=0$ and $0<=c<1$. Suppose $b/q<=theta+o(1)$ and $epsilon<=min(c,2^(-kappa m))$. Then
$ log R >= (g-o(1))m, quad
 g=min(H,(a+kappa)/(1+3theta/2),(H+2kappa)/(1+3theta)). $
If $P>=4m$, the stronger conclusion $log R>=(H-o(1))m$ holds for every such $c$, even with $kappa=0$. The exponent $H$ is best possible over balanced partitions.]

#sub[Three useful cases]
#table(columns:(1.78fr,1.18fr),
 table.header(th[Conditions in addition to $epsilon<=c<1$],th[Guaranteed exponent]),
 [$b/q=o(1)$], [$a=0.584962...$],
 [$b/q<=1/256$], [$(512a)/515=0.581554...$],
 [$b/q=o(1)$ and $epsilon<=2^(-m/3)$], [$H=0.918295...$])
There is no bound on the real sizes of the entries of $G$. At $epsilon=1$ the assertion would fail with $E=T$ and $Z=G=0$.

#sub[Proof strategy]
When $P$ is large, we apply integer alternating sums to many copies of $T-E$. A term with too few divisible factors vanishes because its separated vectors are linearly dependent within some column. A nonzero sum cannot carry more divisibility than its real size allows. When $P$ is small, the denominator limits how many entries of $E$ can be nonzero. We find a large diagonal avoiding off-diagonal errors and choose one prime at which many diagonal entries remain visible.

The argument uses the volume and repetition ideas of #rc(50) #rc(51) and the separation of local costs in #rc(20) #rc(52). We prove the comparison needed here directly. Theorem 9.6 uses no hypothesis about zeta zeros or arithmetic circuit complexity.
#foot[The exponent is measured per row of the input matrix, with logarithms to base two. The proof of the large-$P$ assertion uses a block of the permutation table before diagonal extraction. This order of operations matters.]

#pagebreak()
== One rational number for all primes <volume>
Let $A$ be a nonzero rational three-tensor of dimensions $d_1,d_2,d_3$. At a finite set of primes $S$ suppose there are rational tensors
$ A=Z_p+G_p, quad v_p (Z_p)>=-b_p, quad v_p (G_p)>=q_p, $
where valuation bounds apply to every entry, $v_p (p)=1$, $v_p (0)=infinity$, $b_p>=0$ and $q_p>=1$ are integers. Let a positive integer $M$ clear the denominators of $A$ outside $S$, using only primes outside $S$. For each $p$ fix a complex slice decomposition of $Z_p$ with $R_(p,i)$ slices separating leg $i$. Define
$ C(A)=log(M norm(A)_F)+1/2 sum_(i=1)^3 log d_i. $

For a nonzero complex tensor $B$ obtained from $A$ by a separate linear map on each leg, let $B_i$ be its $i$-th flattening. Let $mu_i$ be the decreasing eigenvalue list of $B_i B_i^* slash norm(B)_F^2$, padded with zeros. Write $s_i (k)$ for the sum of its first $k$ entries, with $s_i (0)=0$.

#box[Lemma 9.6a. A simultaneous valuation inequality][
For every such $B$,
$ sum_(p in S) ( q_p-(q_p+b_p) sum_(i=1)^3 s_i (R_(p,i)) ) log p <= C(A). $
The approximants and their slice spaces may depend on $p$. The real size and denominators in $C(A)$ are those of the common tensor $A$.]

#sub[Selecting three diagrams]
Schur–Weyl projections are standard in tensor asymptotics #rc(55). Fix the tensor, its dimensions and the data at all primes. Take $N$ copies of $B$ and group corresponding legs. On each grouped leg the symmetric group on $N$ letters permutes the copies. Its orthogonal projections onto the sums of all irreducible subspaces of a given shape are indexed by partitions $lambda$ of $N$. For a partition we order the row lengths decreasingly and append zeros.

For the unit vector $(B slash norm(B)_F)^(⊗ N)$ the distribution of the shape on leg $i$, given by squared projected norms, is exactly the Schur–Weyl measurement on $(B_i B_i^* slash norm(B)_F^2)^(⊗ N)$. This follows by tracing out the other legs. By spectrum estimation #rc(53) the row lengths divided by $N$ converge in probability to $mu_i$.
#foot[The maps making $B$ can involve irrational coefficients. They will select a nonvanishing test. We apply that test to the original rational array, so no height bound on the maps is needed.]

#pagebreak()
== An integer alternating test
The projections on the three grouped legs commute. By a union bound, for arbitrarily large $N$ we may choose shapes $lambda_i$ whose joint projection is nonzero on $B^(⊗ N)$ and whose normalized row lengths approach $mu_i$. Equivalently take a sequence with tolerances tending to zero, increasing $N$ after each tolerance is fixed.

#sub[From a projection to a sum with integer signs]
For integral highest-weight tests see #rc(59). For a tableau of shape $lambda_i$ let $C_i$ be the signed sum over permutations within its columns and $U_i$ the unsigned sum over permutations within rows. The Young symmetrizer $U_i C_i$ generates the simple two-sided block of that shape in the complex group algebra #rc(54). Indeed its left ideal is the corresponding irreducible module, and a nonzero element of a full matrix block generates the block as a two-sided ideal.

The central projector is thus a linear combination of terms $u U_i C_i v$ for permutations $u,v$. Expand the three projectors. Some triple of terms has nonzero output. Dropping their left factors leaves a nonzero output of the three column alternators after independently permuting the copies in each leg. These operators commute with applying the same local map in every copy. Their output on $A^(⊗ N)$ must therefore also be nonzero. Choose one nonzero coordinate $w_N$ there. It is rational, with all signs and permutations fixed simultaneously for every prime.

#sub[Real size]
A column of height $h$ alternates its $h$ indices. A nonzero coefficient row of the operator has distinct output indices within every column. It therefore has exactly $product h!$ nonzero coefficients, all equal to $plus.minus 1$, taking the product over columns on all three legs. A repeated index would give the zero row by cancellation. Each height on leg $i$ is at most $d_i$. Cauchy–Schwarz yields
$ |w_N| <= norm(A)_F^N (product h!)^(1/2)
 <= norm(A)_F^N product_(i=1)^3 d_i^(N/2). $
Consequently $log |M^N w_N|<=N C(A)$.

#sub[Why repetition helps]
Alternating all three legs on the same group of copies kills a symmetric tensor power as soon as two copies can be exchanged. Independent column partitions avoid this cancellation. For instance, each column in the diagrams below alternates a pair of copies. Section D.5 evaluates the resulting test on the order-two diagonal.

#let pairs(a,b,c,d) = grid(columns:(21pt,21pt),rows:(17pt,17pt),gutter:1.3pt,..(a,b,c,d).map(v=>rect(width:21pt, height:17pt, stroke:none, fill:tint, inset:1pt,align(center+horizon,text(size:10pt,fill:accent,weight:"bold",str(v))))))
#block(above:8pt)[#align(center)[#grid(columns:(auto,auto,auto),gutter:30pt,..((1,2,3,4),(1,2,3,4),(1,3,2,4)).enumerate().map(item=>stack(dir:ttb,spacing:4pt,th[Leg #(item.first()+1)], pairs(..item.last()))))]]
#foot[Only the selected column permutations enter the arithmetic estimate. Inserting the central projectors themselves would introduce denominators. This is why projection and evaluation are separate steps.]

#pagebreak()
== Counting the divisible factors
Fix $p in S$. Expand $A^(⊗ N)$ by choosing $Z_p$ or $G_p$ at each copy. For the purpose of detecting zero terms only, expand each chosen $Z_p$ into its complex slices.

The column argument for slice rank in #rc(58) supplies the vanishing mechanism. On leg $i$ the separated vectors belong to one space of dimension at most $R_(p,i)$. A column of height $h$ can accept at most $min(h,R_(p,i))$ such vectors. Otherwise the alternating sum is zero by linear dependence. One can expand all other factors into simple tensors to see this with all remaining indices fixed. The independent permutations change the positions of vectors, but each separated vector is counted once on its own leg.

Thus any surviving choice can use at most
$ L_p = sum_(i=1)^3 sum_(j=1)^(R_(p,i)) lambda_(i,j) $
copies of $Z_p$. This counts the boxes in the first $R_(p,i)$ rows of each diagram by columns. If a choice uses more copies, its entire rational contribution is zero. Return to the unexpanded rational tensors for all other choices. Every coordinate of such a contribution has valuation at least $q_p N-(q_p+b_p)L_p$. Taking signed sums preserves this lower bound, hence
$ v_p (w_N) >= q_p N-(q_p+b_p)L_p. $
No valuation is assigned to an individual complex slice.

#sub[Combining the local estimates]
At primes outside $S$, $M^N w_N$ is integral. The product formula for a nonzero rational number gives
$ N C(A) >= log |M^N w_N|
  >= sum_(p in S) (q_p N-(q_p+b_p)L_p) log p. $
Divide by $N$. Along the selected sequence $L_p slash N$ tends to $sum_i s_i (R_(p,i))$ for every $p$. This proves Lemma 9.6a. #qed

#sub[Specialization to one integer base]
If $A=Z+G$ with $Z in D^(-b) ZZ$ and $G in D^q ZZ$, take all primes dividing $D$, $M=1$, $q_p=q v_p (D)$, $b_p=b v_p (D)$ and use the same decomposition at each prime. With $R_i$ the three slice counts,
$ sum_i s_i (R_i) >= (1-C(A) slash P)/(1+b/q). $
The argument also permits different approximants at different primes, since the choice of diagrams and of the nonzero coordinate used only $A$ and $B$.
#foot[The limit in the proof is taken separately at each fixed input size. In particular, no spectrum estimation rate uniform in a growing number of tensor coordinates or primes is required.]

#pagebreak()

== Cumulative dimensions and singular values <levels>
The column counts admit two refinements. Allow any fixed number $k>=2$ of legs. At a prime write $A=Z_1+...+Z_l+G$ with rational entries, $v_p(Z_j)>=a_j$ and $v_p(G)>=q$, for integer levels $a_1<=...<=a_l<=a_(l+1)=q$. All data of this expansion may vary by prime. For chosen complex slice decompositions let $r_(p,i,j)$ be the dimension of the span of separated vectors on leg $i$ through level $j$. Put $tau_(p,j)=min(1,sum_i s_i(r_(p,i,j)))$. Write $sigma_(i,u)$ for the singular values of the original flattening $A_i$ in decreasing order. Positive $mu_(i,u)$ occur only up to its rank by locality of the maps.

#box[Lemma 9.6a$'$. A refined valuation inequality][
With $M,B,mu$ as in Lemma 9.6a, define
$ C_star=log M+1/2 sum_(i,u) mu_(i,u) log u+min_i sum_(u:mu_(i,u)>0) mu_(i,u) log sigma_(i,u). $
Then
$ sum_(p in S) (q_p-sum_(j=1)^(l_p) (a_(p,j+1)-a_(p,j)) tau_(p,j)) log p<= C_star. $]

Choose the same nonzero coordinate on $N$ copies using all $k$ legs. The number $n_j$ of positions through level $j$ in a surviving rational choice is at most $min(N,sum_i sum_(u<=r_(p,i,j)) lambda_(i,u))$ by applying the column argument to every prefix. The valuation is at least $q N-sum_j (a_(j+1)-a_j)n_j$ by telescoping.

For the real estimate, view the coordinate as contraction against a product of coefficient vectors, one per leg. On leg $i$ the vector is, up to permutation of copies, a product of alternating vectors on columns. Apply $(A_i^*)^(⊗ N)$ to it. Permuting copies merely permutes the resulting grouped outputs. On a column of height $h$ the norm of the restriction to alternating vectors is $product_(u<=h) sigma_(i,u)$ by the singular value decomposition on exterior powers. Pairing with the other legs by Cauchy-Schwarz gives
$ |w_N|<=(product_(i,c) h_(i,c)!)^(1/2) min_i product_(u:lambda_(i,u)>0) sigma_(i,u)^(lambda_(i,u)), $
where $h_(i,c)$ are column heights. Nonvanishing excludes columns taller than the flattening rank. The log of the factorial product equals $sum_(i,u) lambda_(i,u) log u$. Apply the same product formula and take the limit. #qed
#foot[The separated subspace dimensions may grow at different levels on different legs. Taking just one level and bounding each singular value by the Frobenius norm recovers Lemma 9.6a.]

#pagebreak()
== Keeping the spectrum spread under error
For a three-tensor $U$ let $U_i$ denote its $i$-th matrix flattening, and let $norm(dot)_("op")$ be the largest singular value. We need only an upper bound on each of these three values relative to the total norm.

#box[Lemma 9.6b. Stability by projection][
Suppose $K>0$, $U!=0$, $norm(U_i)_("op")^2<=norm(U)_F^2/K$ for all $i$ and $norm(A-U)_F<=c norm(U)_F$ with $0<=c<1$. For $A=Z+G$ in the single-base setting of Lemma 9.6a,
set $C_c=96/(1-c)^3$ and $C'(A)=C(A)+1/2 log(C_c/K)$. Then
$ R>= (K/C_c) (1-min(C(A),C'(A)) slash P)/(1+b/q). $]

#run[Proof.][Put $s=floor((1-c)K/6)$. In leg $i$ let $Pi_i$ project off the $s$ leading left singular vectors of $A_i$. Set $Pi=Pi_1 ⊗ Pi_2 ⊗ Pi_3$ and $B=Pi A$. The loss in squared norm on $U$ is at most the sum of the three one-leg losses, since the projections on different legs commute. Thus]
$ norm(Pi U)_F^2 >= (1-3s/K) norm(U)_F^2, quad
 norm(B)_F >= (1-c)/2 norm(U)_F. $
Indeed $norm(B)_F>=norm(Pi U)_F-c norm(U)_F$, and $sqrt(1-x)>=1-x$ on $[0,1]$. Projecting away the leading directions makes
$ norm(B_i)_("op")^2 <= norm(A)_F^2/(s+1) <= (4 norm(U)_F^2)/(s+1), $
since the other projections are contractions. Each normalized marginal eigenvalue of $B$ is therefore at most $96 slash ((1-c)^3 K)$. Furthermore, Jensen's inequality gives
$ sum_(u:mu_(i,u)>0) mu_(i,u) log sigma_(i,u)
<= 1/2 log (sum_u mu_(i,u) sigma_(i,u)^2)
<= log norm(A)_F+1/2 log(C_c/K). $
Thus $C_star<=min(C(A),C'(A))$. Use $s_i(R_i)<=C_c R_i/K$ in the two comparisons. #qed

#sub[An immediate consequence for a diagonal]
If $U$ is the order-$r$ diagonal with three legs, take $K=r$. The ambient dimensions are $r,r,r$ and $norm(A)_F<=2sqrt(r)$, so $C'(A)<=3/2 log r+O_c(1)$ when $M=1$. For fixed $c<1$ and $delta>0$, if $P>=(3/2+delta)log r$ and $b/q$ is bounded, then $R$ is at least a positive constant times $r$ for large $r$.

The original array supplies the singular values in the real estimate. Only the choice of diagrams uses the projected array.
#foot[For several primes the same proof gives $sum_p (q_p+b_p)R_p log p >= ((1-c)^3 K)/96 dot (sum_p q_p log p-C(A))$, with $R_p=sum_i R_(p,i)$.]

#pagebreak()
== The full exponent from a block of states <states>
We prove the assertion of Theorem 9.6 for $P>=4m$. A state can represent many matchings, and different states need not represent the same number. We choose one actual matching per state after grouping states of comparable size. This retains the entrywise congruences.

#sub[Selecting a block]
Choose constants $c<c_1<c_2<1$ and $delta>0$ so small that $(1+delta)^3 c_1^2<c_2^2$. For color $i$ use the row and column states of Lemma 9.4a, now allowing every matching size $x_i$. Group the states by $x_i$ and by a bin
$ w_i <= d_i (s)<(1+delta) w_i, quad w_i=(1+delta)^j, $
for the number of matchings realizing the state. There are polynomially many triples of bins and counts, since $d_i (s)<=m!$. A block contains *all* triples of matchings in the three selected classes.

Under a uniform permutation the counts are within $m^(2/3)$ of $m/3$ with probability $1-o(1)$ by the variance bound of §9.2. Discard atypical blocks and those of probability below $1/(m J)$, where $J$ counts all blocks. The discarded mass is $o(1)$. The blocks are disjoint even on nonpermutations, so some remaining block has probability $p>=1/(m J)$ and total squared error on the entire block at most $c_1^2 p m!$. Otherwise the total exceeds $c^2 m!$ for large $m$.

#sub[Choosing the representatives]
In each selected state independently choose a uniform matching. The resulting restriction of $T$ is the zero-one tensor $U$ on states whose ones are triples summing to $bold(1)$. If there are $F$ such triples, then
$ F product_i w_i <= p m! <= F (1+delta)^3 product_i w_i. $
Every entry of the block has inclusion probability at most $1 slash (product_i w_i)$. The expected squared error is therefore below $c_2^2 F$. Fix representatives attaining this bound and let $A$ be the corresponding restriction of $T-E$.

#sub[Why this restriction is useful]
Two states determine the only possible third state of a permutation. The rows of each flattening of $U$ thus have disjoint supports, and the square of its operator norm is its largest vertex degree. High degree in one state would mean that a single matching can be completed to too many permutations.
#foot[The block probability counts permutations. Its numerical error includes every mixed triple in the block, even if that triple violates the permutation constraints.]

#pagebreak()
== Estimating the degree and the real cost
For a state of color $i$, fix one matching representing it. Each incident edge supplies at least $w_j w_k$ completions, where $j,k$ are the other colors. The completions differ and there are at most $(m-x_i)!$ in all. Since $w_i<=x_i!$,
$ norm(U_i)_("op")^2/F
 <= ((m-x_i)!)/(w_j w_k F)
 <= ((1+delta)^3)/(p binom(m,x_i)) = 2^(-H m+o(m)) $
where the last expression bounds the ratio from above by Stirling. We may take $K=2^(H m-o(m))$.

Each group has at most $binom(m,x_i)^2=2^(2H m+o(m))$ states. An edge specifies a partition of the rows and a partition of the columns into three colors, so $F<=3^(2m)$. Consequently
$ C'(A) <= (log 3+5H/2)m+o(m)=(3.8807...+o(1))m. $
For $P>=4m$ the factor $1-C'(A) slash P$ stays bounded away from zero. Lemma 9.6b gives $R>=2^(H m-o(m))$, since restrictions preserve the constraints and cannot increase slice rank. Any fixed coefficient above $log 3+5H/2$ suffices. #qed


#sub[Sharpness over balanced partitions]
When $m$ is divisible by three, split the rows into three equal blocks. Take $Z=T$, $G=E=0$. For each set of $m/3$ columns use the product of the indicator that the first block matches exactly those columns and the indicator that the other two blocks jointly match the complement. This is one slice. Summing gives $T$ with $binom(m,m/3)$ slices, matching the exponent $H$.

#sub[Why a large modulus can help with a dense error]
The number of entries of the truth table is $2^(m^2)$. Its direct use in the comparison would charge a quadratic term in the logarithm of the dimensions. Grouping by matching multiplicity first leaves only $O(m)$ bits of cost. A congruence carrying a linear number of bits can now control a constant relative numerical error.

In particular at $D=2$, $q=4m$, $b=m$, and $epsilon<=0.9$, a representation still requires $2^((H-o(1))m)$ slices. The conclusion holds for the stated decomposition of the full table. An approximation specified only on permutation inputs would leave the other entries uncontrolled.
#foot[The constants in the proof can depend on the fixed gap between the relative error and one. The example illustrates a regime in which counting the nonzero error entries alone gives little information.]

#pagebreak()
== Sampling with a fixed relative error
For all modulus sizes we first record a refinement of the sampling argument. Fix a constant $0<=c<1$ and suppose $epsilon<=c$. Choose $c<c_0<1$. A fraction at least $1-c^2 slash c_0^2$ of the permutations have $|E|<=c_0$. Call these permutations good. Their numerical entries in $T-E$ lie in $[1-c_0,1+c_0]$.

#box[Lemma 9.6c. Mixed entries of a sampled table][
Fix any family of good permutations of density bounded below by a positive constant. There is a typical type within this family of mass $p>=1 slash poly(m)$ among all permutations. Draw $N$ independent permutations from that family and type. For $v=2,3$, the expected number of off-diagonal permutation entries using $v$ distinct sample indices is $O(N^v U_v)$, where
$ U_2=2^(-H m+O(sqrt(m)+log m)), quad
 U_3=2^(-2a m+O(sqrt(m)+log m)). $
The expected sum of squared errors on *all* positions using $v$ distinct samples, including nonpermutations, is $O(epsilon^2 N^v U_v)$.]

#run[Proof.][Choose the constant in the $O(sqrt(m))$ typicality window large enough that the mass outside is less than half the given density, by §9.2. There are at most $(m+1)^3$ types. For each group of colors using the same sample, a prescribed projection with $j$ selected cells has probability at most $(m-j)! slash (p m!)$. This counts completions before the family restriction. Multiply the bounds for independent samples and sum over the $m!$ permutation entries, or weight all entries by their squared errors. The estimates now follow as in Lemma 9.4. #qed]

#sub[Consequence for the real norm]
For every fixed $0<s<a$ take $N=floor(2^(s m))$. The expected accident count and total mixed squared error are both $o(N)$. Choose an outcome where their sum is $o(N)$ and remove one index per accident in all groups. This leaves an actual diagonal of order $r=N-o(N)$ with squared error at most $c_0^2 r+o(r)$. Identical projections in one group would create a mixed permutation, so no duplicate index survives.

For $kappa>0$ and $s<min(H,a+kappa)$ Lemma 9.4a gives a diagonal of order at least $N$ whose squared error divided by its order tends to zero. Restrict to $N$ common indices uniformly. Each position survives with probability at most the retained fraction, so some choice has squared error $o(N)$.
#foot[Conditioning on a family of positive density keeps the diagonal values under control even when the global relative error is close to one. It also permits selection of one useful prime before sampling.]

#pagebreak()
== The smaller moduli <specialize>
We finish Theorem 9.6. Fix $0<s<g$, then choose $s<t<g$. For lengths with $P>=3t m/2$ use the diagonal of order $r=2^(s m+o(m))$ just obtained. Its error is bounded by a constant below one times $sqrt(r)$. Lemma 9.6b gives $R=Omega(r)$ because $C'(A)<=3/2 log r+O(1)$ on this restriction. It remains to consider $P<3t m/2$.

#sub[When the scaled error is exponentially small]
Put $k=kappa-3theta t/2$. The integer array $D^b E$ has norm at most $2^((-k+o(1))m) sqrt(m!)$. If $k>0$, choose $0<k'<k$ with $a+k'>t$, possible since $(1+3theta/2)t<a+kappa$. Apply Lemma 9.4a to $D^b E$ with rate $k'$. Each nonzero entry costs at least one in squared norm. Delete one index per nonzero in all three groups. An order $2^(min(H,a+k')m-o(m))$ diagonal remains, with zero numerical error. On it $Z$ is integral and reduces to the diagonal modulo any prime dividing $D$.

#sub[When diagonal entries themselves may have errors]
Suppose $k<=0$. For a good permutation as defined before Lemma 9.6c, let $u$ be its entry of $T-E$. Then $D^b u$ is a positive integer at most $D^b (1+c_0)$. Choose $p$ among primes dividing $D$ with probability $v_p (D) log p slash log D$. The probability that $v_p (u)>=q v_p (D)$ is at most
$ (b log D+log(1+c_0))/((b+q) log D). $
Indeed each such prime divides $D^b u$ to order at least $(b+q)v_p (D)$. Since $P>=1$, $log(1+c_0)<1$ and $b/q$ is bounded, a fixed positive fraction of good permutations survives the strict reverse inequality at some common prime $p$.

Apply Lemma 9.6c to this family with $N=floor(2^(s m))$. The number of mixed entries with nonzero numerical error is bounded by their squared error sum multiplied by $D^(2b)$. Adding the accidental permutations, the expected number of positions to delete is at most
$ O((1+2^((-2k+o(1))m))(N^2 U_2+N^3 U_3)) = o(N). $
Indeed $s<t<H+2k$ and $s<t<a+k$ by the definition of $g$. Delete one index per offending position. In the remaining subtable all off-diagonal entries of $Z$ have valuation at least $q v_p (D)$. Its diagonal entries have strictly smaller valuation, since $Z=T-E-G$.
#foot[For a composite base the prime can depend on the input length. The selection is simultaneous for the retained permutations. The restriction and the choice of prime are existence arguments.]

#pagebreak()
== Reduction of the slice spaces
Scale the first leg at each surviving index by the reciprocal of the corresponding diagonal entry of $Z$. These rational scalings preserve slice rank. All entries now belong to the local ring $ZZ_((p))$ and the reduction is a diagonal of ones. In the zero-error case the same reduction already holds without scaling.

#sub[Why complex factors cause no problem]
Choose a valuation ring $V$ of $CC$ dominating $ZZ_((p))$ by #rc(48), Lemma 10.50.2. The residue field has characteristic $p$. In each group take the span of the separated factors of the restricted and scaled slices. Denote the three dimensions by $s_i$ with sum at most $R$.

For each nonzero span take a matrix of basis columns and a nonzero maximal minor of least valuation. Change basis so its selected rows form the identity. Every entry then belongs to $V$ by the ratios of minors. Subtracting this normalized matrix times the selected coordinates gives a projection killing the span. For the zero span take the identity. Each projection has entries in $V$ and after reduction its kernel still has dimension $s_i$ by the identity rows.

The tensor product of these projections kills the scaled $Z$ over $CC$. After reduction it kills the diagonal. Splitting each space into kernel and complement shows that the diagonal is a sum of at most $sum_i s_i$ slices, by grouping terms according to the first kernel factor. The diagonal argument of §9.5 gives $R$ at least its order. Hence $log R>=s m-o(m)$ for every fixed $s<g$, proving Theorem 9.6. #qed

#sub[How the three rates arise]
The diagonal cannot uniformly exceed exponent $H$. At the transition $P=3t m/2$ the denominator may cost $3theta t/2 m$ bits. For triples from three independent samples the numerical error count requires $t<a+kappa-3theta t/2$. For triples from two samples it requires $t<H+2kappa-3theta t$. These give the two remaining terms in $g$.

#sub[Two limits of the comparison]
The proof permits a different separated leg in each slice. It does require the same underlying partition of the input cells for the entire sum. It also charges relative error on the full truth table. Neither a family of unrelated partitions nor agreement only on the promise of being a permutation meets these hypotheses.
#foot[The small-modulus argument is specific to the arithmetic grid of entries. The sum over primes in Lemma 9.6a instead uses the valuation bounds on rational arrays, and does not require a common integer base.]

]
#pagebreak()

== 9.6. What algebraic queries can recover <oracle>

Consider a reduction allowed to use symbolic values of a separator as gates in an arithmetic circuit. Its inputs are the entries of $X$ and scalar constants. It may use addition, subtraction, multiplication, division and queries at any encoded length $ell$, on arbitrary rational expressions in prior gates. The size of the circuit includes all query ports. Its divisions must be defined as rational functions with the chosen oracle. A query returns the value of a polynomial representative of the Boolean separator at its arguments. Its internal gates are hidden. This model allows nested substitutions across different formulas and query lengths.

#box[Theorem 9.7. A representative that hides low-degree information][
For every total Boolean answer function on encoded strings there are polynomial representatives with exactly those answers for which every circuit in this model for $per_m$ over $FF _3$ has size at least $2^(c B(m)-O(log m))$ for all large $m$, assuming the bound in §8. If the answer function has small Boolean circuits, the representatives can themselves be small. One family of representatives works for all target dimensions.]

Fix the full answer function $S_ell$ on all $ell$-bit strings, including off-promise inputs. Choose the truth-table or circuit representative $s_ell$ specified below and replace it by
$ tilde(s)_ell (z)=s_ell (z)^(3^ell). $
On every bit string the output is zero or one, so *all* Boolean answers persist. For a fast separator, arithmetize its Boolean gates ($"AND"$ is multiplication) and append $ell$ cubings. Each cubing costs two multiplication gates. Equivalently the Boolean circuit itself can append the two AND gates computing $y^3$. This padding preserves a polynomial clock and can be generated uniformly from a uniform circuit construction.

#sub[Why this gives a test even without assuming a fast separator]
A total answer function consistent with §5 always exists. For example, return 1 exactly on valid inputs with unsatisfiable formulas. Represent any such function by its multilinear truth-table polynomial. For each string with value 1 add the product of $z_j$ at its 1-bits and $1-z_j$ at its 0-bits. It costs $O((ell+1) 2^ell)$ gates. Padding this representative constructs the required oracle independently of the open question of fast separation. For a fast separator we may use its small implementation. In both cases the short queries are cheap enough for the next argument.

#sub[Why use a field of characteristic three?]
For $q=3^ell$, the Frobenius identity gives $(u+v)^q=u^q+v^q$. In the expansion of a padded query around any regular point, every nonconstant term therefore has order at least $q$. The permanent in dimension $m$ is homogeneous of degree $m$. This difference yields an exact elimination of every long query from its degree-$m$ component.

#pagebreak()
== 9.7. Eliminating the long queries

Let a circuit of size $M$ use the padded oracle of Theorem 9.7. Work over the algebraic closure $K$ of $FF _3$. There is a point $a in K^(m^2)$ where every intermediate value is defined and every expression used as a divisor is nonzero. Indeed, after substituting the finite oracle polynomials, the forbidden points lie in finitely many proper polynomial zero sets. An infinite field has a point outside their union. For a division-free circuit simply take $a=0$ over $FF _3$.

Substitute $X=a+t Y$ and keep coefficients through $t^m$. The constant term of every intermediate expression is a field scalar. This permits induction in gate order.

#sub[Long queries contribute a scalar]
For $q=3^ell>m$, the value inside a query has an expansion $u_0+t v$ with $u_0 in K$. In characteristic three
$ (u_0+t v)^q=u_0^q+t^q v^q equiv u_0^q quad ("mod " t^(m+1)). $
Use the constant $u_0^q$ in the output circuit. It may depend on the point and the entire oracle. Field constants are allowed in the nonuniform arithmetic lower bound. This reasoning applies even when the query arguments involve outputs of earlier queries.

#sub[Short queries and ordinary gates have polynomial cost]
For $3^ell<=m$ we have $ell<=log_3 m$. A truth-table representative needs $O((1+log m)m^(log_3 2))$ gates before its cubings. A fast circuit implementation costs only a polynomial in $1+log m$. Inline each short query, including its cubings. For ordinary gates, add coefficient arrays entrywise or multiply them by truncated convolution. For a denominator $A=sum_i a_i t^i$ with $a_0!=0$, its reciprocal has coefficients
$ b_0=a_0^(-1), quad b_j=-b_0 sum_(i=1)^j a_i b_(j-i). $
Here $b_0$ is a scalar. Every simulated gate uses $O((m+1)^2)$ division-free operations. All truncated coefficients can therefore be produced together by an ordinary circuit over $K$ of size at most $(M+1) poly(m)$.

#sub[Apply the bound to the formal polynomial]
If the query circuit computes $per_m (X)$ as a rational-function identity, the coefficient of $t^m$ after substitution is exactly $per_m (Y)$ by homogeneity. The permanent bound over $K$ gives $(M+1) poly(m)>2^(c B(m))$ for all sufficiently large $m$. Rearranging proves Theorem 9.7. #rc(19)

The result concerns rational arithmetic and oracle *values*. A reduction that opens the program, rewrites its gates, or demands a specially normalized polynomial has additional operations. Section 9.1 demonstrates such a use of the program. The finite check includes two nested ninth-power calls and division by a variable. Freezing those calls at their constant terms preserves all coefficients through order eight at both nonzero centers in $FF _3$.

#pagebreak()
== 9.8. Testing candidate circuit descriptions

There is another use for arbitrary formulas. Encode candidate arithmetic circuits themselves and ask whether their code could describe the permanent. Work with division-free circuits over $FF _3$, with constants from $FF _3$. Let $Q_0,dots,Q_m$ be a candidate tuple, each of size at most $s$. A small circuit for $per_m$ also supplies the smaller permanents by substituting a block diagonal matrix with an identity block, up to constant overhead. A correct tuple is characterized by the formal identities
$ Q_0=1, quad Q_i (X)=sum_(j=1)^i X_(1j) Q_(i-1) (X^(hat(1),hat(j))) quad (1<=i<=m). $
The hats denote deletion of row 1 and column $j$. Induction using the permanent’s row expansion proves the characterization. This recurrence is a standard use of polynomial identity testing in circuit complexity. #rc(24)

#sub[A short nonuniform check even at high formal degree]
There are at most $2^B$ code strings for $B=O(m s log(m+s+2))$ with a fixed binary encoding. Use $s>=1$ and $m>=1$. Check syntax explicitly. Any nonzero residual of an identity has total degree at most $2^s+1$ by the gate count. Take an extension $E=FF _(3^h)$ with $2^(B+1)(2^s+1)<abs(E)$ and $h=O(B+s)$. Choose one uniform matrix over $E$ per dimension. For a fixed false tuple pick one false identity. Its chance of passing that particular test is at most $(2^s+1) slash abs(E)$ by Schwartz–Zippel. A false constant is caught exactly. A union bound over codes shows that one fixed list of matrices catches *every* false tuple. True tuples always pass. The matrices and a field presentation require only polynomially many advice bits. Their existence gives a nonuniform Boolean verifier of size polynomial in $m,s$. The choice of advice is existential. #rc(24)

#sub[Which queries are actually promised?]
Encode the verifier by gate clauses with its output forced to 1. Pin a full candidate code. A correct code makes this query satisfiable, giving separator answer 0. An incorrect code has a short refutation by unit propagation, giving answer 1. With $t$ remaining free code bits, any valid completion still gives a model. If none exists, branch on all $t$ bits, lift the unit-propagation conflicts with their decision literals, and resolve them back up the tree. Weakening can be removed by keeping subclauses. This costs $2^t poly(m,s)$ bits, within a polynomial cap for $s=poly(m)$ and $t=O(log m)$. For long unknown suffixes this proof gives only the exponential cap.

In the finite check, adding $x^3-x$ to a proposed two-by-two permanent passes every base-field evaluation. All six elements of $FF _9$ outside $FF _3$ detect the altered term.

#pagebreak()

= 10. Testing an IPS certificate <ips>
An algebraic circuit lower bound can make a system asserting the existence of a small circuit unsatisfiable. To express that this unsatisfiability itself requires a large proof, one can encode a search for small algebraic refutations. The degree cutoff in this outer test is decisive. We analyze it for general polynomial systems. #rc(22)

#sub[The identity an IPS refutation must satisfy]
Write the input equations as $F_1 (x)=dots=F_k (x)=0$. A refutation is a circuit $C(x,y)$ satisfying the two formal polynomial identities
$ C(x,0) equiv 0, quad C(x,F_1 (x),dots,F_k (x)) equiv 1. $
Any common zero of the input equations would give both 0 and 1 on the same assignment. Thus a satisfiable input has no genuine refutation. Consider a candidate of total degree at most $d$ in $(x,y)$. The *truncated test* compares both identities only through $x$-degree $d$, even after substitution.

#box[Proposition 10.1. A satisfiable formula passes the truncated test at every cutoff.][
Take the unit clause $(b)$ and its Boolean axiom $(b or not b)$. Their polynomials are $F_1=1-b$ and $F_2=b(1-b)$. For any integer $d>=1$, set
$ C_d (y_1,y_2)=1-(1-y_1-y_2)^d. $
Then $C_d (0,0)=0$ and $C_d (F_1,F_2)=1-b^(2d)$.]

Indeed, $F_1+F_2=1-b^2$. The only coefficient in which $C_d (F_1,F_2)$ differs from 1 is the coefficient of $b^(2d)$, beyond the displayed cutoff. At $b=1$ both input equations hold and the candidate returns 0. This proves the failure for every $d$ over every field, including $FF _3$. Binary powering realizes the candidate in $O(1+log d)$ gates.

#sub[The first three coefficients when $d=1$]
#table(columns: (1fr, 1fr, 1.1fr, 1.4fr), align: (left, center, center, center),
  stroke: (x: none, y: 0.45pt + line-color), inset: (x: 4pt, y: 3pt),
  table.header([Monomial], [Target $1$], [Candidate $1-b^2$], [Checked?]),
  [$1$], [$1$], [$1$], [Yes],
  [$b$], [$0$], [$0$], [Yes],
  [$b^2$], [$0$], [$-1$], [No])

#sub[Proposition 10.2. The truncated test detects the origin]
Assume the axiom list includes every $B_i=x_i (1-x_i)$. For any $d>=1$, a candidate of total degree at most $d$ passing both degree-$d$ coefficient tests exists *if and only if* the origin is not a common zero. Here the only restriction on candidates is degree. A circuit budget of $O(n+log(d+1))$ suffices for the construction with $n$ variables.

If the origin solves the system, the two required constants would give $C(0,0)=0$ and $C(0,0)=1$. Otherwise choose $F_j$ with constant $a!=0$. Write the linear part of $F_j / a$ as $sum_i l_i x_i$. With placeholders $y_j$ for $F_j$ and $v_i$ for $B_i$, form
$ S=y_j / a - sum_i l_i v_i, quad C=1-(1-S)^d. $
After substitution, $S$ has constant one and no linear terms. Thus $C-1$ has no terms of degree below $2d$ and $C(x,0)=0$. This proof works over every field. #qed

#pagebreak()

== 10.1. Consequences for encodings of proof search
Call the input polynomial system the inner system. An outer formula chooses parameters of a candidate refutation and verifies the two truncated coefficient tests. To turn the checks into CNF over a fixed finite field, encode each field element by a one-hot vector and impose the truth table of each arithmetic gate. A parameter assignment satisfying the coefficient equations extends to a model by evaluating every gate. Conversely any model gives a candidate in the represented class.

#result[A local obstruction for the outer test][
If the inner list contains $1-b$ and $b(1-b)$, every outer test of this kind is satisfiable whenever its candidate class contains $1-(1-y_1-y_2)^d$. The truth of the remaining inner equations is immaterial.]

Use the two corresponding placeholders and ignore all others. Signs can be absorbed in the placeholders. Proposition 10.1 gives both truncated identities. The candidate uses $O(1+log d)$ gates by powering. If a template supplies separate homogeneous components with independent parameters, its degree-$j$ part for $1<=j<=d$ is a scalar times $(y_1+y_2)^j$ and also uses $O(1+log d)$ gates per component.

#sub[Why the obstruction occurs in encodings]
For a unary encoding of a field wire, pinning the bit for the desired output value to one supplies $1-b$. A Boolean axiom for that bit supplies $b(1-b)$. The conclusion applies whenever both equations are retained and the template has the stated capacity. The precise degree test and placeholder list matter. For the corresponding encoding conventions see #rc(22), Definitions 3.2–3.4, 3.10 and 3.17.

There is also an obstruction using only one-hot helper constraints. For the three unary bits of a wire over $FF_3$ take $A=sum_i u_i-1$ and $B_i=u_i^2-u_i$. The linear combination
$ S=-A-sum_i B_i=1-sum_i u_i^2 $
is represented by a linear form in their placeholders. Using $1-(1-S)^d$ gives $1-(sum_i u_i^2)^d$ after substitution. The error has degree $2d$ and equals $-1$ at $(1,0,0)$. Thus removing an output pin alone does not prevent false acceptance.

#sub[What must be checked]
A proof predicate must prevent a candidate from moving its first error past the last inspected degree. A syntactic bound on the substituted circuit is one solution. For a bound only on the candidate before substitution, the next theorem determines how far the coefficient test must extend.
#pagebreak()

== 10.2. The sufficient cutoff is sharp

#sub[Theorem 10.3  /  Sharp substituted degree]
Let $D=max(1,deg F_1,dots,deg F_k)$, treating zero axioms as contributing no positive degree. If $C$ has total degree at most $d$ in the ordinary and placeholder variables, then
$ deg_x C(x,0) <= d, quad deg_x C(x,F(x)) <= D d. $
For a monomial $x^alpha y^beta$, the substituted degree is at most $abs(alpha)+sum_i beta_i deg F_i <= D(abs(alpha)+abs(beta))$. Summing monomials proves the bound. Keeping cutoff $d$ for the first identity and checking through $D d$ for the second is equivalent to both formal identities for each candidate. A template that independently enforces substituted syntactic degree at most $d$ could use cutoff $d$ for its restricted candidate class.

#sub[A family that attains the bound with ordinary clauses]
Fix a width $D>=2$. For each $a in {0,1}^D$ except the all-ones vector, take the unique full-width clause falsified at $a$. Its polynomial is
$ F_a (x)=product_(i : a_i=0) (1-x_i) product_(i : a_i=1) x_i. $
The conjunction has the single Boolean solution $(1,dots,1)$. Summing all $2^D$ products, including the omitted one, gives $product_i ((1-x_i)+x_i)=1$ as a formal identity. Consequently the sum over the clauses present is $1-x_1 dots x_D$. Write $S$ for the sum of their placeholders. The candidate $1-(1-S)^d$ gives
$ 1-(x_1 dots x_D)^d $
after substitution. It passes *every* check through degree $D d-1$ and fails in degree $D d$. This rules out any smaller uniform total-degree cutoff for this coefficient-by-coefficient test, even on satisfiable inputs. Width three uses seven ordinary clauses on three variables.

#sub[Why the obstruction recurs]
Any CNF that rejects the all-zero assignment contains a clause of only positive literals, possibly empty. For a nonempty such clause on distinct variables take $P=product_i (1-x_i)$. With its explicit Boolean axioms, $P+sum_i x_i (1-x_i)=1-E$, where $E$ has no terms below degree two and its $x_1^2$ coefficient is 1. The corresponding linear form in placeholders gives $1-E^d$ after applying the candidate, so it passes the degree-$d$ test. An empty clause already has polynomial 1.

#sub[The cost of the corrected test]
With $n$ ordinary variables let $N=binom(n+d,d)$ and $K=binom(n+D d,D d)$. Each monomial through degree $D d$ splits into $D$ monomials through degree $d$, allowing constant factors. Thus $K<=N^D$. At each gate of the substituted circuit, add coefficient vectors or convolve them at a product. For a circuit of $B$ gates this takes $O(B K^2)$ arithmetic gates with sharing. For bounded axiom degree the repaired coefficient list and its computation have polynomial cost in $N$ and $B$.

#pagebreak()
== 10.3. Errors in a single homogeneous degree <errors>
Let $Q$ be an arbitrary polynomial in the $m^2$ entries computed by a size-$s$ division-free circuit over $FF_3$, with $s=poly(m)$. Count all degree-$m$ coefficients that differ from $per_m$, including monomials whose target is zero. Denote this number by $h_m$.
#result[Theorem 10.4  /  Disjoint coefficient tests][Assuming the permanent bound in §8,
$ log h_m = Omega(l B(m)) = Omega((log m)^3/(log log m)^2). $
The other degrees of $Q$ are unrestricted. All errors can lie outside the permutation monomials. A product of row sums gets every permutation coefficient right.]
#sub[Fix a different injection for each coefficient test]
Set $t=floor(a B(m))$ for a sufficiently small positive constant $a$. Fix any injection $sigma$ from the first $t$ rows to the $m$ columns. Keep the $t$ variables $z_i=X_(i,sigma(i))$ and the complementary $(m-t)$-square submatrix $Y$. Set all other entries to zero. First take the homogeneous component $Q_m$ of $Q$ at cost $O((m+1)^2(s+1))$ by gatewise convolution. On this restricted component form
$ W_sigma (Y) = sum_(A subset.eq [t]) (-1)^(t-abs(A)) Q_m (z=bold(1)_A, Y). $
A monomial survives the sum exactly when every $z_i$ occurs. In degree $m-t$ of $Y$ this forces their exponents all to be one. Each coefficient there is precisely one original degree-$m$ coefficient. The corresponding slice of $per_m$ is $per_(m-t)$.

The circuit for $W_sigma$ costs $2^t poly(m)$, which is below $2^(c B(m-t))$ for large $m$, since $B(m-t)/B(m) -> 1$. Every injection therefore exposes a wrong coefficient. In fact, if $h_sigma$ coefficients in the slice are wrong, we could correct them at cost $O(m h_sigma)$ and use the same lower bound. This gives $h_sigma >= 2^(Omega(B(m)))$.

Distinct injections prescribe different unique entries on one of the first $t$ rows. Their sets of coefficient positions are disjoint. Summing over the $m!/(m-t)! >= (m/2)^t$ choices proves the bound.

#sub[What the count implies for IPS]
If a system exactly encodes a polynomial-size circuit for the permanent by coefficient equations through a degree at least $m$, even the degree-$m$ equations are inconsistent for large $m$. Every assignment yielding a circuit in the stated budget fails many such tests. The inequality concerns individual candidates. It gives no lower bound for the size of an algebraic combination of the coefficient equations.

The parameters matter independently. An explicit list with one equation per permutation coefficient already has at least $m!$ positions. Even a fixed positive power of that length eventually exceeds $2^(C l B(m))$ for every constant $C$. A circuit extracted at cost polynomial in such a proof budget would not contradict the arithmetic hypothesis at dimension $m$.
#foot[For the injection argument, only errors on distinct coefficient positions are counted. Checking all permutation coefficients while ignoring zero targets would miss the product of row sums.]

#pagebreak()
#[
#set par(leading: .68em,spacing:.84em)
= 11. A prediction threshold for graph coloring <colors>
Write $chi(H)=+1$ if a labeled simple graph $H$ is 3-colorable and $-1$ otherwise. This decision problem is NP-complete #rc(60). Can an algorithm gain an advantage from an easy part of an input while ignoring its difficult part? We make this question exact by constructing graphs $G$ with
$ chi(G)="Maj"(chi(H),X,Y), $
where $X,Y$ are independent fair signs computable from $G$ in polynomial time. The graph $H$ is arbitrary and nonempty. Its coloring is never needed to build $G$.

#box[Theorem 11.1. Two meanings of an advantage][
There are polynomial-time constructible lists of $4T$ graphs, indexed by $H$ and auxiliary data, with $T=|V(H)|^2$. Entries are counted with multiplicity.

+ *Every list.* P = NP if and only if one uniform deterministic polynomial-time predictor is correct on strictly more than three quarters of each list.
+ *Random lists.* NP = RP if and only if one uniform randomized polynomial-time predictor is correct with probability at least $3/4+1/poly(T)$ for every $H$, over the distribution in §11.1 and its own coins.

Predicting $X$ alone scores exactly $3/4$ on every list. The predictor receives only the constructed graph. Finite exceptional sizes may be handled by exhaustive search.]

#sub[Where the lower bound enters]
Each product in §11.4 may use overlapping sets of edge variables. Theorem 11.3 bounds the advantage even if terms cancel and the answer is decoded modulo an integer. Theorem 11.4 allows arbitrarily many distinct cuts when the total size of the summands in mean square is controlled. Corollary 11.6 turns this into a statement about variable reuse in Boolean circuits. Theorems 11.8 and 11.9 use all graphs to obtain stronger bounds for exact answers.

The distinction between the two tests is important. On a polynomial list we can tally every vote. With only an expectation guarantee we can estimate the tally by sampling. The distributions are indexed by the input graph $H$. This is different from completeness for a single samplable distribution #rc(61).
#foot[The equivalences identify two distinct computational targets. The estimates below use finite matrices, independent of the arithmetic circuit hypothesis in §8. All graph distributions use labeled vertices.]

#pagebreak()
== 11.1. One optional edge per bit
Set $m=|V(H)|>=1$, $T=m^2$ and $n=C T$ with a sufficiently large absolute integer $C>=512$. Reserve three labels for anchors and $ceil(log(n+1))$ for tags. The rest form a pool. Make two independent strings, each uniform among the $2T$-bit strings of weight $T$. In a string the slots are labeled $u_1,v_1,...,u_T,v_T$. Its sign is
$ X=(-1)^(b+sum_(j=1)^T u_j v_j), $
where $b$ is a separate fair bit. Use a fresh bit and string for $Y$. Independently place all remaining roles by a uniform permutation of the pool. Each slot has two distinct endpoints used by no other slot. Its edge is present exactly for a one. Given the placement, the two extra bits and $H$, all other edges are fixed.

#sub[Reading the slots by a coloring constraint]
Use a triangle of anchors $F,J,D$ as the three colors. Each Boolean variable $z$ and its negation are adjacent to each other and to $D$. Interpret $J$ as true. For the slot of $z$ with endpoints $(a,b')$, join $a$ to $D,z$ and $b'$ to $D,F$. The optional edge $a b'$ forces $z$ true when present. When absent both choices extend. Require exactly $T$ true slot variables in each string. This fixes all their values, since all $T$ present edges already force true variables.

#sub[Testing the required majority]
Pin the extra bits and the adjacency bits of $H$ in the workspace by edges to the opposite Boolean anchors. Guess two bits per vertex of $H$, excluding one code. Test whether adjacent vertices receive different codes. Let $W$ be the result of this test. Require the majority of $W$, the bit for $X=+1$ and the bit for $Y=+1$ to be true. This is monotone in $W$, so a satisfying guess exists exactly for the stated majority of signs.

Two parity computations and the check of the guessed coloring take $O(T)$ gates. To count, repeatedly replace three bits of equal weight by their sum bit and a carry of double weight. Each such operation decreases the number of live bits by one. Add the two remaining binary rows and compare with $T$. Thus all the Boolean tests together take $O(T)$ gates.
#foot[The construction also works with one string and no $H$. Require just $X=+1$, and take any positive $T$. Denote this distribution on $C T$ vertices by $cal(W)_T$. It will serve as a distribution on the graph $H$ itself.]

#pagebreak()
== 11.2. The graph and its short lists
Encode a binary gate by forbidding its four incorrect input-output triples, each with a three-literal clause. A clause $a ∨ b ∨ c$ is equivalent to
$ exists s: "NAE"(a,b,s) ∧ "NAE"(¬s,c,F), $
where NAE means that the inputs are not all equal. If $a=b$ then $s=¬a$ is forced. Otherwise $s$ can be false. Use a fresh Boolean pair for $s$. A fresh triangle with one vertex adjacent to each respective literal realizes NAE. When the literals are mixed, give two positions the opposite Boolean colors and the third color $D$. When all agree only two colors remain. Pin the final output true.

Choose $C$ large enough once for all roles. A tag vertex adjacent to $F,J$ has color $D$. Give every slot endpoint and every positive pinned input wire a distinct nonzero binary identifier by edges to the corresponding tag vertices. All these roles are already adjacent to $D$, so this changes no constraints. Other pool vertices have no tag edges. The identifiers specify the roles, including the two endpoints for each slot. Thus one can read the pins and slots in polynomial time and return $X$, with a fixed default on malformed inputs.

#sub[Proof of the deterministic equivalence]
Fix the placement and both strings. Rotate the vector of $v$-bits of the first string through its $T$ cyclic shifts. At each shift use all four choices of the two extra bits. Each sign pair occurs exactly once per shift. The four outcomes are
#table(columns:(1.1fr,1.3fr,1.3fr,1.3fr),
 table.header(th[Signs],th[$chi(H)=+1$],th[$chi(H)=-1$],th[Vote $X$]),
 [$+,+$],[$+$],[$+$],[$+$],
 [$+,-$],[$+$],[$-$],[$+$],
 [$-,+$],[$+$],[$-$],[$-$],
 [$-,-$],[$-$],[$-$],[$-$])
Exactly $3T$ true answers equal $chi(H)$ and exactly $3T$ agree with $X$. Fewer than $T$ mistakes leave a strict majority for $chi(H)$. A deterministic algorithm constructs any one list using a fixed placement and strings, evaluates the predictor, and takes the majority. Conversely, if P = NP one may color-test every graph exactly. #qed
#foot[The auxiliary data can be chosen without solving $H$. Even on a periodic string all $4T$ positions count. A uniform random shift preserves the uniform weight layer, so averaging over lists gives precisely the distribution of §11.1.]

#pagebreak()
== 11.3. What the predictor must learn
Let $A$ denote the predicted sign, including any internal coins, and condition throughout on $H$. The event $X=Y$ has probability one half. On its complement the correct answer is $chi(H)$. Therefore
$ "Pr"(A=chi(G)) <= 3/4+1/4 chi(H) bb(E)[A | X != Y]. $
This identifies the information required to improve on the elementary predictor even when the algorithm can compute both signs for free.

#sub[Proof of the randomized equivalence]
For advantage $delta>=1/poly(T)$, the conditional vote has signed mean at least $4delta$. To sample this conditional distribution, first choose the placement and strings. Choose one of the two opposite sign pairs uniformly, then set the extra bits to realize it. Estimate the sign of the mean using $O(delta^(-2))$ independent votes for constant error, using the variance bound. Uniform choices from finite sets can be implemented by rejection sampling. Truncate the random-bit generation at a polynomial bound with failure probability below $1/100$, and reserve this much slack in the error budget.

We now have a bounded-error algorithm for graph 3-colorability, hence for SAT. For a satisfiable formula, fix its bits successively, testing satisfiability of the zero extension with error below $1/(10m')$ per query for $m'$ variables. A union bound ensures a satisfying assignment with probability at least $9/10$. Verify the assignment before accepting. On unsatisfiable inputs acceptance is impossible. This gives NP = RP. Conversely, if NP = RP, run an amplified one-sided coloring algorithm on the constructed graph to obtain success at least $7/8$ on each graph. #qed

#sub[The exact limitation of the reduction]
A fixed $H$ admits a perfect rule with one advice bit, namely $chi(H)$. A uniform rule beating the threshold for all $H$ cannot simply store that bit. Conversely, hardness of computing the signs on their own would obstruct a function in P as well. We will separately allow free access to the two signs and measure what is computed about $H$.

#box[The unresolved assertion][
For every deterministic polynomial-time rule there is a list on which it makes at least $T$ errors. By Theorem 11.1 this assertion is equivalent to P ≠ NP. The following arguments establish it only for specified representations.]
#foot[The inverse polynomial in the randomized statement can depend on the predictor. A single extra correct answer on every short list gives an average advantage of at least $1/(4T)$, but the converse averaging step has no such guarantee.]

#pagebreak()
== 11.4. Products with shared variables <cuts>
A balanced cut $S$ places between one and two thirds of the $M=binom(n,2)$ possible graph edges on its first side. For an exceptional set $E$ of edges write
$ Z_j(x)=f_j(x_(S union E)) g_j(x_(S^c union E)), quad rho_j=|E|/M. $
The factors are arbitrary complex functions. Each term may choose its own $E$ and one of $L$ cuts. This also allows a term to change the side of any edge in $E$. All choices are fixed before drawing the graph. We allow fresh choices after fixing independent coins. Related models use families of rectangles #rc(62).

Use either the single string on $cal(W)_T$, or the first string of §11.1 with $H$ fixed and $Y=-chi(H)$. Write $X$ for the true sign in either experiment. In the second, the distribution of the placement is unchanged by the conditioning. Put
$ beta=2^(1/16) (15/16)<1, quad d=floor(t/(128L)), quad
 B_t=sum_j (1+2rho_j)^(2t). $
Here $1<=t<=T$. The numbers of terms and distinct cuts may grow with $n$.

#box[Lemma 11.2. Correlation on a weight layer][
Let $A$ be a sign on the support of the experiment. Assume either $A=Z=sum_j Z_j$, with $t=T$, or $Z$ is integer-valued and congruent to $A$ modulo $2^Q$ there, with $t=min(T,Q)$ and $Q>=2$. Then
$ |bb(E)[A X]|<= L beta^t + sqrt(2(t+1)(2T+1) 2^(-d) B_t). $
Values and integrality off the support are unrestricted. The factors in the modular version may be complex.]

#sub[Random placement exposes few shared edges]
Call the first $t$ slot pairs of the first string active. There are $2t$ optional edges. For each term let $k_j$ be the number in its exceptional set. Reveal these slots first. At each step at least $M/2$ pool edges remain available, since fewer than $n/16+8T$ vertices are reserved or used, for sufficiently large $n$. Thus the conditional chance of a hit is at most $2rho_j$. Repeated conditioning gives
$ bb(E) 2^(k_j)<= (1+2rho_j)^(2t). $
#foot[The number $k_j$ counts positions, including those that eventually receive zero. The sets for different terms may overlap arbitrarily. No independence among their counts will be used.]

#pagebreak()
== 11.5. One orientation for every cut
For a fixed cut let $D$ count active pairs split by it. Each side retains at least $M/3-(n/16+8T)n$ edges, more than one eighth of the available pool edges for large $n$. After the first slot of a pair is placed, its partner is therefore opposite with probability at least $1/8$. Repeated conditioning and Markov's inequality give
$ bb(E) 2^(-D)<= (15/16)^t, quad "Pr"[D<t/16]<=beta^t. $
Outside an event of probability at most $L beta^t$ every cut has this many split pairs.

Choose one variable of each active pair as a row variable, leaving the other for the column. Write $epsilon_j=+1$ if $u_j$ is in the row, $-1$ otherwise. For each cut $S_i$ put $b_(i,j)=bold(1)[u_j in S_i]-bold(1)[v_j in S_i]$, identifying slots with their edges. Then $b_i dot epsilon$ counts the excess of row over column variables in $S_i$. We need $|b_i dot epsilon|>=d$ simultaneously. For $d=0$ this is automatic.

#sub[A hyperplane argument]
We give the support argument behind this application of unbalancing #rc(63) #rc(64). A collection of $a$ affine hyperplanes with normals in $ {0,plus.minus 1}^t$, each supported on more than $2(a-1)$ variables, cannot cover the sign cube. Multiply their equations and reduce using $z_j^2=1$. Its degree-$a$ part equals the product of the linear parts in the squarefree algebra with $z_j^2=0$. Repeated variables could only lower degree on the cube.

In that algebra multiplication by a linear form of support $s$ is injective in degrees below $s/2$. Flip signs on its support to obtain coefficients one. Fix any monomial outside the support. On the support let $U$ add an unused variable in all possible ways and let $D'=U^*$ remove one, in the orthonormal squarefree basis. In degree $j$,
$ D' U-U D'=(s-2j) "Id", quad norm(U f)^2=norm(D' f)^2+(s-2j)norm(f)^2. $
Exchanges cancel, leaving the two diagonal counts. Therefore the product has nonzero top degree. Squarefree monomials are independent functions on the sign cube.

Use the hyperplanes $b_i dot z=l$ for integers $|l|<d$. Here $a<=L(2d-1)$ and $2(a-1)<4L d<=t/32$. Each support has size at least $t/16$. The required orientation exists.
#foot[The orientation is chosen in the proof after the placement is known. The independent bit strings are still uniform in their weight layers. Swapping two members of a pair preserves their product.]

#pagebreak()
== 11.6. From shared edges to matrix rank
Fix a successful placement, all inactive data and the extra bits. Put $r=2^t$. The active bits are uniform at their remaining weight $h$, and the target on this layer is, up to a fixed sign, the Walsh matrix $(-1)^(x dot y)$ for binary vectors of length $t$. The full matrix times its transpose is $r "Id"$. Split the layer into blocks of row weight $i$ and column weight $h-i$. There are at most $t+1$ nonempty blocks, each a submatrix of operator norm at most $sqrt(r)$.

#sub[Rank before decoding]
Allow all weights temporarily. A product on a cut side with $a$ row and $b$ column variables has rank at most
$ 2^min(a,b) 2^min(t-a,t-b) =2^(t-|a-b|) $
when there are no shared active variables. This is the rank bound for a Kronecker product after reordering. For term $j$, expand over assignments to its $k_j$ shared active variables. Insert each assignment indicator on the original side of its variable. Each summand now respects the cut and the same bound applies. Therefore, on every block,
$ "rank"(Z)<=r 2^(-d) sum_j 2^(k_j). $

#sub[One minor suffices after decoding]
Suppose that on the block $Z$ is integral and $A-Z$ is divisible by $2^Q$. Put $u="rank"(A)$ and $v="rank"(Z)$. In a nonzero minor of $A$ of order $u$ expand each column as a column of $Z$ plus a multiple of $2^Q$. More than $v$ columns of $Z$ force zero. Hadamard's inequality for the sign minor gives
$ 2^(Q(u-v)) <= |det A_("minor")| <= u^(u/2)<= 2^(t u/2). $
Since $Q>=t$, we have $u<=2v$. The ordinary case has $u=v$.

#sub[Returning to the entire layer]
Write $F=binom(2t,h)$ for the number of entries and $B=sum_j 2^(k_j)$. For each block the absolute inner product with its target is at most $sqrt(r)$ times its nuclear norm, which is at most $sqrt(2r 2^(-d) B)$ times its Frobenius norm. Summing by Cauchy-Schwarz gives a conditional correlation bound
$ sqrt(2(t+1)2^(-d) B 4^t slash F). $
#foot[Only entries of the chosen weight occur in the minor and norm bounds. This avoids imposing any sign condition on artificial inputs introduced by the flattening.]

#pagebreak()
== 11.7. Averaging and the number of cuts
The weight is independent of the placement. Its probability at $h$ is $binom(2t,h)binom(2T-2t,T-h) slash binom(2T,T)$. In particular,
$ bb(E)[4^t slash F] <= 4^T slash binom(2T,T)<= 2T+1. $
Jensen's inequality, $bb(E) B<=B_t$ and the failure probability in §11.5 prove Lemma 11.2. #qed

#box[Theorem 11.3. Arbitrary cancellation with shared edges][
Fix $H$. On the graphs of §11.1 let $A$ be an ordinary or modular sign prediction as in Lemma 11.2. For $R$ terms, at most $L$ cuts and $rho_j<=1/(2048L)$,
$ "Pr"[A=chi(G)]<=3/4+1/4 (L beta^t+
 sqrt(4(t+1)(2T+1) R 2^(-t/(256L)))). $
This holds under randomization with the bounds valid for each fixing of the coins. In particular, for $t/L=omega(log T)$, inverse polynomial advantage requires $R>=2^(Omega(t/L))$.]

Indeed condition on $Y=-chi(H)$, an event of probability one half. The target is then $X$. Even granting perfect answers on the rest, the total success is at most $3/4+bb(E)[A X | Y=-chi(H)]/4$. Apply Lemma 11.2 and use
$ (1+2rho_j)^(2t)<=2^(4rho_j t slash ln 2), quad
 2^(-d) B_t<= 2 R 2^(-t/(256L)). $
The latter follows since $1/128-4/(2048 ln 2)>1/256$. Averaging over coins preserves the estimate. #qed

#sub[Independent decompositions at several primes]
Suppose on the support we have $v_p(A-Z_p)>=q_p>=1$ for rational sums $Z_p$, using at most $L$ cuts in total. Put $P=sum_p q_p log p$ and $t=min(T,floor(P))$. For the same minor on a block, local integrality gives valuation at least $q_p(u-"rank"(Z_p))$. Add over primes with weights $log p$ to get
$ u<=2 sum_p (q_p log p)/P "rank"(Z_p). $
Thus Lemma 11.2 uses the weighted mean of the corresponding $B_t$ values. The proof of Theorem 11.3 works with the same weighted mean of the term counts.
#foot[This is the matrix form of the simultaneous comparison. The minor is common to all primes. No individual product needs a valuation. The price for the different local explanations is paid in the union of the cut lists.]

#pagebreak()
== 11.8. When a factor reads almost every edge <mass>
We remove the cut list entirely. Put $M=binom(n,2)$. Call edges with both endpoints outside the reserved labels ordinary. A product $U=f g$ may use arbitrary functions, with no bound on their sizes. Suppose $f$ omits at least $M/4$ ordinary variables and $g$ omits at least $K$ ordinary variables. An omitted variable is absent from the function's input set. The two sets of omissions may overlap. Write $norm(U)_2=(bb(E)|U|^2)^(1/2)$ on the experiment of §11.4.

#box[Theorem 11.4. A bound without a common cut][
For $16n<=K<=M/8$, put
$ xi(K)=sqrt((T+1)(2T+1)) exp(-31 T K/(5120 M)). $
Then $|bb(E)[X U]|<=xi(K) norm(U)_2$. In particular, an ordinary sign predictor $A=sum_(j=1)^R Z_j$ on §11.1 with advantage $delta>0$ over $3/4$, each product meeting these omissions, must satisfy
$ 4delta <= xi(K) sum_j norm(Z_j)_2 <= xi(K) sqrt(R) norm(sum_j abs(Z_j))_2, $
with norms conditional on $Y=-chi(H)$. The omitted sets may differ in every term.]

#sub[How many pairs are private?]
Fix $K$ ordinary edges $P$ omitted by $g$, and let $Q'$ be the ordinary edges omitted by $f$ outside $P$. Then $|Q'|>=M/8$. Call a pair private when its $u$-edge belongs to $P$ and its $v$-edge to $Q'$. Given a first edge in $P$, fewer than $2n$ edges of $Q'$ are unavailable because they touch its endpoints. For large $n$, at least $M/16$ remain. If $D$ counts private pairs then
$ lambda=bb(E) D >= T K/(16M). $
The placements are dependent. A coupling will bound the exponential moment directly.

#sub[Forcing one success]
Take a uniform permutation of the nonreserved vertices, with disjoint positions for the two endpoints of every slot. Fix a uniformly chosen first-string pair. Independently draw its four vertices uniformly among ordered quadruples making it private. Place them one by one in their prescribed positions, swapping each into place.
#foot[The permutation assigns all graph roles, including workspace roles. For the moment estimate, only the ordered endpoint positions matter. The extra sign conditioning leaves the permutation uniform.]

#pagebreak()
== 11.9. An exponential moment and a matching scale <coupling>
At each swap the remaining permutation is uniform given the already placed vertices, by counting its equally many preimages. For the new count $D^*$ we have $D^*<=D+5$, since only the chosen pair and at most four other pairs can change. Each of the $T$ events has the same probability. Conditioning on the event of a uniform pair therefore gives
$ bb(E)[D phi(D)]=lambda bb(E) phi(D^*) $
for every function $phi$. For $F(s)=bb(E) exp(-s D)$ and $s>=0$ this yields
$ -F'(s)>=lambda exp(-5s) F(s), quad bb(E)2^(-D)<=exp(-31 lambda/160), $
by integrating to $ln 2$. This is a bounded size-bias coupling #rc(70).

#sub[Only the private pairs need to stay free]
Fix the placement and all bits except the $D$ private pairs. Within their remaining weight layer, $f$ sees only the row variables and $g$ only the column variables. Each block has rank at most one. With $F_h=binom(2D,h)$ entries, the argument of §11.6 bounds the absolute conditional correlation by the conditional root mean square of $U$ times
$ sqrt((D+1) 2^D slash F_h). $
Averaging the square of this factor over the remaining weight costs at most $(D+1)(2T+1)2^(-D)$ by §11.7. This includes $D=0$. Apply Cauchy-Schwarz over the conditioning and the moment bound to get $xi(K)$. Sum over terms and use $sum_j abs(Z_j)^2<=(sum_j abs(Z_j))^2$ for the last inequality of Theorem 11.4. #qed

#sub[Consequence for limited cancellation]
If both $R$ and the root mean square of $sum_j abs(Z_j)$ are polynomial and the advantage is inverse polynomial, then $K=O(n log n)$, since $T=n/C$. More precisely some second factor must miss at most this many ordinary edges, if every first factor misses at least $M/4$. The same asymptotic conclusion holds counting all edges, since only $O(n log n)$ edges touch reserved labels.
#foot[The estimates here use ordinary addition. A decoder that reduces an arbitrarily large integer modulo $2^Q$ can destroy the norm bound. Theorem 11.3 handles such decoding under a limit on the cut list.]

#pagebreak()
== 11.10. How much overlap suffices?
The scale of the preceding bound can be attained on the entire family of constructed graphs. This includes every placement, both choices of the extra signs and every underlying graph $H$. We count products, allowing arbitrary computation inside a factor.

#box[Proposition 11.5. A representation with disjoint accepting terms][
For $1<=k<=n/8$, the exact sign on the constructed graphs has a representation by $2^k$ products without cancellation. Every first factor omits at least $M/4$ ordinary edges. Every second factor omits $Theta(k n)$ ordinary edges. Each factor may use all edges incident to reserved labels.]

Choose a fixed set of $k$ nonreserved vertices. Put into $P$ all ordinary edges incident to this set. The first factor reads only $P$ and edges incident to reserved labels. The second reads the latter labels and every ordinary edge outside $P$. The tags identify every slot's two endpoints, so both factors know which slot edges belong to $P$. These slot edges form a matching and hence there are at most $k$ of them. The total number of edges in $P$ is $k(n-O(log n))-k(k+1)/2$.

List the slot bits in $P$ by their slot indices and pad with zeros to length $k$. For each possible string the first factor tests equality to the actual padded list. The second substitutes that string into the missing slots, reads the other slots and pins, and returns the resulting majority sign. It knows $H$ from its tagged pins, and is allowed to test its colorability by exhaustive search. Extend both functions arbitrarily to malformed encodings. Exactly one term is active on a constructed graph. #qed

#sub[The size tradeoff]
For $k$ up to a fixed positive multiple of $log n$, this costs polynomially many products. Conversely, at $K=omega(n log n)$, $K<=M/8$, inverse polynomial advantage with polynomial total absolute value in root mean square requires $2^(Omega(K/n))$ products by Theorem 11.4. Choosing $k=ceil(2K/n)$ when $K<=n^2/32$ attains $2^(O(K/n))$ with at least $K$ omitted edges. These bounds charge terms on the constructed family.
#sub[What efficient factors would imply]
At $k=ceil(log n)$ the displayed construction uses polynomially many terms. If P = NP, both factors in each term can be evaluated uniformly in polynomial time, using the term index and their allowed bits. Conversely, any uniformly generated polynomial list of such efficiently evaluable Boolean indicators and signs beating $3/4$ on every list gives a deterministic polynomial-time decision procedure by Theorem 11.1. Thus counting the terms alone cannot decide the question.
#foot[The upper bound exposes the remaining difficulty. A factor may contain a full decision procedure for the graph encoded by the pins. Even an optimal term count need not give an efficient Boolean algorithm.]

#pagebreak()
== 11.11. Reuse in a circuit with shared gates <contexts>
Consider a Boolean circuit of binary AND and OR gates with literal or constant leaves. Each gate has a scope containing its input dependencies. Give the output full scope and leaves singleton or empty scopes. The two children of an OR have its scope. An AND takes the union of its children's scopes, allowing arbitrary intersections. These conventions permit general circuits by adding tautologies and recording syntactic scopes.

Start at the output. At an OR follow both children. At an AND follow a child of larger scope, breaking ties in a fixed way. Stop at the first gate of scope size at most $2M/3$. Every stopping gate $g$ has at least $M/3$ variables since it was reached from a larger scope by an AND. Let $C_g$ be the OR over paths to $g$ of the conjunction of all unchosen siblings at AND steps. Then
$ "output"=⋁_g (g ∧ C_g). $
Each true path product certifies the output. From a true output follow a true child at each OR and the designated child at every AND. Sharing merges paths into one context per gate, as in rectangle arguments for knowledge compilation #rc(65).

#box[Corollary 11.6. A context needs almost all the variables][
Suppose the circuit computes the exact positive colorability bit on §11.1 for a fixed $H$. Call a stopping gate light if its context $C_g$ omits at least $K$ ordinary variables. Conditional on $Y=-chi(H)$, the probability of any true path through a light stopping gate is at most $s xi(K)^2$, where $s$ is circuit size. A polynomial-size circuit therefore needs some stopping context depending on all but $O(n log n)$ of the $M$ edge variables.]

The gate $g$ omits at least $M/3-O(n log n)>=M/4$ ordinary variables. For light $g$, $U=g C_g$ is a zero-one product supported on $X=+1$ in the conditional experiment. Thus $bb(E) U=bb(E) X U<=xi(K) sqrt(bb(E) U)$. Sum over gates. Since $X$ is fair, for polynomial $s$ choose $K$ a sufficiently large constant times $n log n$ to make this sum less than $1/2$. #qed
#foot[Dependence here is functional on the entire edge cube. The conclusion says that the part of the computation outside a balanced gate must be able to read almost every input. A general polynomial-size circuit is allowed to do this.]

#pagebreak()

== 11.12. Giving both easy signs away
The preceding graph bound charges the work of computing a sign $X$. To remove that cost, give the predictor the entire placement, strings, extra bits and both signs for free. Allow the rule it uses on $H$ to depend arbitrarily on this information. This strengthens the observation model and changes the variables on which we measure cuts.

Draw $H$ itself from $cal(W)_s$, so $m=C s$. The outer random data $omega$ are independent of $H$. When $X=Y$, grant a correct answer outright. When $X != Y$, write $A_omega(H)$ for the prediction about the arbitrary inner graph. Now every cut is measured on the $binom(m,2)$ possible edges of $H$.

#box[Corollary 11.7. A bound after revealing the easy information][
If on every tie the prediction is a sum of products of §11.4 on $H$, with fixed bounds $L$ and $B_t$ but possibly different cuts and functions for each $omega$, its overall success on this experiment is at most
$ 3/4+1/4 (L beta^t+sqrt(2(t+1)(2s+1)2^(-d) B_t)), $
where $t=s$ for ordinary outputs and $t=min(s,Q)$ for modular outputs. Under the omissions of Theorem 11.4 on the inner graph, the ordinary excess is at most $xi(K)/4$ (evaluated at $T=s$) times the conditional expectation on ties of $sum_j norm(Z_(omega,j))_2$ on $cal(W)_s$.]

For each fixing of the data on a tie, the correct answer is $chi(H)$ and $H$ still has distribution $cal(W)_s$. Apply Lemma 11.2 or Theorem 11.4 with one string and average. A rule with a uniform advantage on every $H$ has at least this advantage on average, hence is subject to these restrictions. #qed

#sub[What the extra information resolves]
A procedure can use all the outer signs and attain $3/4$ without inspecting $H$. The conditional lower bound applies even to procedures allowed to choose their computation after seeing these signs. But the inner distribution alone has a polynomial-time rule reading its own slots. Repeating this argument through a fixed number of layers still leaves an easy final layer. The worst-case quantifier in Theorem 11.1 is essential.
#foot[This is an obstruction to proving P ≠ NP by universal compression. A simulation forcing every polynomial-time computation on the inner graph into these product bounds would already fail on a polynomial-time slot reader.]

#pagebreak()
== 11.13. What unrestricted computation can evade
#sub[Approximation at deterministic OR gates]
Suppose in §11.11 the two children of each OR cannot both be true. Every accepting input has a unique true path under the traversal rule. Consequently the positive output bit equals the ordinary sum of the products $g C_g$, even with shared gates. If all contexts are light, the sign $2sum_g g C_g-1$ is a sum of $s+1$ products with total absolute value at most three. Theorem 11.4 bounds the advantage over $3/4$ by $3xi(K) sqrt(s+1)/4$. In particular the exactness requirement in Corollary 11.6 can be weakened to inverse polynomial advantage in this case. Approximate knowledge compilation also uses distributional rectangle arguments #rc(66).

#sub[Programs with repeated queries]
Consider a program multiplying matrices in a fixed query order, with scalar input and output boundaries and internal dimension at most $w$. Each matrix depends on a single edge bit. If the order switches sides of a balanced cut $b$ times, fix the state at every switch. Each of at most $w^b$ state sequences contributes a product of one function on each side. Arbitrary repetition within a side is free. The same proof works when either side can read a common set of exceptional bits. Theorem 11.3 therefore applies to a sum of such programs by counting their cuts and adding their bounds on the number of state sequences. For modular programs lift each matrix to integers before multiplying.

#sub[A quantitative target]
For ordinary signs with $L<=T^(9/10)$ and $rho_j<=1/(2048L)$, gaining even $1/(4T)$ on the experiment of §11.1 requires $2^(Omega(T^(1/10)))$ terms. With any number of cuts and shared fraction at most $1/256$, the same gain needs exponentially many terms or exponential cancellation. A rule beating the deterministic list threshold would have to evade both estimates on the corresponding graph sizes.

#panel[*The missing step.* No argument forces an unrestricted polynomial-time predictor to have one of these representations. A circuit may reuse large overlapping sets of variables. A program may switch sides throughout its execution. Controlling that behavior specifically for a rule that succeeds on every list would require an additional computational lower bound.]
#foot[The threshold reductions and lower bounds are proved separately. Their conjunction places necessary conditions on a possible efficient solver. It does not rule out such a solver.]

#pagebreak()

== 11.14. Exact answers on all graphs <allgraphs>
On the prediction distribution only linearly many slots vary for a fixed placement. On the full graph domain a different restriction makes quadratically many bits vary. It gives a stronger estimate, even at constant modular precision. We use the set-intersection construction of Göös and Suomela #rc(71) in a form with a visible pair of edge variables for each coordinate.

#box[Theorem 11.8. A lower bound in the number of edges][
Put $M=binom(n,2)$. There are absolute constants $c,c'>0$ with the following property for large $n$. Consider a sum of $R$ products with $L$ balanced cuts as in §11.4, where $1<=L<=c M$ and every shared set has at most $c M/L$ edges. Suppose the sum on every graph equals the colorability sign, or is integral and congruent to it modulo any integer $D>=3$. Then
$ R>=2^(c' M/L). $
The same holds for randomized sums with fresh cuts allowed for each choice of coins, provided every colorable graph always receives $+1$ and every uncolorable graph receives $-1$ with probability at least $2/3$. Outputs must always represent signs.]

#sub[Two arrays of optional edges]
For a sufficiently large absolute integer $C_1$ let $a=floor(n/C_1)$ and $q=a^2$. Create two copies of a row set and a column set, each of size $a$, on $4a$ distinct vertices. In each copy join row $i$ to column $j$ exactly when its input bit at $(i,j)$ is zero. Denote the two bit arrays by $x,y$. We force the coloring to select one common row and one common column. A selected vertex has color $F$. An unselected row has color $J$ and an unselected column has color $D_0$, the third anchor. An optional edge conflicts exactly when both its endpoints are selected. The resulting relation is
$ chi(G)=+1 quad ⇔ quad exists j<=q: x_j=y_j=1. $
Coordinates in this formula enumerate cells of the array. Only one possible graph edge per input bit changes.
#foot[This lower bound uses the orientation argument of §11.5. The full domain allows an exact triangular matrix under every orientation. The one-sided error condition is essential to the triangular argument.]

#pagebreak()
== 11.15. Placing the arrays
#sub[Forcing consistent choices]
Use Boolean selector wires with color $F$ denoting selection. Test exactly one selected row and one selected column by the counting circuit of §11.1. Two vertices can be forced equal by connecting both to both ends of a fresh edge. This forces each copy of a row to equal the same row wire. For columns take a wire $z$ in $ {F,J}$, its Boolean opposite $z'$ and a triangle $(z',v,w)$ with $v$ adjacent to $J$ and $w$ adjacent to $F$. If $z=F$, then $z'=J$ and $v=F$. If $z=J$, then $z'=F$ and $v=D_0$. Copy $v$ to the two column vertices. All other constraints are fixed independently of the arrays. This uses $O(a)$ vertices in all, so $C_1$ can be fixed once.

#sub[Many cells split under each prescribed cut]
Permute all vertex roles uniformly. For a fixed balanced cut, the pair of edges of any cell is uniform on ordered disjoint edges. Each side contains at least $M/3$ edges. After exposing the first edge at most $2n$ edges are unavailable, so the split count $U$ has expectation at least $q/4$ for large $n$.

A transposition of two images changes at most $2a$ cells. Expose the permutation one image at a time. The conditional means for different next choices differ by at most $2a$, by coupling completions with one transposition. The bounded-difference martingale inequality #rc(73) therefore gives
$ "Pr"[U<q/8]<=exp(- (q/8)^2/(8n a^2))=exp(-Omega(n)). $
This holds simultaneously for all $L<=M$ cuts except with probability $o(1)$ by a union bound. It applies after fixing the coins.

#sub[Rank upper bound]
Set $d=floor(q/(128L))$. On a successful placement orient each slot pair as in §11.5 with imbalance at least $d$ on every cut. Each product uses at most $c M/L$ shared positions, since all variable edges are distinct. With $c$ sufficiently small, $d>=8$ and $c M/L<=d/2$ for every allowed $L$. By §11.6 the unreduced sum $Z$ on the array inputs has
$ "rank"(Z)<= R 2^(q-d/2). $
#foot[Choosing the orientation after the coins is legitimate. The distribution on complementary pairs used next is invariant under every one of the swaps.]

#pagebreak()
== 11.16. A triangular matrix at constant precision
Fix the coins and placement. Use $u$ as row bits in the chosen orientation and $1-v$ as column bits, indexed by subsets of $[q]$. The graph is colorable exactly when $u$ is not a subset of $v$. Order both families by increasing size, breaking ties in the same way. The true negative answers lie in the upper triangle, including every diagonal entry.

#sub[Why the rank survives reduction]
Write $J_0$ for the all-ones matrix. In the ordinary case $B=(J_0-Z)/2$ is upper triangular for a predictor that never rejects colorable graphs. Each correctly rejected diagonal graph contributes a one to its diagonal. In the modular case take any odd prime dividing $D$, if there is one. Reduce the same rational matrix over the local ring at that prime. When $D$ is a power of two it is at least four. Then $B$ is integral and reduces modulo two to the same zero-one output indicator. In every case the unreduced rank of $B$ is at least the number of correctly rejected diagonal graphs, by a nonzero minor. Hence
$ 1+"rank"(Z)>= "rank"(B)>= "number of correct diagonal rejections". $

#sub[The one-sided randomized case]
Choose a uniform placement and independently choose exactly one of the two bits at every cell to be one, by fair independent choices. Every resulting graph is uncolorable. Under any orientation chosen from the coins and placement, this remains the uniform diagonal. The expected fraction of correct rejections is at least $2/3$. Placements that fail the split condition contribute at most $o(1)$. Thus some fixing of coins and successful placement has at least half of the diagonal correct. The no-false-rejection condition holds simultaneously on the finite domain with probability one. Consequently
$ R 2^(q-d/2)>= 2^(q-1)-1, quad R>=2^(d/2-2). $
As $q=Theta(M)$ this proves Theorem 11.8. #qed

#sub[Scope]
For one cut the log of the required size is linear in the number of potential edges. Even $L=floor(n^(3/2))$ allows an exponent of order $sqrt(n)$. The argument tolerates arbitrarily large cancellations but cannot read off a triangular matrix after arbitrary thresholding or two-sided mistakes.
#foot[On this restriction the Boolean function is just set intersection and has a small unrestricted circuit. A computation that pairs the corresponding variables directly evades the fixed-cut representation.]

#pagebreak()

== 11.17. Two costs for a common pair of omissions <private>
Fix disjoint sets $A,B$ of edge variables with $|A|>=M/4$ and $K=|B|>=1$. Write $s$ for the number of vertices incident to $B$. In each product one factor omits $A$, the other omits $B$. All other edges may be used freely by both. Require correctness on *all* graphs. Local functions can be arbitrarily expensive.

#box[Theorem 11.9. Exact values and strict signs][
Let $R$ be the minimum number of products for the specified convention.
#table(columns:(2.1fr,1fr),
 table.header(th[Output convention],th[$log(1+R)$]),
 [Exact signs or signs modulo $D>=3$],[$Theta(K)$],
 [Strict sign of a real sum],[$Theta(s)$],
 [Boolean OR of zero-one products for acceptance],[$Theta(s)$])
The constants are absolute. This includes highly concentrated sets of omitted edges.]

#sub[Exact values count edges]
Randomly place the arrays of §11.14. The probability that a given first edge belongs to $B$ and its partner to $A$ is at least $(K/M)/8$ for large $n$. Thus some placement retains $Omega(K)$ such pairs. Fix the bits of every other pair to zero. With the $B$ bits in the rows and the $A$ bits in the columns, each product has rank at most one. The triangular proof gives $R+1>=2^(Omega(K))$ for either exact convention. Conversely enumerate the $2^K$ assignments of $B$. One factor tests the assignment and the other supplies the sign of the completed graph.

#sub[Thresholds and covers count vertices]
Guess the colors of the $s$ vertices touching $B$. One factor checks the edges in $B$. The other checks whether the guess extends to a proper coloring on the remaining edge set. The OR of these $3^s$ products decides colorability. Subtracting one half from their ordinary sum gives a strict real sign representation with one extra term.

For the reverse direction we need a restriction different from set intersection. Its sign is the inner product of two strings modulo two. A star of omitted edges can furnish many distinct bits even though it contains no large matching.
#foot[For a clique of $s$ vertices in $B$, the two logarithmic costs have orders $s^2$ and $s$. For a star they both have order $s$. All bounds charge only products, not local computation.]

#pagebreak()
== 11.18. Many leaves can share an anchor
At each nonisolated vertex of the graph with edge set $B$, choose a neighbor once and for all. Randomly split vertices into leaves and centers. Each such vertex has probability one quarter of being a leaf with its chosen neighbor a center. Fix a split with at least $s/4$ such leaves. For a sufficiently small absolute constant $c_3$, take $2t$ of their distinct edges with $t=floor(c_3 s)$. The bounded-$s$ case follows by adjusting constants.

#sub[Encoding a full cube]
Use the leaves as the first endpoints in the optional-edge gadget of §11.1, and the centers as the second endpoints, each forced to color $J$. Sharing a center creates no extra constraint because its color is fixed. The chosen endpoints occupy at most $4t$ vertices. Greedily take $2t$ disjoint edges in $A$ avoiding all these vertices. This is possible since at most $8t n$ edges are lost during the process and $|A|>=M/4$. Use fresh vertices for all remaining roles.

For each row bit use two $B$ edges with presence indicators $x_i,1-x_i$. Require exactly one of the two associated Boolean wires to be true. The present edge forces the corresponding wire, so the first wire equals $x_i$. Do the same for each column bit $y_i$ on $A$ edges. Require even parity of $sum_i x_i y_i$ using $O(t)$ additional gates and the graph clauses of §11.2. Choosing $c_3$ sufficiently small makes all roles fit. The restricted sign matrix is the full Walsh matrix $W$ of dimension $r=2^t$.

#sub[The sign-rank obstruction]
Forster's theorem #rc(72) bounds the sign rank of an $r$ by $r$ sign matrix below by $r slash norm(W)_("op")$. Here $W W^*=r "Id"$, so any matrix with its strict signs has rank at least $sqrt(r)$. Each product now has rank at most one. Hence $R>=2^(t/2)$ for the real sign convention. An OR cover with $R$ terms gives such a sign representation with $R+1$ terms, proving the last assertion as well. #qed

#sub[Why two domains give different answers]
Proposition 11.5 exploits the fact that at most $k$ optional edges can touch $k$ specified vertices on the tagged family. Full graph correctness also includes the arrays of §11.14 and the repeated centers above. Their higher information requirements are compatible with that upper bound.
#foot[Neither a threshold lower bound with unrestricted varying omissions nor a general Boolean circuit lower bound follows from Theorem 11.9. The common sets $A,B$ are essential to the rank-one reduction.]

#pagebreak()
]
#pagebreak(weak:true)
= 12. The remaining implications <outlook>
A polynomial-time SAT decider with its answer reversed would separate short Resolution refutations from satisfiable formulas. A lower bound for deterministic separation would therefore imply P ≠ NP. The results here isolate four different proof obligations.

#sub[One implementation with many short proofs]
For an image $y$ and mask $r$, form two disjoint encodings of opposite parity targets on separate preimage variables. For a permutation and an odd preimage, set the odd copy to its satisfying assignment. This restricts any joint refutation to one of the even copy. Conversely any proof of the even copy works in the conjunction. Thus on odd draws the two local proof-size questions agree up to polynomial reindexing.

Theorem 5.4 needs one uniform implementation of a one-way function with inverse-polynomial short-proof density infinitely often. Corollary 6.4 constructs implementations at the opposite extreme. For colliding functions, many sampled images would have to have preimage sets of span dimension $O(log n)$. None of these restrictions supplies the required positive density. One-wayness itself already implies P ≠ NP by prefix search.

#sub[What would suffice for the arithmetic route?]
Assume the quantitative hypothesis in §8. Suppose a procedure using a hypothetical efficient separator produced, on infinitely many dimensions, a formal circuit $g$ over $FF_3$ with
$ log(s+2)+log(1+H_m (g))=o(B(m)), $
where $s$ is its size. Agreement with $P_m$ through weight $m$ would suffice for a contradiction by Lemma 8.2. Even $2^(o(B(m)))$ errors in this range would be permissible. Correct each by its multilinear point indicator at cost $O(m^2)$ gates, introducing no new nonempty repetition sets.

The explicit summation in Theorem 9.1 faces the width bound of Theorem 9.3. Theorem 9.6 rules out a class of approximate three-group representations. Theorem 9.7 limits the information in padded oracle values. A program transformation could still exploit the separator’s behavior on other formulas and inspect its internal gates. No such extraction with the displayed cost is proved here.

#sub[A valid proof predicate and a proof-size bound]
Theorem 10.3 makes the coefficient test exact at the substituted degree. Theorem 10.4 proves that individual candidates fail many equations. To obtain hardness of the corrected outer family one must still exclude every genuine refutation of the inner system within the proposed size and degree budgets.
#sub[Prediction on every list]
Theorem 11.1 would separate P from NP if every deterministic polynomial-time rule had a list with at least $T$ errors. Theorems 11.3 and 11.4 restrict the possible representations. Theorem 11.8 even gives an exponent proportional to the number of edge bits for a constant number of balanced cuts. General algorithms can pair variables across all such cuts. No general restriction on overlap or cancellation for successful predictors is established.

#pagebreak()
= A. Limits from information and physical work <physical>
#run[Blind search.][Let a hidden table $Z$ be uniform on ${0,1}^m$. A correct table program identifies one descriptor when run on its $m$ designated index probes. Suppose the initial random tape is independent of $Z$ and there are at most $2^b$ possible full target-dependent transcripts per tape, including timing and stopping. If each transcript yields at most $N$ candidates, then]
$ Pr["hit"] <= min(1,N 2^(b-m)). $
Fix the tape and take the union of its lists. At most $N 2^b$ descriptors are covered. For integer $0<=b<=m$, revealing $b$ bits and listing distinct completions attains the bound if the corresponding certificates can be built. Allowing $h$ errors multiplies the bound before truncation by $sum_(i=0)^h binom(m,i)$. For discrete side information $V$ and no further feedback, the best list consists of the $N$ most probable descriptors given $V$. Its success is the expected sum of their posterior probabilities, assuming the private coins add no information about $Z$ given $V$.

#run[Operations and erasure.][Suppose $M$ candidates cost at least $c_"op"M$ charged operations on each trajectory with total budget $U_"op"$. Then $M<=floor(U_"op"/c_"op")$. If instead an isothermal reset implementation at absolute temperature $T$ satisfies $Expect[W] >= k_B T ln(2) Expect[D]$, $Expect[D] >= h_0 Expect[M]$, and $Expect[W] <= W_"avail"$, its expected list length is at most $W_"avail"/(h_0 k_B T ln 2)$. Here $D$ counts bits of erased entropy and $h_0>0$ is an independently justified cost for this implementation. For a blind list independent of $Z$, conditioning on that list bounds the hit probability by $min(1, (Expect[M])/2^m)$. Reversible implementations can change the per-candidate erasure cost. #rc(10) #rc(11)]

#subhead[Public search with an expected budget]
Let a fixed classical implementation be simulated by an executable prefix of length $a$ in the verified experiment. Conditional on this prefix, let $tau$ be the full charged runtime up to success or failure, including outer verification on success. For a public instance $Y$ and any $H>0$,
$ Pr["success" ∣ Y] <= 2^a mu_H^J (Y) + Pr[tau>H ∣ Y]. $
Indeed, every success by $H$ contributes its prefix-weighted probability to verified mass. All remaining successes are contained in the tail event. With a deterministic horizon the tail vanishes. With expected budget $Expect[tau]<=W(n)$ over instances and coins, averaging and applying Markov gives
$ Pr["success"] <= 2^a Expect[mu_H^J (Y)] + W(n)/H. $
If $W(n)$ is polynomial and every polynomial-horizon mean mass is negligible, average success is negligible even for this expected-time campaign. For each desired power $n^(-a')$, choose a polynomial $H$ large enough to make the tail below half that bound and then apply negligibility at that fixed $H$.

A physical operation cap supplies such a horizon only given a simulation bound for initialization, per-operation cost, output, and checking. For example a full verified simulation charged at most $s_"sim" (n)U_"op"+O(|Y|)$ supplies that horizon directly. Under such a polynomial bound, constant success on all the SAT-derived yes-instances of Corollary 3.2 would imply $"NP"="RP"$. Quantum oracle costs and the heat dissipated by a specific device require their respective models.

#pagebreak()
= B. Information bounds and local proofs <appendix>
#run[Recoverable descriptors.][Unbounded novelty is $kappa(S ∣ Y)=-log m(S ∣ Y)$. Write $K(z ∣ Y)$ for conditional prefix complexity. If $S_(Y,z)$ is uniformly enumerable from $(Y,z)$, nonempty, and there is one partial computable extractor taking every accepted $w$ to $z$ given $Y$, then]
$ -log m(S_(Y,z) ∣ Y) = K(z ∣ Y)+O(1). $
A shortest program for $z$ followed by enumeration yields a witness. Conversely push the universal semimeasure through the extractor. Its mass on $z$ dominates the mass of the witness set and is bounded by a constant times $m(z ∣ Y)$. Apply the conditional coding theorem. For a public checker specified by $j$, projection to cores is computable. In the reverse direction enumerate witnesses until a matching core appears. Mixing these partial maps with weights $m(j ∣ Y)$ gives $m(W ∣ Y)<=O(1)m(C ∣ Y)$ and $m(C ∣ Y)<=O(2^(K(j ∣ Y)))m(W ∣ Y)$ for an enumerable witness set $W$ and its core projection $C$. #rc(9)

#run[Capped lists.][For an enforced computable cap $N>=1$ fixed from the public input and campaign code $A$, assign each string its probability of appearing at least once divided by $N$. The result is a lower semicomputable semimeasure when cap enforcement is built into the interpreter. Mixing over campaign descriptions yields $Pr["hit" S]<=min(1,O(N 2^(K(A ∣ Y)))m(S ∣ Y))$. At a finite horizon use an actual executable prefix of length $a$. Choose one of $2^k$ slots with $k=ceil(log N)$ fair bits, assigning failure to empty slots. If the selected output completes by $t$ on the successful runs being counted, their hit probability is at most $2^(a+c+k) m_t (S ∣ Y)$ for a fixed wrapper cost $c$. If the campaign recognizes success publicly, return its first accepted witness. The slot factor disappears and the checking time enters the horizon.]

#run[Two clock cautions.][A public checker for the empty language can demand a literal $2^n$-bit string of zeros along with the fixed reject-all core. Scanning the witness and checking its length takes polynomial time in the supplied data. Enumeration has constant description cost, yet production mass is zero for $t<2^n$. Also, an executable of length $a$ that runs in compiled time $t$ gives a Levin cost bound $a+ceil(log t)+O(1)$. Reconstructing that executable from a shorter description must be charged. To see why, simulate all prefixes $rho$ of length less than $n$ for $2^(n-|rho|)$ steps on auxiliary input $n$, aborting reads past the prefix. At most $2^n-1$ prefixes are tried. The first missing word of length $n$ therefore exists and has Levin cost at least $n$. Its literal printer runs in polynomial time and is computable from $n$ by that long diagonal search.]

#run[Local disjointness proofs.][Let $C_0 (X,U),C_1 (X,V)$ be uniform CNF encodings of a disjoint NP-pair with disjoint private variables. If, for a given public $x$ on side 1, the restricted conjunction has a short Resolution proof, fix a satisfying $V$ for $C_1 (x,V)$. Restriction gives a short refutation of $C_0 (x,U)$. A local proof on each required instance therefore gives a local proof of the opposite side’s failure. A polynomial-size global disjointness proof at each length for an inverse-bit pair would, by feasible interpolation for Resolution, give small circuits separating the bits and hence a nonuniform inverter. The density premise in Theorem 5.2 concerns local proofs, which can vary with the instance. This distinguishes the local premise from a circuit for computing every bit. #rc(7) #rc(13)]

#pagebreak()
= C. Locating a wrong SAT decision <sat>
The search reduction in §3 assumes a reliable decision procedure. For two deterministic programs that disagree, one can exhibit a local error using only their answers. A local error certifies that a program fails somewhere among the displayed formulas. The test need not decide the original formula.

#result[Proposition C.1  /  A replayable inconsistency][
Given two total deterministic decision programs disagreeing on a CNF with $n$ variables, at most $2+4n$ calls suffice to identify a program that fails a terminal test or violates a single instance of the SAT recurrence.]

A formula with no clauses is true. One containing an empty clause is false. At any other formula $F$, choose a variable $v$ and form its two restrictions $F_0,F_1$. Compare each program’s cached answer to the OR of its two new answers. A violation is a three-answer certificate. If both pass, their different ORs imply different answers on at least one child. Descend there and reuse the two answers. Each descent removes a variable. At a terminal one answer is wrong. The certificate replays with at most three calls. #qed

#sub[Turning a false positive into a missed witness]
Given an unsatisfiable $F$, introduce a new first bit $b$ and form
$ G=and.big_(C in F)(b or C) and and.big_(v in "vars"(F)) (not b or not v). $
The zero branch is $F$ and the one branch has a single model. In general, $G$ has exactly one more model than $F$ on the listed variables. If a decider wrongly accepts the zero branch, the standard procedure that tries zero first discards the unique model of $G$. Variable names and clause order must match the failing call, since programs may depend on the encoding.

#sub[The width boundary for unit propagation]
Consider deciding each tentative zero branch by unit propagation, optimistically accepting if no conflict is found. On any satisfiable 2-CNF this search always succeeds. After propagation, every surviving nontrivial clause has two unassigned literals and was already a clause of the parent. A parent model therefore supplies an extension on the remaining variables. A conflict instead forces the other branch. Induct on the variables.

On the variables $(b,x,y)$ take $(b or x or y)$ together with $(x or not y)$, $(not x or y)$ and $(not x or not y)$. The unique model is $(1,0,0)$. Setting $b=0$ leaves four binary clauses excluding all assignments without any unit. This is minimal by clause count for normalized formulas. A conflict-free unsatisfiable residual needs four clauses since each excludes at most one quarter of assignments.

#sub[Recovering by branching on a small set]
For a 3-CNF, find at most $k$ variables meeting every ternary clause by picking an uncovered triple and trying each of its variables recursively. This costs $O(3^k)$ nodes. Try all assignments to the chosen variables and solve each remaining 2-CNF exactly. In the example, branching on $b$ alone suffices. The companion program also constructs connected examples where a change of variable order defeats any fixed lookahead depth.

#pagebreak()
#set text(size: 11.5pt)
#set par(leading: 0.70em,spacing: 0.82em)

= D. Finite verification <checks>
We used Python 3.14 with assertions enabled. The checks use exact arithmetic except for numerical inequalities in the expander and geometric estimates. They do not constitute an independent proof of the asymptotic statements.

#sub[Witness search, affine observations and certificates]
#table(columns: (1.1fr, 2.4fr),
table.header(tablehead[Object],tablehead[Scope and result]),
[Preimage lists], [All 255 nonempty three-bit fibers, 203 nonempty sound policies and 280 stopping histories.],
[Truncated IPS test], [All 729 bivariate polynomials of degree at most two over $FF _3$. Of 486 admitting the construction, 342 had Boolean roots. Tested $d=1$ through $5$.],
[Triple transformation], [Both fibers realize both values of every nonzero linear functional on three bits.],
[Affine observations], [All 4,096 binary maps from six bits to two, including deficient ranks, plus 512 seeded larger maps. Each retained family of fibers attains the full joint image.],
[Six-bit identity], [Checked all 64 gate-CNF restrictions and all 4,032 inconsistent nonzero-mask queries. Every individual row is compatible with either parity in this example.],
[Noisy decoder], [Recomputed 81,920 witness, table and sample cases, reproducing all three counts in §4.1.],
[Repeated powers], [Compared operator expansion with monomial reduction for 256 seeded sparse polynomials and the cubed permutation tests at dimensions two and three.])
For Theorem 5.5, the correlation identity for nonzero vectors and the Parseval bound passed for all $3^8=6561$ three-bit policies with announcement probabilities in ${0,1/2,1}$.

The 288-bit randomized construction in §6.2 also passed 512 evaluations of the forward and inverse maps and matrix inversion on every basis vector. For Lemma 6.3 the logarithm of the local union-bound bracket is below $-616$ at the endpoint and $512 log_2 (0.95) < -37$. The constant table is never built.

#sub[Resolution, Boolean encodings and SAT]
The linear-system check covered 512 diagonal completions, 168 invertible matrices, 86,016 row-subset entailments, 1,344 gate projections and 17,496 projected Resolution steps. A nine-bit affine-plane example saturates at 40 projected clauses in width three. A lifted width-four refutation replays in 141 lines.

The graph and arithmetic checks include 262,144 assignments to a subdivided graph, 256 pinned graph inputs, 528 matching queries, 52,192 balanced cuts and full coefficient checks through dimension four. The IPS checks cover the pinned bit and widths two through four for $1<=d<=64$, and the helper axioms through $d=32$.

The SAT experiment checked 512 small CNFs and recovered models for all 26,365 satisfiable normalized 2-CNFs on three possible variables. Further cases include ordered lookahead depths 1 through 32 at powers of two and planted pigeonhole examples with three through seven holes.

#pagebreak()
== D.1. Matching and tensor checks
The finite tests below exercise the combinatorial steps separately from the external asymptotic hypotheses. Enumeration uses tuples of exponents for formal monomials, bit masks for edge sets and ordered images of $1,dots,m$ for permutations.

#sub[Restriction and interpolation]
#table(columns:(1fr,2.55fr),
table.header(tablehead[Claim tested],tablehead[Method and coverage]),
[Support, Lemma 8.2], [On 300 sparse polynomials over $FF_3$ in two to eight variables, compare the truncated operator sum with reducing every positive exponent to one. Check the regrouping identity and evaluation bound on all 168 downward closed families on four positions.],
[Routing, Lemma 8.3], [For all 511 nonempty bipartite graphs on $3+3$ vertices, maximize $a^L/n^(L+1)$ exactly. Check the closed-neighborhood inequality for all 5,579 eligible subsets of the chosen maximizers.],
[Odd paths, §8.4], [Subdivide $K_(2,2)$ in 17 ways. Across 3,362 candidate edge sets, the 34 perfect matchings project bijectively in pairs. Two forced outside edges preserve the test.],
[Degree slices, §10.3], [Enumerate 6,505 pairs of injections and monomials through degree $m+1$ for $m=2,3$. Check the signed evaluation, the disjointness of selected coefficients and the complementary permutation count.])

#sub[Compatibility and rank]
For every balanced two-color partition through $m=4$, form the nonzero blocks indexed by matched red row and column sets. Check that the row and column sets of different blocks are disjoint and that the sum of their areas is $m!$. Verify the variance estimate directly. The minimum ranks for $m=2,3,4$ are $2,3,6$. On 120 additional partitions into three to eight colors, enumerate all permutations up to order seven and check the variance sum and factorial bound of §9.3.

For every equal-size labelled three-color partition of a $3 times 3$ array, group permutations by the counts in the three colors. Test the projection multiplicity bounds and prune off-diagonal permutation entries. All 1,680 partitions, 7,584 types and 38,592 hybrid entries passed. These checks establish neither a limiting sampling rate nor a general tensor estimate.

For 1,056 matrices of orders two through twelve, use integer bases two and three, denominator exponents zero through three and divisibility exponents one and two. Add a perturbation with norm at most half the norm of the identity and compute rank by exact integer elimination after clearing denominators. All examples satisfy the relaxed bound of Proposition 9.5.
#foot[The experiments test finite identities and implementations. The quantitative hypothesis in §8 remains an external input. Theorem 9.6 is independent of it. No claim of formal verification is made.]

#pagebreak()
== D.2. Finite checks for the threshold <checkcrypto>
The experiments below use small fields and exhaust the cases specified. They test the combinatorial and algebraic parts of the construction. None of the toy functions is intended to resist inversion.

#sub[Selector and binding tests]
The selector check enumerates all 64 truth assignments to the selector, enable flag, weakening flag, two possible literal indicators and the conjunction of the common indicators. In each case the two guarded clauses and common incidence constraints give the same answer as directly inserting the selected literal into the slot in Lemma 3.4.

For one-bit seeds and keys, enumerate all 256 tables with four-bit outputs and all 16 one-column shift matrices. In exactly 496 of the 4,096 cases, some public string opens to two keys. The difference-set test identifies every ambiguous case, including the degenerate constant tables.

#sub[How many different points appear?]
For $1<=n<=5$ and $1<=q<=min(4,2^n-1)$ construct the binary fields and all graphs of §3.6. Check every union of $q$ or $q+1$ distinct graphs, both for single-symbol recovery and for the packed threshold of Proposition 3.8. All 294,024 unions in 16 families fall on the claimed sides.

#sub[Adaptive choice and interpolation]
#table(columns:(1.1fr,2.6fr),
  table.header(tablehead[Experiment],tablehead[Exact comparison]),
  [Two adaptive observations], [Over $FF_4$, choose one of three nonzero points and any function of the first answer selecting the second. For each of 243 policies and all four secrets, the transcript counts equal those of independent draws cached by index. This includes repeated points and 15,552 transcripts with multiplicity.],
  [Packed coefficients], [Over $FF_8$, put two data symbols below two independent random symbols. For all 1,344 choices of data and a pair of nonzero points the projection has full uniform image. All 143,360 choices of a polynomial and four nonzero points reconstruct both data symbols.],
  [Combining witnesses], [Use three overlapping pairs of indices and sharing threshold three over $FF_8$. For two possible private bits, all 24 choices of two addresses and witness modes recover the bit and enable global verification at all three addresses. All 180 single-bit corruptions with the other opening data held fixed fail.])
#foot[The tests use witnesses for the inner relation. They do not instantiate the full proof-analysis formulas, establish computational indistinguishability, or certify a new cryptographic assumption. The checks are in #raw("checks/verify_proof_reuse.py").]

#pagebreak()
== D.3. Graph disclosures and recovery
#let F = math.bb("F")
The companion program uses finite-field arithmetic, direct rank computations and an error decoder. For an observation matrix $M$ on all coefficients, let $M_0$ be the submatrix on the random coefficients alone. Uniform secret and mask symbols give remaining dimension
$ b - "rank"(M) + "rank"(M_0). $
This is the dimension of the image of $ker M$ on the secret coordinates. It checks privacy and recovery without assuming the translation proof.

#table(columns:(1.05fr,2.6fr),
 table.header(th[Field and test],th[Coverage]),
 [$F_4$, all lines], [For 16 addresses and $q=3$, all 560 three-address sets hide the secret and all 1,820 four-address sets recover it. The 12-cell and 10-cell unions in §3.11 are verified separately.],
 [$F_4$, multiplicities], [Through total weight four, test every multiplicity profile. The counts by weight are 16, 136, 816 and 3,876, including unweighted profiles. All weight-four maps have rank ten.],
 [$F_8$, extra rows], [For every pair of 64 lines, test zero to three specified additional rows, including one full row whenever any are disclosed. All 8,064 ranks give the dimension in Proposition 3.11.],
 [$F_11$, damaged views], [For three fixed lines and a fixed polynomial, try each erasure position, each different potential error position and all 11 additive offsets. All 1,848 decodings succeed. Recombining the traces recovers the full polynomial.])

#sub[Why graphs are useful]
Polynomial sharing and bivariate interpolation have an extensive history #rc(34) #rc(42). The lower bound uses the private-coordinate argument of frameproof coding #rc(41). Here both bounds refer to a common array with overlapping requests, complete-row disclosure and independently damaged reports.

The graph comparison and multiplicity discussion in #rc(39) motivate the use of a product that vanishes identically on the observed graphs. In this application that product gives an explicit translation of dealer randomness. Repeating a request gives the same equations. Taking another coefficient in a local expansion supplies a new vanishing condition.
#foot[The program is #raw("checks/check_graph_sharing.py"). These tests concern fields and projections. They give no computational security guarantee.]
#pagebreak()
== D.4. Key length, intermediate fields and diagonals
The following tests are in #raw("checks/verify_bounds.py"). All computations use exact arithmetic except the last geometric comparison.

#sub[Collision and disclosure tests]
For two secrets and four keys, distribute three equal portions of good mass per secret over disjoint supports, allowing repeats. Allocate bad mass zero or $1/64$ to one key per secret. Check the distinguishing inequality for one, two and four reference samples and the single-sample tail inequality for every prefix of the key list. All $8,832$ comparisons passed.

For degree three over $F_8$, vary the seven nonzero evaluation points and the multiplicities through total weight four. There are $7,28,84,210$ profiles at the successive weights. Check that the full matrix has rank equal to the weight and that deleting the constant column decreases the rank only at weight four. The mixed-opening example is checked separately over $F_5$. With $A={1,2,3}$ and $B={2,3,4,5}$ in §3.17, exactly the eight qualifying subsets among all 32 determine the secret by rank.

#sub[Curves and translations]
For $ell=4$ enumerate the $48$ split points at the second level and their $24$ orbits under $y mapsto y+1$. On the spans of $x^i y^j$ for $0<=i<=d$, $0<=j<4$ and $0<=d<12$, compare the dimension cut out by orbit equalities with the rank of the invariant evaluations of $x^i$ and $x^i (y^2+y)$. These are tests of descent on finite evaluation spaces. They do not construct the full one-point bases. In $2,208$ parameter cases, including $748$ intermediate choices, check the length and genus inequalities of Theorem 3.15.

#sub[Mixed permutations and geometry]
+ In a six-by-six array color cell $(i,j)$ by $i+j$ modulo three. The $195$ state triples for counts $(2,2,2)$ represent $216$ permutations. Compare their weighted sum with direct enumeration and check the conditional degree and incident-pair estimates of Lemma 9.4a.
+ On three rows of different colors enumerate all $3,125$ choices of two offsets and three column weights modulo five with $S={0,1}$. Check the exact edge and incident-pair probabilities and every mixed triple on each isolated matching.
+ For the order-three diagonal over $F_2$ test all $190$ triples of subspaces with total dimension below three. Some triple of annihilating forms always has nonzero contraction.
+ Check the value and derivative at the optimizing height in Appendix E, compare with $10,001$ heights between zero and one half, and check the fixed-error coefficient numerically.

#foot[These checks do not prove security, the planar comparison, or any of the limiting exponents. The numerical optimization is a check on the analytic proof.]
#pagebreak()

== D.5. A four-copy alternating test
Here is a small instance of the test in Lemma 9.6a that can be checked without computing any Young projectors. On four tensor copies, choose a partition into two pairs independently for each leg. For the first and second legs use $(12)(34)$, and for the third use $(13)(24)$. Within each pair take the signed difference between the two assignments of indices $0,1$. This defines a degree-four polynomial $w$ in the entries of an order-two three-tensor.

#sub[Why the pairings matter]
Write $X,Y$ for its two matrix slices in the first direction. Expanding the six signed differences gives
$ w=-2 "disc"_t det(X+t Y), quad
 "disc"_t (a+b t+c t^2)=b^2-4 a c. $
Thus $w$ is a scalar multiple of the classical two-by-two-by-two hyperdeterminant #rc(57). On the order-two diagonal its value is $-2$. Using the same pairing in all three directions would give zero identically. Each coordinate expansion before collecting terms has $64$ distinct ordered products, so $|w(A)|^2<=64 norm(A)_F^8$.

#sub[Two places with different slice spaces]
Take integer tensors $S_2,S_3$ each consisting of one slice, on different legs, and an arbitrary integer tensor $H_0$. Let $a=2^(q_2+b_2)$, $b=3^(q_3+b_3)$ and
$ W=b S_2+a S_3+a b H_0, quad A=W slash (2^(b_2) 3^(b_3)). $
At two the first summand is the approximant after clearing denominators. At three the second summand plays that role. Each separated space can occupy at most two positions, one per column. Thus $a^2 b^2$ divides $w(W)$. The computation checks divisibility and the real bound on the same nonzero integer.

#sub[Exact checks in the companion program]
#table(columns:(1.17fr,2.53fr),
 table.header(th[Test],th[Coverage]),
 [Alternation], [Of 27 pairing patterns, 18 give nonzero polynomials. The displayed test is nonzero on 134 of 256 binary arrays.],
 [Order of vanishing], [All eight linear coefficients and the constant in $w(S+X)$ vanish for 2,187 choices of a slice $S$.],
 [Simultaneous tests], [2,916 seeded tensors with $1<=q_i<=3$ and $0<=b_i<=2$ pass both inequalities.],
 [Prime selection], [212,418 cases with integer bases two through twenty and diagonal values between $1/4$ and $7/4$.],
 [State blocks], [Two multiplicity classes account for all 216 permutations of type $(2,2,2)$ in the six-by-six example of §D.4. Every leg satisfies the degree bound.])
#foot[See #raw("checks/verify_valuation.py"). The calculations test selected finite identities. They do not test the asymptotic concentration theorem or establish that no earlier proof of the general bound exists.]
#pagebreak()

== D.6. Checking the graph and matrix arguments
The checks use exact integer arithmetic unless noted. The smallest graph realizations keep the optional-edge gadget but use the direct clauses for a four-bit weight test instead of a general adder.

#sub[Tensor and matrix estimates]
#raw("checks/verify_extensions.py") checks 320 mixed-level determinant expansions with independent rank-one spaces at two primes. It checks the exterior-power estimate on all three legs of all 6,561 ternary two-by-two-by-two tensors. The real bound uses the product of the singular values squared, computed as a Gram determinant. A separate 250 cases test rank losses at two primes on a common four-row determinant.

The Walsh tests cover all 6,561 vectors with coordinates zero or a sign in dimension eight, and 1,280 congruences for truncated expansions. They also check row orthogonality and the support sizes of weight layers through six pairs. The orientation test examines 4,560 pairs of normals in dimension five and 4,096 dense pairs after normalizing one of them in dimension twelve.

#sub[Decision and prediction]
The single-string graph is checked on all six weight-two inputs by a coloring search using only its edge set and the anchor triangle. A separate program #raw("checks/verify_prediction.py") checks the majority construction, the shifted lists, the tie-vote implication and the dependence on shared variables. It tests rank losses on individual weight blocks, including the case where no numerical assumption is made outside the relevant layer.

The two-array check exhausts all pairs of two-by-two arrays and tests the triangular minors in several residue rings. The coupling check enumerates all permutations in a small sampling experiment. The circuit test explicitly compares the union of the true path events with the circuit output. When the two inputs of every OR are disjoint, it also checks uniqueness. These examples distinguish semantic dependence in a gate context from the total number of paths in the computation graph.
#foot[Run #raw("python3 run_checks.py") for the complete transcript. Finite enumeration checks identities and catches implementation errors. It cannot settle an asymptotic lower bound or the existence of a uniform polynomial-time predictor.]
#pagebreak()

= E. A separate planar estimate <planar>
Put $a=log(3/2)$, $H=h(1/3)$ and $gamma(kappa)=min(H,a+kappa)$. Let $R$ be the number of real or complex slices representing $Z$ for a fixed balanced three-group partition. We first treat errors that need not be sparse. The argument here records a geometric cost estimate for a contraction at a movable point. It uses the planar two-error theorem of #rc(20) independently of Theorem 9.6.

#result[Proposition E.1. A bound from the planar functional][
Let $T=Z+G+E$ as in §9.5 with $Z in 2^(-b) ZZ$ and $G in 2^q ZZ$ entrywise. Put $epsilon=norm(E)_F/sqrt(m!)$ and
$ sigma=(3 sqrt(3)-sqrt(7))/4 = 0.637600... . $
If $epsilon=o(1)$ and $b/q=o(1)$, then $log R >= (sigma a-o(1))m$. If also $epsilon<=2^(-kappa m)$ for fixed $kappa>0$, one may replace $a$ by $gamma(kappa)$. For $epsilon<=1/1024$ and $b<=q/256$ one has $log R >= (0.56 a-o(1))m$.]

#sub[The external comparison]
Restrict to a diagonal $Y=Z'+G'+E'$ of order $r$ by Lemma 9.4 or 9.4a. The entries keep their arithmetic constraints. Place the three groups at the vertices of a unit equilateral triangle. The ordinary spectral functionals in #rc(20), Theorem 1.1, assign to a shared index of dimension $d$ between two points at distance $l$ the cost $l log d$. Costs add under tensor products and cannot increase under separate linear maps at the points. The cost of $Y$ is $3/2 log r$.

Write $cal(P)$ for the supremum over the compatible systems on the plane. With
$ tau=log(1+3 norm(E')_F/sqrt(r))+b/(b+q) < 1, $
the cited theorem, using diameter one and $r^3$ entries, gives
$ (1-tau)(3/2 log r-cal(P)(Z')) <= 3tau log r + 3/2 log 3. $
For each system the cost of a sum of at most three tensors on the triangle is at most the largest summand cost plus $3/2 log 3$. This follows by mapping the direct sum to the sum and using additivity before taking scaled logarithms. We will bound each summand using an extra point. Compatibility allows that point to be removed once its remaining factor is trivial.
#foot[This appendix is independent of the proof of Theorem 9.6. The partition is fixed. Only the separated group may vary across terms. The planar theorem is used for the lower comparison. The placement and the restriction estimates are given here.]

#pagebreak()
== Optimizing the position of the contraction
Group the restricted slices according to which vertex they separate. A nonempty group separating $A$ has the form
$ sum_(i=1)^(R_A) f_i (a) g_i (b,c). $
Let $X$ lie on the median at height $t$ above the midpoint of $B C$, where $0<=t<sqrt(3)/2$. Send an index $i$ of dimension $R_A$ between $A$ and $X$, and indices $b,c$ of dimension $r$ from $B,C$ to $X$. At $A$ map $i$ to $f_i$. At $X$ contract the three indices against the scalar array $g_i (b,c)$. This is a local linear map to a one-dimensional factor.

#align(center)[
#block(width:280pt,height:136pt)[
#place(top+left,dx:140pt,dy:9pt,line(end:(-61pt,106pt),stroke:0.7pt+linecolor))
#place(top+left,dx:140pt,dy:9pt,line(end:(61pt,106pt),stroke:0.7pt+linecolor))
#place(top+left,dx:79pt,dy:115pt,line(end:(122pt,0pt),stroke:0.7pt+linecolor))
#place(top+left,dx:140pt,dy:9pt,line(end:(0pt,85pt),stroke:1.6pt+accent))
#place(top+left,dx:79pt,dy:115pt,line(end:(61pt,-21pt),stroke:1.6pt+accent))
#place(top+left,dx:201pt,dy:115pt,line(end:(-61pt,-21pt),stroke:1.6pt+accent))
#place(top+left,dx:140pt,dy:94pt,line(end:(0pt,21pt),stroke:(paint:muted,thickness:.7pt,dash:"dashed")))
#for (x,y) in ((140,9),(79,115),(201,115),(140,94)){place(top+left,dx:x*1pt-2.7pt,dy:y*1pt-2.7pt,circle(radius:2.7pt,fill:accent))}
#place(top+left,dx:149pt,dy:0pt,[$A$])
#place(top+left,dx:62pt,dy:112pt,[$B$])
#place(top+left,dx:209pt,dy:112pt,[$C$])
#place(top+left,dx:148pt,dy:77pt,[$X$])
#place(top+left,dx:149pt,dy:40pt,[$R_A$])
#place(top+left,dx:106pt,dy:85pt,[$r$])
#place(top+left,dx:171pt,dy:85pt,[$r$])
#place(top+left,dx:144pt,dy:100pt,[$t$])
]]

Use the rotated construction for the other groups, deleting the extra factors before taking the sum. With $d=sqrt(3)/2-t$ this gives
$ cal(P)(Z') <= d log R + sqrt(1+4t^2) log r + 3/2 log 3. $
To maximize the resulting coefficient of $log r$, minimize $d s+sqrt(1+4t^2)$ for a trial ratio $s in [0,1]$. Differentiation gives the unique minimizer $t=s/(4sqrt(1-s^2/4))$ and value $(sqrt(3)s)/2+sqrt(1-s^2/4)$. This is increasing on the interval and equals $3/2$ at $s=sigma$. Fix this optimizing $t$ for $sigma$, giving $d=0.697850...$. For $tau<=1/2$ we obtain
$ log R >= (sigma-(3tau)/(d(1-tau))) log r-O(1). $
Both vanishing-error cases follow. For the fixed-error assertion Lemma 9.4 gives $tau<=log(1+9/1024)+1/257<0.017$ eventually. The displayed coefficient exceeds $0.56$. #qed
#foot[The optimization is over the displayed three-wire construction. It makes no general assertion that a single contraction minimizes the spectral cost.]

#pagebreak()

#[
#set par(leading:.68em)
= F. A dense tensor with mixed bipartitions <partition>
Let $r=2^t$ and $x_1,...,x_k in FF_2^t$, where $k>=3$. Define the sign tensor
$ U_k(x_1,...,x_k)=(-1)^(x_1 dot (x_2 ⊕ ... ⊕ x_k)). $
The dot product and sums in the exponent are binary. A partition term is $f(x_J)g(x_(J^c))$ for any nonempty proper subset $J$ of the legs. Different terms may separate different sets. For $k=3$ these terms are slices. Normalized Walsh transforms on the last $k-1$ legs turn $U_k$ into a scalar multiple of the diagonal, whose exact partition rank is known #rc(68). We allow a dense numerical error. In one model a large integral multiple can also be added at each position.

#result[Theorem F.1. Robust partition bounds][
Suppose $t->infinity$, $k^2 log k=o(r)$, and $Z$ is a sum of $R$ partition terms with
$ norm(3U_k-Z-G)_F <= sqrt(8) r^(k/2). $
*Modular case.* For integer-valued factors and $G$ entrywise divisible by $2^Q$ with $Q=2k t$, we have $R=Omega(r/(k^2 Q))$. For $k=3$, $R=Omega(r)$ and only $Z$ as a whole needs to be integral, allowing complex factors.

*Complex case.* If $G=0$, arbitrary complex factors satisfy $R=Omega(r/k^4)$. All implied constants here are absolute.]

#sub[Why the error allows one wrong answer in three]
If $Z+G$ is always a sign agreeing with $U_k$ on at least two thirds of the inputs, the mean squared distance to $3U_k$ is at most $4 dot 2/3+16 dot 1/3=8$. Thus the theorem applies. For modular outputs the residue must represent a sign even on errors. Arbitrary incorrect residues may have large distance from both signs.

#sub[An invariant for deleting a leg]
After $j$ contractions write $h=k-j$. Restrict $x_1$ to a set $I$ of size $d$, initially $r$. The signal is $W=C a_(x_1) U_h$ on these inputs for signs $a_x$, initially all one and $C=3$. Its norm is $C sqrt(d r^(h-1))$. The residual is $E=W-Z-G$. We keep its relative norm below $0.97$ and $d>=0.99r$. When $h=3$ each flattening of $W$ has $d$ equal nonzero singular values. The first has orthogonal rows, and on either other leg the marginal is a uniform mixture of $d$ orthogonal Walsh directions.
#foot[For each fixed bipartition an integral matrix of rank $u$ has an integral factorization of width $u$. Use a basis of the lattice generated by its columns. Thus integrality of each grouped subtotal suffices for the modular case.]

#pagebreak()
== F.1. An integral contraction that preserves error
Assume $h>3$ and put $eta=1/(100k)$. For signs $s in {plus.minus 1}^I$ use the integer vector
$ v_s(y)=sum_(x in I) s_x (-1)^(x dot y). $
For independent uniform signs, $bb(E) v_s v_s^* <= r "Id"$ by Walsh orthogonality. Consequently $bb(E) norm(E dot v_s)_F^2 <= r norm(E)_F^2$, contracting the last leg without conjugation. By Markov's inequality a fraction at least $eta$ of signs obey $norm(E dot v_s)_F<=(1+eta) sqrt(r) norm(E)_F$. This includes all signs if $E=0$.

#sub[Finding nearly opposite signs with the same residues]
For every term separating the last leg alone, record the inner product of its singleton factor with $v_s$ modulo $2^Q$. The most frequent record among good signs gives a family of density at least $eta 2^(-Q R)$ in the full cube.

If a family $F$ contains no two signs at distance at least $(1-eta)d$, its distance to $-F$ is at least $eta d$. Distance to $F$ changes by at most one per bit. If its mean is at least $eta d/2$, apply the lower tail bound #rc(69) on $F$. Otherwise apply the upper tail bound on $-F$. Either gives density at most $exp(-eta^2 d/2)$. Hence either
$ Q R + log (1/eta) >= eta^2 d/(2 ln 2), $
which proves the desired order since $d>=0.99r$ and $k^2 log k=o(r)$, or there are two good signs $s,s'$ in one record differing on at least $(1-eta)d$ positions.

#sub[Reducing to three legs]
Contract by $v_s-v_(s')$ and keep their differing coordinates in $I$. Singleton terms become multiples of $2^Q$ absorbed into $G$. All other products remain partition terms. Orthogonality multiplies the signal by $2r$ up to row signs. The residual norm grows by at most $2(1+eta)sqrt(r)$, so its relative size grows by at most $(1+eta)/sqrt(1-eta)$.

After at most $k-3$ steps, $d>=(1-eta)^k r>=0.99r$ and the relative error is below $0.97$. At three legs $A=Z+G$ has norm at most $6(2r)^(k-3)r^(3/2)$. The cost in Lemma 9.6a is at most $(k-3)(t+1)+3t+log 6<=1.5k t$ for large $t$. Use Lemma 9.6b with $K=d$ and the cost $C(A)$ at $P=2k t$, $b=0$. This gives $R=Omega(d)$. #qed
#foot[The last argument also covers $k=3$ directly. Integrality of the factors was needed only when choosing a residue record and absorbing the disappearing terms.]

#pagebreak()
== F.2. Complex contractions and precision
#sub[Proof of the complex case]
Take $G=0$. For the terms separating the last leg alone, let $P_0$ be orthogonal projection in $CC^I$ onto the common kernel of the at most $R$ linear functionals $s mapsto sum_y v_s(y) f(y)$ defined by those factors. The map $s mapsto v_s$ extends complex linearly. For random signs,
$ bb(E) norm(P_0 s-s)^2<=R, quad bb(E) norm(E dot v_(P_0 s))_F^2 <= r norm(E)_F^2. $
Indeed $bb(E) s s^*="Id"$ and $P_0<= "Id"$. A fraction at least $eta$ satisfy the same error bound as in §F.1. Among them choose one with $norm(P_0 s-s)^2<=2R/eta$ by Markov's inequality, using all signs for the deviation condition if $R=0$.

If $R>eta^4 d/2$ the claimed order follows. Otherwise at most $eta d$ entries differ from $s$ by more than $eta$. Contract by $v_(P_0 s)$, delete those entries on the first leg and multiply the remaining rows by $s_x slash (P_0 s)_x$. All last-leg singleton terms vanish. The signal scale grows by $r$ with updated signs, and the row multipliers cost at most $1/(1-eta)$ in norm. Thus the total relative error stays bounded by
$ (sqrt(8)/3) ((1+eta)/(1-eta)^(3/2))^k < 0.97. $
At three legs project off the separated spans on each leg. This kills $Z$. At most $R/d$ of the squared signal norm is lost by flatness and the union bound for commuting projections. Hence $1-R/d <= 0.97^2$, proving the claim. #qed

#sub[Where a precision transition really occurs]
For fixed $k$, consider a general modulus $2^q$. If $q>=alpha t$ for fixed $alpha>0$, fix the discarded bit coordinates to leave $t'=min(t,floor(q/(2k)))$ bits per group. Some fixing preserves the mean squared error bound, and the discarded coordinates contribute just a constant sign. Reduce the modulus to $2^(2k t')$ and use Theorem F.1. This gives $2^(Omega(t))$ terms.

Conversely let $ell_j$ be bit $j$ of the sum of the last $k-1$ inputs. Expand
$ U_k=product_(j=1)^t (1-2 x_(1,j) ell_j). $
Keep subsets of size less than $q$. This represents the exact sign modulo $2^q$ by at most $sum_(s<q) binom(t,s)=2^(o(t))$ products for $q=o(t)$, all separating the first leg. 
#foot[The upper bound uses an available first-leg cut. The precision transition concerns this tensor with unrestricted partition terms. It does not give an upper bound for graph coloring on all graphs.]
]
#pagebreak()
= References <references>
#set text(size: 11pt)
#set par(leading: 0.61em,spacing: 0.75em,justify:false)


#refitem(1)[N. Arteche, A. Atserias, S. F. de Rezende, and E. Khaniki. #ext("https://arxiv.org/abs/2506.16956v2", [The Proof Analysis Problem]). FOCS 2025. arXiv:2506.16956v2, 19 May 2026. Definition 2.4, Theorems 1.6 and 4.6, Corollaries 4.8 and 5.4, and Section 7.]

#refitem(2)[O. Goldreich. #ext("https://www.wisdom.weizmann.ac.il/~oded/CC/r4.pdf", [The Bright Side of Hardness]). Chapter 7 of _Computational Complexity: A Conceptual Perspective_, Cambridge University Press, 2008. Definition 7.1 and Proposition 7.2.]

#refitem(3)[A. Atserias and M. Müller. #ext("https://arxiv.org/abs/1904.02991", [Automating Resolution is NP-Hard]). _Journal of the ACM_ 67(5), 2020. Theorem 2.]

#refitem(4)[O. Goldreich and L. A. Levin. #ext("https://www.wisdom.weizmann.ac.il/~/oded/gl.html", [A Hard-Core Predicate for All One-Way Functions]). STOC 1989, 25–32. ]

#refitem(5)[S. Hirahara and M. Nanashima. #ext("https://eccc.weizmann.ac.il/report/2023/100/", [Learning in Pessiland via Inductive Inference]). ECCC TR23-100, 2023. Sampling domination, Lemma 6.9.]

#refitem(6)[L. G. Valiant and V. V. Vazirani. #ext("https://ics.uci.edu/~vazirani/ValVaz.pdf", [NP is as Easy as Detecting Unique Solutions]). _Theoretical Computer Science_ 47, 85–93, 1986.]

#refitem(7)[P. Pudlák. #ext("https://doi.org/10.1016/S0304-3975(02)00411-5", [On Reducibility and Symmetry of Disjoint NP-Pairs]). _Theoretical Computer Science_ 295, 323–339, 2003.]

#refitem(8)[A. Beckmann, P. Pudlák, and N. Thapen. #ext("https://users.math.cas.cz/~thapen/paritygames-final.pdf", [Parity Games and Propositional Proofs]). _ACM Transactions on Computational Logic_ 15(2), Article 17, 2014. Corollaries 2.5 and 2.6.]

#refitem(9)[P. M. B. Vitányi. #ext("https://arxiv.org/abs/1206.0983", [Conditional Kolmogorov Complexity and Universal Probability]). _Theoretical Computer Science_ 501, 93–100, 2013.]

#refitem(10)[R. Landauer. #ext("https://doi.org/10.1147/rd.53.0183", [Irreversibility and Heat Generation in the Computing Process]). _IBM Journal of Research and Development_ 5(3), 183–191, 1961.]

#refitem(11)[C. H. Bennett. #ext("https://doi.org/10.1147/rd.176.0525", [Logical Reversibility of Computation]). _IBM Journal of Research and Development_ 17(6), 525–532, 1973.]

#refitem(12)[N. Arteche, S. F. de Rezende, E. Khaniki, and K. Risse. #ext("https://arxiv.org/abs/2611.08305", [The Proof Analysis Problem for Constant-Depth Frege]). arXiv:2611.08305, 2026. Parallel assignment extraction and quasipolynomial constant-depth Frege bounds.]

#refitem(13)[A. Atserias and M. L. Bonet. #ext("https://www.cs.upc.edu/~atserias/papers/autom/infocomp.pdf", [On the Automatizability of Resolution and Related Propositional Proof Systems]). _Information and Computation_ 189(2), 182–201, 2004.]

#pagebreak()
== References continued
#refitem(14)[E. Ben-Sasson and A. Wigderson. #ext("https://people.inf.ethz.ch/emo/SatSem05/Papers/BensassonWidgerson01.pdf")[Short Proofs Are Narrow — Resolution Made Simple]. _JACM_ 48, 149–169, 2001. Theorem 3.5 and Corollary 3.6.]
#refitem(15)[O. Gabber and Z. Galil. #ext("https://doi.org/10.1016/0022-0000(81)90040-4")[Explicit Constructions of Linear-Sized Superconcentrators]. _JCSS_ 22, 407–420, 1981. For the graph and eigenvalue bound see S. Hoory, N. Linial and A. Wigderson, #ext("https://www.math.ias.edu/~avi/BOOKS/expanderbookr1.pdf")[Expander Graphs and Their Applications], Theorem 8.2.]
#refitem(16)[L. Golowich. #ext("https://arxiv.org/abs/2306.07551")[New Explicit Constant-Degree Lossless Expanders]. arXiv:2306.07551v2, 2024. Local graphs and spectral mixing.]
#refitem(17)[R. Rado. #ext("https://academic.oup.com/qjmath/article-abstract/os-13/1/83/1520949")[A Theorem on Independence Relations]. _Quarterly Journal of Mathematics_ 13, 83–89, 1942.]
#refitem(18)[C. Comin. #ext("https://arxiv.org/abs/2612.09645v2")[Explicit Strongly Polynomial Bounds for Mean-Payoff and Parity Games]. arXiv:2612.09645v2, 9 December 2026.]
#refitem(19)[OpenAI. #ext(perm+"paper.pdf")[Circuit lower bounds for Hamiltonian cycle and the permanent]. 24 November 2026. #ext(perm+"build/intro.tex#L22-L48")[Theorem 1.1], #ext(perm+"build/comparison.tex#L298-L319")[sparse supports corollary] and #ext(root+"lean/docs/379.md")[formalization scope]. The quantitative rate is taken from the manuscript.]
#refitem(20)[OpenAI. #ext(atg+"paper.pdf")[Arithmetic tensor geometry]. December 2026. #ext(atg+"build/main.tex#L234-L275")[Theorem 1.1] and #ext(atg+"build/main.tex#L457-L512")[Theorem 2.1]. See also #ext(eg+"paper.pdf")[Euclidean geometry in the asymptotic spectrum of tensors], Theorems 1.1 and 5.3, and the #ext(root+"lean/docs/382.md")[scope of the comparison statements].]
#refitem(21)[P. Hrubeš. #ext(hr)[On hardness of multilinearization, and VNP-completeness in characteristics two]. Manuscript, 2015. See also I. Briquel and P. Koiran, #ext(bk)[work on weighted Boolean counting in Valiant’s model].]
#refitem(22)[R. Santhanam and I. Tzameret. #ext("https://www.doc.ic.ac.uk/~itzamere/IPS-natProofs.pdf")[Iterated Lower Bound Formulas]. Manuscript of 3 December 2024, pp. 12–13, 16, 19, 21 and 25. Definitions 3.2–3.4, 3.10, 3.17 and 3.20.]
#refitem(23)[R. Dechter. #ext(dechter)[Bucket Elimination]. UAI 1996. S. Mengel and R. Wallon. #ext("https://arxiv.org/abs/1905.05290")[Graph Width Measures for CNF-Encodings with Auxiliary Variables]. §6.2. See also #ext(bkm)[I. Briquel, P. Koiran and K. Meer].]
#refitem(24)[J. T. Schwartz. #ext(schwartz)[Fast Probabilistic Algorithms for Verification of Polynomial Identities]. _JACM_ 27, 1980. V. Kabanets and R. Impagliazzo. #ext(ki)[Derandomizing Polynomial Identity Tests Means Proving Circuit Lower Bounds]. _Computational Complexity_ 13, 2004.]
#refitem(25)[M. Alekhnovich, E. A. Hirsch and D. Itsykson. #ext("https://eccc.weizmann.ac.il/report/2004/041/")[Exponential Lower Bounds for the Running Time of DPLL Algorithms on Satisfiable Formulas]. 2005. M. Gwynne and O. Kullmann. #ext("https://arxiv.org/abs/1309.3060")[On SAT representations of XOR constraints]. 2013.]
#refitem(26)[L. Chew, A. de Colnet, F. Slivovsky and S. Szeider. #ext("https://arxiv.org/abs/2402.00542")[Hardness of Random Reordered Encodings of Parity for Resolution and CDCL]. 2024. H. Haanpää, M. Järvisalo, P. Kaski and I. Niemelä. #ext("https://doi.org/10.3233/SAT190015")[Hard Satisfiable Clause Sets for Benchmarking Equivalence Reasoning Techniques]. 2006.]

#pagebreak()
== References for proof reuse
#refitem(27)[J. Håstad, R. Impagliazzo, L. A. Levin and M. Luby. #ext("https://doi.org/10.1137/S0097539793244708")[A Pseudorandom Generator from any One-way Function]. _SIAM Journal on Computing_ 28(4), 1364–1396, 1999.]
#refitem(28)[O. Goldreich, S. Goldwasser and S. Micali. #ext("https://www.wisdom.weizmann.ac.il/~oded/X/ggm.pdf")[How to Construct Random Functions]. _Journal of the ACM_ 33(4), 792–807, 1986.]
#refitem(29)[M. Naor. #ext("https://doi.org/10.1007/BF00196774")[Bit Commitment Using Pseudorandomness]. _Journal of Cryptology_ 4, 151–158, 1991.]
#refitem(30)[W. H. Kautz and R. C. Singleton. #ext("https://doi.org/10.1109/TIT.1964.1053689")[Nonrandom Binary Superimposed Codes]. _IEEE Transactions on Information Theory_ 10(4), 363–377, 1964.]
#refitem(31)[G. M. Zaverucha and D. R. Stinson. #ext("https://eprint.iacr.org/2010/446")[Short One-Time Signatures]. Cryptology ePrint Archive, 2010/446. Cover-free families and signatures with a bounded number of uses.]
#refitem(32)[S. Micali, M. Rabin and S. Vadhan. #ext("https://people.csail.mit.edu/silvio/Selected%20Scientific%20Papers/Pseudo%20Randomness/Verifiable_Random_Functions.pdf")[Verifiable Random Functions]. FOCS 1999, 120–130.]
#refitem(33)[M. Mahmoody and R. Pass. #ext("https://eprint.iacr.org/2012/523")[The Curious Case of Non-Interactive Commitments]. Cryptology ePrint Archive, 2012/523. Theorem 1.1.]
#refitem(34)[A. Shamir. #ext("https://doi.org/10.1145/359168.359176")[How to Share a Secret]. _Communications of the ACM_ 22(11), 612–613, 1979.]
#refitem(35)[M. F. Esgin, V. Kuchta, A. Sakzad, R. Steinfeld, Z. Zhang, S. Sun and S. Chu. #ext("https://eprint.iacr.org/2020/1222")[Practical Post-Quantum Few-Time Verifiable Random Function with Applications to Algorand]. Cryptology ePrint Archive, 2020/1222, §2.1.]
#refitem(36)[D. Boneh, S. Kim and V. Nikolaenko. #ext("https://crypto.stanford.edu/~skim13/papers/daps.pdf")[Lattice-based DAPS and Generalizations: Self-Enforcement in Signature Schemes]. §3, especially the remark following Definition 7 on extraction of private information.]
#refitem(37)[D. Derler, S. Ramacher and D. Slamanig. #ext("https://doi.org/10.1109/EuroSP.2018.00027")[Short Double- and N-Times-Authentication-Preventing Signatures from ECDSA and More]. IEEE EuroS&P, 273–287, 2018.]
#refitem(38)[M. K. Franklin and M. Yung. #ext("https://doi.org/10.1145/129712.129780")[Communication Complexity of Secure Computation]. STOC 1992, 699–710. Background on packing several secrets into polynomial shares.]

#pagebreak()
== References for graph, key and tensor bounds
#refitem(39)[OpenAI. #ext(erh+"#L143-L208")[The extended Riemann hypothesis for Dedekind zeta functions]. Manuscript dated 11 December 2026. See the graph and multiplicity discussion in the introduction, the #ext(erh+"#L3191-L3215")[definition of an additive read], and the #ext(erh+"#L3501-L3536")[knowledge rules]. These motivate the questions here. No analytic result from the manuscript is used.]
#refitem(40)[Stanford CS250. #ext("https://web.stanford.edu/class/archive/cs/cs250/cs250.1254/lectureNotes/Lecture5-compressed.pdf")[Welch–Berlekamp decoding], lecture 5. Decoding with errors and erasures.]
#refitem(41)[S. R. Blackburn. #ext("https://doi.org/10.1137/S0895480101384633")[Frameproof Codes]. _SIAM Journal on Discrete Mathematics_ 16(3), 499–510, 2003. Context for the coalition and private-coordinate argument.]
#refitem(42)[T. Tassa and N. Dyn. #ext("https://www.openu.ac.il/Lists/MediaServer_Documents/PersonalSites/TamirTassa/multipartite_j.pdf")[Multipartite Secret Sharing by Bivariate Interpolation]. See also A. Shamir, #ext("https://doi.org/10.1145/359168.359176")[How to Share a Secret], 1979.]
#refitem(43)[A. Garcia and H. Stichtenoth. #ext("https://doi.org/10.1006/jnth.1996.0147")[On the asymptotic behaviour of some towers of function fields over finite fields]. _Journal of Number Theory_ 61(2), 248–273, 1996.]
#refitem(44)[Z. Guo, R. Raj, C. Shangguan and Z. Zhang. #ext("https://eccc.weizmann.ac.il/report/2026/058/download/#page=16")[Explicit Rank Extractors and Subspace Designs via Function Fields, with Applications to Strong Blocking Sets]. ECCC TR26-058. Lemma 2.13 and Remark 2.16. For effective one-point codes see #ext("https://doi.org/10.1109/18.945244")[K. W. Shum et al.] and #ext("https://mattweidner.com/assets/pdf/subquadratic_codes.pdf#page=3")[the construction overview by Narayanan and Weidner].]
#refitem(45)[S. Ballet. #ext("https://doi.org/10.1016/S1071-5797(03)00026-1")[Low increasing tower of algebraic function fields and bilinear complexity of multiplication in any extension of $F_q$]. _Finite Fields and Their Applications_, 2003. Background on adding intermediate levels.]
#refitem(46)[J. Groth, R. Ostrovsky and A. Sahai. #ext("https://web.cs.ucla.edu/~sahai/work/web/2006%20Publications/Eurocrypt_Groth2006.pdf")[Perfect Non-interactive Zero Knowledge for NP]. EUROCRYPT 2006. See §2, Theorem 2 and Figure 2 for the adaptive, perfectly sound proof system.]
#refitem(47)[F. A. Behrend. #ext("https://pmc.ncbi.nlm.nih.gov/articles/PMC1078964/")[On Sets of Integers Which Contain No Three Terms in Arithmetical Progression]. PNAS 32, 1946. D. Coppersmith and S. Winograd. #ext("https://doi.org/10.1016/S0747-7171(08)80013-2")[Matrix Multiplication via Arithmetic Progressions]. _Journal of Symbolic Computation_ 9, 1990.]
#refitem(48)[The Stacks Project Authors. #ext("https://stacks.math.columbia.edu/tag/00I8")[Valuation rings]. Lemmas 10.50.2 and 10.50.4 on existence of a dominating valuation ring and comparison of divisibility.]
#refitem(49)[J. Benaloh and J. Leichter. #ext("https://viterbi-web.usc.edu/~shanghua/teaching/Fall2014-476/BenalohLeichter.pdf")[Generalized Secret Sharing and Monotone Functions]. CRYPTO 1988. Sharing on monotone formulas.]

#pagebreak()
== References for the arithmetic comparison
#refitem(50)[L. Alpöge. #ext("https://alpo.ge/remark.pdf")[Announcement on the Riemann hypothesis], November 2026, p. 1. For the shortened formal development see L. Sernau and collaborators, #ext("https://github.com/lsernau/grh-lean")[GRH in Lean].]
#refitem(51)[M. O. Rubinstein. #ext("https://www.math.uwaterloo.ca/~mrubinst/alpoge_claude_grh/rh-outline.pdf")[An outline of the shortened proof of the Riemann Hypothesis]. Version 1.5.15, 11 December 2026. See steps 5–10 on divisibility, volumes and iteration, and #ext("https://www.math.uwaterloo.ca/~mrubinst/alpoge_claude_grh/index.html")[the guide to the two developments].]
#let adel = root+"preprints/Adelic-comparison-for-tensors-and-Hodge-filtrations-December-11-2026/"
#refitem(52)[OpenAI. #ext(adel+"paper.pdf")[Adelic comparison for tensors and Hodge filtrations]. 11 December 2026. See the #ext(adel+"build/main.tex#L386-L422")[adelic comparison theorem for tensors], especially the sum of local inequalities.]
#refitem(53)[M. Keyl and R. F. Werner. #ext("https://arxiv.org/abs/quant-ph/0102027")[Estimating the Spectrum of a Density Operator]. _Physical Review A_ 64, 052311, 2001. Convergence of normalized Young diagrams under the Schur–Weyl measurement.]
#refitem(54)[J. Stevens. #ext("https://math.uchicago.edu/~may/REU2016/REUPapers/Stevens.pdf#page=8")[Schur–Weyl Duality]. University of Chicago, 2016. Theorem 2.1 and the discussion of simple matrix blocks on pp. 8–9.]
#refitem(55)[M. Christandl, P. Vrana and J. Zuiddam. #ext("https://arxiv.org/abs/1709.07851")[Universal points in the asymptotic spectrum of tensors]. Schur–Weyl projections and quantum functionals.]
#refitem(56)[A. Amanov and D. Yeliussizov. #ext("https://arxiv.org/abs/2107.08864")[Tensor slice rank and Cayley’s first hyperdeterminant] and #ext("https://arxiv.org/abs/2504.15413")[Highest weight vectors of tensors].]
#refitem(57)[M. R. Bremner, M. G. Bickis and M. Soltanifar. #ext("https://arxiv.org/abs/1106.5068")[Cayley’s hyperdeterminant. A combinatorial approach via representation theory]. The degree-four invariant used in §D.5.]
#sub[Use of these sources]
The comparison of a real volume bound with accumulated divisibility in #rc(50) #rc(51) motivates repeating the same test many times. Here repetition takes the form of tensor powers. Independent column alternations on the three legs replace a single determinant. The common rational coordinate allows local lower bounds to be added even when the approximants depend on the prime, a question motivated by #rc(52).

For related heights see #rc(67). The proof of Lemma 9.6a uses the standard representation theory in #rc(53) #rc(54) and the product formula over the rationals. It does not invoke theta lifts, a statement about zeta zeros, or the adelic comparison theorem. Appendix E separately identifies where the planar theorem of #rc(20) is used.

#pagebreak()
== References for prediction and tensor bounds
#refitem(58)[M. Bläser, C. Ikenmeyer, V. Lysikov, A. Pandey and F.-O. Schreyer. #ext("https://arxiv.org/pdf/1911.02534#page=19")[Variety Membership Testing, Algebraic Natural Proofs, and Geometric Complexity Theory]. Theorem 4.1 and §4.1, especially the column argument on p. 21.]
#refitem(59)[P. Bürgisser, C. Franks, A. Garg, R. Oliveira, M. Walter and A. Wigderson. #ext("https://arxiv.org/pdf/1804.04739#page=25")[Efficient algorithms for tensor scaling, quantum marginals and moment polytopes]. Proposition 2.9 on integral highest-weight polynomials.]
#refitem(60)[M. R. Garey, D. S. Johnson and L. Stockmeyer. #ext("https://doi.org/10.1016/0304-3975(76)90059-1")[Some simplified NP-complete graph problems]. Graph 3-colorability.]
#refitem(61)[L. A. Levin and R. Venkatesan. #ext("https://arxiv.org/abs/cs/0112001")[An Average Case NP-Complete Graph Coloring Problem]. Context for distributional completeness and the distinction from the indexed tests in §11.]
#refitem(62)[P. Ďuriš, J. Hromkovič, S. Jukna, M. Sauerhoff and G. Schnitger. #ext("https://doi.org/10.1016/j.ic.2004.05.002")[On multi-partition communication complexity]. Related rectangle models.]
#refitem(63)[P. Ivanisvili, O. Klein and R. Vershynin. #ext("https://arxiv.org/pdf/2310.13277#page=2")[Covering the hypercube, the uncertainty principle, and an interpolation formula]. Theorem 4 credits Linial and Radhakrishnan. Restricting other variables gives the support version.]
#refitem(64)[N. Alon, M. Kumar and B. L. Volk. #ext("https://arxiv.org/abs/1708.02037")[Unbalancing Sets and an Almost Quadratic Lower Bound for Syntactically Multilinear Arithmetic Circuits]. Prior use of simultaneous imbalance in rank arguments.]
#refitem(65)[S. Bova, F. Capelli, S. Mengel and F. Slivovsky. #ext("https://ijcai.org/proceedings/2016/147")[Knowledge Compilation Meets Communication Complexity]. IJCAI 2016. Balanced rectangle covers from circuits.]
#refitem(66)[A. de Colnet and S. Mengel. #ext("https://ijcai.org/proceedings/2020/0254.pdf")[Lower Bounds for Approximate Knowledge Compilation]. IJCAI 2020.]
#refitem(67)[M. Maculan. #ext("https://arxiv.org/abs/1411.6786")[Height on GIT quotients and Kempf-Ness theory]. See Theorem 1.6 for local costs and heights.]
#refitem(68)[E. Naslund. #ext("https://arxiv.org/abs/1701.04475")[The Partition Rank of a Tensor and $k$-Right Corners in $FF_q^n$]. Lemma 11 on the exact diagonal.]
#refitem(69)[#ext("https://web.stanford.edu/class/stats300b/Slides/06-concentration.pdf#page=25")[Stanford Statistics 300B, concentration inequalities]. McDiarmid's bounded differences inequality.]
#refitem(70)[R. Arratia and P. Baxendale. #ext("https://arxiv.org/abs/1306.0157")[Bounded size bias coupling]. Background on lower tails via bounded couplings.]
#refitem(71)[M. Göös and J. Suomela. #ext("https://theoryofcomputing.org/articles/v012a019/v012a019.pdf#page=19")[Locally Checkable Proofs in Distributed Computing]. Theorem 6.4 and §6.3 use set intersection on two square arrays for graph 3-colorability.]
#refitem(72)[J. Forster. A linear lower bound on the unbounded error probabilistic communication complexity. See H. Hatami, #ext("https://www.cs.mcgill.ca/~hatami/comp760-W2016/files/Lec8.pdf#page=2")[COMP 760, Lecture 8], §3, for the sign-rank theorem.]
#refitem(73)[#ext("https://www.cs.purdue.edu/homes/hmaji/teaching/Spring%202023/lectures/13.pdf#page=3")[Martingale difference sequences and the Azuma-Hoeffding inequality]. Purdue lecture notes.]
