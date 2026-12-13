#set document(title: "Certified Algorithm Discovery Under Finite Resource Bounds", author: "Anonymous",
  description: "Version 13. Adaptive reuse of Resolution proofs, inverse parity and tensor bounds for the permutation predicate.",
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
    [Anonymous  #h(6pt) / #h(6pt) Version 13 #h(1fr) #counter(page).display("1") #text(fill: muted)[ \/ #counter(page).final().first()]]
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
  block(above: 5.4pt, below: 5.4pt)[#link(loc)[#item.body #std.box(width: 1fr, text(fill: linecolor, repeat[. ])) #counter(page).at(loc).first()]]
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
#smallcap[RESEARCH MANUSCRIPT   /   VERSION 13   /   13 DECEMBER 2026]
#v(9pt)
#block(width: 100%)[#set par(leading: 0.29em); #text(size: 29pt, weight: "bold")[Certified Algorithm Discovery\
Under Finite Resource Bounds]]
#v(5pt)
#text(font: sans, size: 13.1pt, fill: accent)[Adaptive proof reuse, inverse parity and the geometry of permutation tests]
#v(7pt)
#rule()
#subhead[Abstract]
How many examples of short proofs suffice to find another? Assuming one-way functions, we construct one public unsatisfiable CNF with two restrictions at each of exponentially many addresses. Both restrictions have efficiently constructible Extended Frege proofs. One admits a short Resolution refutation. Except with probability at most $2^(-n)$ at setup, the other requires at least $2^n$ lines simultaneously at every address.

For any prescribed polynomial $q$, an efficient observer may request refutations at $q$ adaptively chosen addresses and learn polynomially many additional labels identifying the short sides. Its advantage in predicting a fresh label remains negligible. Even knowing the target label, it cannot efficiently produce a refutation there with noticeable probability. Yet any matching refutations at any $q+1$ distinct addresses suffice to compute all labels and produce proofs on demand. The same threshold can govern disclosure of a private message. These samplers imply one-way functions. Requiring the gap on every setup tape is equivalent to perfectly binding, computationally hiding noninteractive bit commitments without setup.

We also construct a single circuit for the identity with exponential Resolution lower bounds for every wrong nonzero affine parity query at every output. For the permutation predicate, we bound the elimination width of Boolean gate networks within a logarithmic term of the row scan. We extract large diagonal tensors under approximation and use an external permanent bound to force repeated variables on a matching inside every sufficiently dense set of positions.
#sub[What can an observer recover?]
#table(columns: (1.38fr, 1.62fr),
  table.header(tablehead[Information supplied], tablehead[Consequence in Theorem 3.3]),
  [Public CNF and any address], [EF proofs on both sides],
  [Honest proofs at up to $q$ chosen addresses and polynomially many labels], [Negligible prediction advantage at a fresh address],
  [The same data plus the target label], [Negligible success finding its refutation],
  [Matching proofs at any $q+1$ distinct addresses], [Exact prediction and proof construction on good setups])
#foot[The cryptographic claims concern uniform polynomial-time algorithms and a budget fixed before setup. The circuit encoding lower bound is unconditional. The results leave Boolean P versus NP open.]


#pagebreak()
= Contents <guide>
For the cryptographic results, read §2 and §§3.2–3.10. Sections 6 and 8 can be read independently after the definition of the canonical pair in §5.

#entry(<overview>)
#sub[Part I    /    Finding and checking witnesses]
#entry(<model>)
#entry(<transfer>)
#entry(<main>)
#entry(<reuse>)
#entry(<coverage>)
#entry(<threshold>)
#entry(<payload>)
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
#entry(<slices>)
#entry(<oracle>)
#entry(<ips>)
#entry(<errors>)
#entry(<outlook>)
#sub[Appendices]
#entry(<physical>)
#entry(<appendix>)
#entry(<sat>)
#entry(<checks>)
#entry(<references>)

#foot[Sections 1–5 treat success under explicit clocks. Sections 6–7 prove length lower bounds without a hardness assumption. Section 8 states the external arithmetic hypothesis. Sections 9.2–9.4 and 10.1–10.2 are independent of it.]

#pagebreak()
= Introduction <overview>
A proof can reveal more than the truth of its conclusion. Suppose we publish a collection of contradictions, each with an easy Extended Frege proof. Can a reader who sees a few Resolution refutations learn which other contradictions have short Resolution proofs? Can the reader then write those proofs?

#sub[Learning from chosen proofs]
We encode the collection as restrictions of a single formula. Each address selects a set of keys. A label is the XOR of the corresponding pseudorandom function values at that address. The label determines which of two restrictions has a short refutation. On a good setup, every matching refutation reveals openings for the selected keys. The union of the opened sets determines exactly which further proofs can be assembled efficiently in the security experiment of Theorem 3.5. Sharing the keys across a grid gives the sharp threshold in Theorem 3.3 and the private message guarantee in Corollary 3.7.

The witness conversions come from the proof analysis problem #rc(1). Theorem 3.1 specializes the general equivalence for hard witness search #rc(2). The adaptive results in §§3.2–3.10 use one formula with a public proof on both sides, an exponential length gap, and recovery from arbitrary matching refutations. The security argument concerns the information released across many related inputs.

#sub[Local proof length]
The canonical pair asks for a decision between formulas with short Resolution refutations and satisfiable formulas. Theorems 5.4–5.5 recover preimages from frequent sound or sufficiently correlated answers about inverse parity. Sections 6–7 show how to suppress short local proofs without changing a single output of the underlying circuit.


#sub[From Boolean decisions to formal polynomials]
On a second family of promised inputs, any separator recognizes permutation matrices. Summing the accepting assignments with independent formal weights recovers the permanent. Three different questions arise.
+ *Where must a polynomial reuse a variable?* Theorem 8.1 finds repeated powers on a matching inside any sufficiently dense set. It uses only inputs of weight at most $m$.
+ *How much information must survive a split of the inputs?* Theorems 9.2–9.3 count states and bound elimination width. Lemma 9.4 and Theorem 9.6 let the split vary among three groups and allow simultaneous numerical and divisibility errors.
+ *How many coefficients can a small candidate get right?* Theorem 10.4 exhibits disjoint sets of coefficient positions on which every candidate must fail. Theorem 10.3 determines which degrees a certificate verifier must check.

#panel[*Logical scope.* A polynomial-time SAT decider would separate the canonical pair. Ruling out such separation would therefore suffice for P ≠ NP. The Boolean permutation test itself is easy. Section 11 states the additional implication needed for either proof-length or arithmetic obstructions to yield a decision lower bound.]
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
== A tensor bound for changing cuts <slices>
#result[Theorem 9.6  /  Slice rank with simultaneous errors][
Partition the $m^2$ entries into three groups whose sizes differ by at most one. Let $T=Z+G+E$ as in §9.5 with $Z in 2^(-b) ZZ$ and $G in 2^q ZZ$ entrywise. Put $epsilon=norm(E)_F/sqrt(m!)$. Assume the planar two-error bound #rc(20), Theorem 1.1. For a sum of $R$ real or complex slices representing $Z$,
$ epsilon=o(1), quad b/q=o(1) quad ==> quad
  log R >= (1/2 log(3/2)-o(1))m. $
If instead $epsilon<=1/1024$ and $b<=q/256$, then $log R >= (2/5 log(3/2)-o(1))m$.]

#sub[The comparison used in the proof]
At the vertices of a unit equilateral triangle, a wire of dimension $d$ is a shared index between two vertices. Its cost is $log d$. Each ordinary planar spectral functional assigns additive costs to tensor products, is monotone under separate linear maps at the vertices, and values the three-way diagonal $Y$ of order $r$ at $3/2 log r$. The cost of a sum of $j$ tensors is at most the largest summand cost plus $3/2 log j$. Indeed one can add the summands by local maps on a direct sum, whose spectral values add before taking scaled logarithms. These bounds hold for the supremum $cal(P)$ of the costs in #rc(20).

Apply Lemma 9.4, giving $Y=Z'+G'+E'$ with $norm(E')_F<= (2+o(1))epsilon sqrt(r)$. Set $alpha=log(1+3 norm(E')_F/sqrt(r))$, $beta=b/(b+q)$ and $tau=alpha+beta$. For $tau<1$, the cited theorem gives
$ (1-tau)(3/2 log r-cal(P)(Z')) <= 3tau log r + 3/2 log 3. $
Here the diameter is one and the full tensor has $r^3$ entries.

#sub[The upper bound from the slices]
Group the restricted terms according to which vertex they separate. In the group separating $A$, write $sum_(i<=R_A) f_i (a) g_i (b,c)$. Supply the index $i$ along $A B$ and an index $j in [r]$ along $B C$. At $A$ send $i$ to the vector $f_i$. At $B$ send $(i,j)$ to the vector with entries $g_i (b,j)$. At $C$ send $j$ to its basis vector. The resulting tensor is the required sum. Omitting empty groups and adding the other two gives
$ cal(P)(Z') <= log R + log r + 3/2 log 3. $
Combining yields $log R >= (1/2-3tau/(1-tau))log r - O(1)$ for $tau<=1/2$. In the constant-error case $tau<=log(1+9/1024)+1/257<1/50$ for large $m$. Since $log r=m log(3/2)-o(m)$, both conclusions follow. #qed
#foot[Only the separated group may vary. The partition into three groups is fixed. This real or complex approximation theorem does not assert stability for arbitrary finite-field lifts, arbitrary new partitions or unrestricted Boolean circuits.]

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
= 11. The remaining implications <outlook>
A polynomial-time SAT decider with its answer reversed would separate short Resolution refutations from satisfiable formulas. A lower bound for deterministic separation would therefore imply P ≠ NP. The results here isolate three different proof obligations.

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
#panel[The unconditional lower bounds concern specified encodings, proof systems and ways of representing information. They leave open the complexity of unrestricted Boolean decision and the IPS size of the corrected systems.]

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
We used Python 3.14 with assertions enabled. The checks use exact finite arithmetic except for numerical inequalities in the expander estimates. They do not constitute an independent proof of the asymptotic statements.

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
#foot[The experiments test finite identities and implementations. The quantitative hypothesis in §8 and the spectral comparison in Theorem 9.6 remain external inputs. No claim of formal verification is made.]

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
