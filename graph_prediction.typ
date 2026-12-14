#set document(title: "A Prediction Threshold for Graph 3-Colorability", author: "Anonymous",
  description: "Uniform prediction, overlapping variables and matrix rank",
  keywords: ("colorability", "Boolean complexity", "rank", "communication complexity"))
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
#let running() = "Decision and prediction"
#set page(paper: "a4", margin: (top: 22mm, bottom: 21mm, x: 24mm),
  header-ascent: 5mm, footer-descent: 5mm,
  header: context if counter(page).get().first() > 1 {
    set text(font: sans, size: 9pt, fill: muted)
    [Graph 3-colorability #h(1fr) #running() ]
    v(3pt)
    rule()
  },
  footer: context {
    rule()
    v(3pt)
    set text(font: sans, size: 8.8pt, fill: muted)
    [Anonymous  #h(6pt) / #h(6pt) Section 11 #h(1fr) #counter(page).display("1") #text(fill: muted)[ \/ #counter(page).final().first()]]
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
#smallcap[RESEARCH EXTRACT   /   DECISION AND PREDICTION   /   14 DECEMBER 2026]
#v(9pt)
#text(size:25.5pt,weight:"semibold")[Predicting graph 3-colorability\ with overlapping sets of inputs]
#v(6pt)
#rule()
#sub[The question]
A graph has $M=binom(n,2)$ possible edges. Suppose each term in a sum can combine two computations on different sets of edge bits. The computations may be arbitrarily expensive and may share variables. How many terms are needed for their sum to decide whether three colors suffice?

#box[Exact answers on every graph][
If the terms use $L$ balanced cuts and share at most $c M/L$ edge bits each, the required number of terms is
$ R>=2^(Omega(M/L)) $
for a sufficiently small absolute $c$ and $1<=L<=c M$. The proof covers sign values, sign residues at any modulus at least three, and a specified one-sided randomized error. Read §§11.14-11.16 with §§11.5-11.6.]

#sub[An example where output conventions matter]
Assume one factor misses a fixed quarter of all edge bits and the other misses the edges of a disjoint clique on $s$ vertices, meaning that its omitted edges are disjoint from the first omitted set. Both factors see every other edge. In the worst case over graphs the minimum numbers of products have the following orders.
#table(columns:(2.4fr,1fr),
 table.header(th[How the answer is read],th[Product count]),
 [Sum equals $+1$ or $-1$ exactly],[$2^(Theta(s^2))$],
 [Only the strict sign of a real sum matters],[$2^(Theta(s))$],
 [An OR combines Boolean products],[$2^(Theta(s))$])
Theorem 11.9 proves this difference for arbitrary shapes of the omitted edge sets.

#sub[Where P versus NP enters]
A different construction encodes an arbitrary graph in a list of related graphs. A polynomial-time rule gets exactly three quarters right. Exceeding this on every list in deterministic polynomial time is equivalent to P = NP. Sections 11.4-11.13 quantify what a predictor can achieve in restricted models.
#foot[The bounds leave the unrestricted decision problem open. This extract preserves the section, theorem and reference numbering of the full manuscript. The results are research claims awaiting independent review.]
#pagebreak()

#set par(leading:.68em,spacing:.84em)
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

== Sources and scope
#set text(size:11pt)
#refitem(60)[M. R. Garey, D. S. Johnson and L. Stockmeyer. #ext("https://doi.org/10.1016/0304-3975(76)90059-1")[Some simplified NP-complete graph problems]. Graph 3-colorability.]
#refitem(61)[L. A. Levin and R. Venkatesan. #ext("https://arxiv.org/abs/cs/0112001")[An Average Case NP-Complete Graph Coloring Problem]. Context for distributional completeness and the distinction from the indexed tests in §11.]
#refitem(62)[P. Ďuriš, J. Hromkovič, S. Jukna, M. Sauerhoff and G. Schnitger. #ext("https://doi.org/10.1016/j.ic.2004.05.002")[On multi-partition communication complexity]. Related rectangle models.]
#refitem(63)[P. Ivanisvili, O. Klein and R. Vershynin. #ext("https://arxiv.org/pdf/2310.13277#page=2")[Covering the hypercube, the uncertainty principle, and an interpolation formula]. Theorem 4 credits Linial and Radhakrishnan. Restricting other variables gives the support version.]
#refitem(64)[N. Alon, M. Kumar and B. L. Volk. #ext("https://arxiv.org/abs/1708.02037")[Unbalancing Sets and an Almost Quadratic Lower Bound for Syntactically Multilinear Arithmetic Circuits]. Prior use of simultaneous imbalance in rank arguments.]
#refitem(65)[S. Bova, F. Capelli, S. Mengel and F. Slivovsky. #ext("https://ijcai.org/proceedings/2016/147")[Knowledge Compilation Meets Communication Complexity]. IJCAI 2016. Balanced rectangle covers from circuits.]
#refitem(66)[A. de Colnet and S. Mengel. #ext("https://ijcai.org/proceedings/2020/0254.pdf")[Lower Bounds for Approximate Knowledge Compilation]. IJCAI 2020.]
#refitem(70)[R. Arratia and P. Baxendale. #ext("https://arxiv.org/abs/1306.0157")[Bounded size bias coupling]. Background on lower tails via bounded couplings.]
#refitem(71)[M. Göös and J. Suomela. #ext("https://theoryofcomputing.org/articles/v012a019/v012a019.pdf#page=19")[Locally Checkable Proofs in Distributed Computing]. Theorem 6.4 and §6.3 use set intersection on two square arrays for graph 3-colorability.]
#refitem(72)[J. Forster. A linear lower bound on the unbounded error probabilistic communication complexity. See H. Hatami, #ext("https://www.cs.mcgill.ca/~hatami/comp760-W2016/files/Lec8.pdf#page=2")[COMP 760, Lecture 8], §3, for the sign-rank theorem.]
#refitem(73)[#ext("https://www.cs.purdue.edu/homes/hmaji/teaching/Spring%202023/lectures/13.pdf#page=3")[Martingale difference sequences and the Azuma-Hoeffding inequality]. Purdue lecture notes.]
#sub[Reading this extract]
This is the complete graph argument in Section 11 of #emph[Certified Algorithm Discovery Under Finite Resource Bounds]. Numbering follows the manuscript. All logarithms are binary unless marked otherwise. The prediction experiment is indexed by an arbitrary graph. None of the proofs depends on an arithmetic circuit conjecture.
#foot[The results here are research claims. Independent review and a priority assessment remain open.]
