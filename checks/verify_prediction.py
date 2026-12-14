"""Exact tests of the finite identities in Section 11. No third-party packages."""
from collections import Counter
from itertools import combinations, product, permutations
from math import comb, exp, gcd, log
from random import Random
from verify_extensions import colorable

rng = Random(110417)


def majority(h, x, y):
    return 1 if h + x + y > 0 else -1


def mask(u, v, bit):
    return (-1)**((u & v).bit_count()+bit)


def shifts_and_votes():
    tested = 0
    for t in range(1, 7):
        for u,v in product(range(1<<t),repeat=2):
            if u.bit_count()+v.bit_count()!=t:
                continue
            for h in (-1,1):
                flags = Counter()
                for j in range(t):
                    v1 = ((v<<j) | (v>>(t-j))) % (1<<t)
                    for b,c in product((0,1),repeat=2):
                        x,y = mask(u,v1,b),mask(v,u,c)
                        flags[x,y] += 1
                assert len(flags)==4 and set(flags.values())=={t}
                assert sum(n for (x,y),n in flags.items() if majority(h,x,y)==h)==3*t
                assert sum(n for (x,y),n in flags.items() if majority(h,x,y)==x)==3*t
                tested += 1
    pred = 0
    for h in (-1,1):
        pairs = list(product((-1,1),repeat=2))*3
        for votes in product((-1,1),repeat=len(pairs)):
            hits = sum(predicted==majority(h,x,y) for predicted,(x,y) in zip(votes,pairs))
            tie_sum = sum(p for p,(x,y) in zip(votes,pairs) if x!=y)
            assert 2*hits <= 18+h*tie_sum
            if hits>9:
                assert h*sum(votes)>0 and h*tie_sum>0
            pred += 1
    print(f"Lists: {tested:,} shifts-and-flags experiments. Tie decoding: {pred:,} vote patterns.")


def tagged_graph(h, bits, flags):
    # For the tiny instance H=K4 or K4 minus one edge use the exact test
    # W = NOT (all six edges present). Separately check this test by enumeration.
    edges = list(combinations(range(4),2))
    assert any(all(not b or col[i]!=col[j] for b,(i,j) in zip(h,edges))
               for col in product(range(3), repeat=4)) == (not all(h))
    graph=[]
    def vertex(*neighbors):
        x=len(graph)
        graph.append(set(neighbors))
        for v in neighbors:
            graph[v].add(x)
        return x
    def edge(x,y):
        graph[x].add(y)
        graph[y].add(x)
    f,t,d=vertex(),vertex(0),vertex(0,1)
    tags=[vertex(f,t) for _ in range(5)]
    def tag(x,code):
        for j,v in enumerate(tags):
            if (code>>j)&1:
                edge(x,v)
    neg={f:t, t:f}
    def wire():
        x=vertex(d)
        y=vertex(d,x)
        neg[x],neg[y]=y,x
        return x
    def pin(value,code):
        x=wire()
        tag(x,code)
        edge(x,f if value else t)
        return x
    def nae(x,y,z):
        a=vertex(x)
        b=vertex(y,a)
        vertex(z,a,b)
    def clause(x,y,z):
        s=wire()
        nae(x,y,s)
        nae(neg[s],z,f)
    def gate(x,y,fn):
        z=wire()
        for i,j in product((0,1),repeat=2):
            clause(neg[x] if i else x,neg[y] if j else y,z if fn(i,j) else neg[z])
        return z
    def mask_wire(which):
        values=[]
        for j,bit in enumerate(bits[which]):
            x=wire()
            a,b=vertex(x,d),vertex(d,f)
            if bit:
                edge(a,b)
            tag(a,8*which+2*j+1)
            tag(b,8*which+2*j+2)
            values.append(x)
        for triple in combinations(values,3):
            clause(*triple)
            clause(*(neg[x] for x in triple))
        a,b,c,e=values
        z=gate(gate(a,b,int.__and__),gate(c,e,int.__and__),int.__xor__)
        return neg[gate(z,pin(flags[which],17+which),int.__xor__)]
    x,y=map(mask_wire,range(2))
    all_edges=t
    for j,b in enumerate(h):
        all_edges=gate(all_edges,pin(b,19+j),int.__and__)
    w=neg[all_edges]
    # Majority holds iff each two-element subset contains a true input.
    for a,b in combinations((w,x,y),2):
        clause(a,b,f)
    perm=list(range(len(graph)))
    sub=perm[8:]
    rng.shuffle(sub)
    perm[8:]=sub
    randomized=[set() for _ in graph]
    for j,row in enumerate(graph):
        randomized[perm[j]]={perm[v] for v in row}
    roles={}
    for j in sub:
        code=sum(1<<i for i,a in enumerate(tags) if a in randomized[j])
        if code:
            assert code not in roles
            roles[code]=j
    assert len(roles)==24
    for i in range(2):
        for j,bit in enumerate(bits[i]):
            a,b=roles[8*i+2*j+1],roles[8*i+2*j+2]
            assert (a in randomized[b])==bit
    assert [int(f in randomized[roles[17+j]]) for j in range(8)]==list(flags)+list(h)
    return randomized


def coloring():
    tested=0
    for last in (0,1):
        h=(1,)*5+(last,)
        for a,b in [((1,1,0,0),(0,1,1,0)),((1,0,1,0),(0,0,1,1))]:
            for flags in product((0,1),repeat=2):
                g=tagged_graph(h,[a,b],flags)
                signs=[(-1)**(f+s[0]*s[1]+s[2]*s[3]) for f,s in zip(flags,(a,b))]
                assert colorable(g)==(majority(1-2*last,*signs)>0)
                tested+=1
    print(f"Tagged coloring: {tested} complete test graphs of {len(g)} vertices, both underlying answers.")


def coupling():
    # Four positions per pair. Count pairs with first endpoints in different
    # halves and second endpoints in the same half, using disjoint edge sets.
    def private(a,b,c,d):
        return ((a<4)!=(b<4)) and ((c<4)==(d<4))
    def count(perm):
        return int(private(*perm[:4]))+int(private(*perm[4:]))
    hist=Counter()
    conditioned=Counter()
    forced=Counter()
    target=(0,4,1,2)
    for p in permutations(range(8)):
        d=count(p)
        hist[d]+=1
        if private(*p[:4]):
            conditioned[d]+=1
        a=list(p)
        for j,v in enumerate(target):
            i=a.index(v)
            a[i],a[j]=a[j],a[i]
        assert count(a)<=d+5
        forced[tuple(a)]+=1
    assert len(forced)==24 and len(set(forced.values()))==1
    total=sum(hist.values())
    for d,z in hist.items():
        assert d*z==2*conditioned[d]
    mu=sum(k*v for k,v in hist.items())/total
    assert sum(v*2**(-k) for k,v in hist.items())/total<=exp(-31*mu/160)
    assert 2**(1/16)*15/16<1 and 1/128-4/(2048*log(2))>1/256
    print(f"Size-bias identity and switching: {total:,} permutations, {len(forced)} equiprobable completions.")



def rank(a):
    # Integer row operations, avoiding floating-point decisions about zeros.
    a=[row[:] for row in a]
    i=0
    for j in range(len(a[0])):
        pivot=next((k for k in range(i,len(a)) if a[k][j]),None)
        if pivot is None:
            continue
        a[i],a[pivot]=a[pivot],a[i]
        for k in range(i+1,len(a)):
            if a[k][j]:
                a[k]=[a[i][j]*b-a[k][j]*v for b,v in zip(a[k],a[i])]
                factor=gcd(*a[k])
                if factor>1:
                    a[k]=[v//factor for v in a[k]]
        i+=1
    return i


def overlaps():
    cases=blocks=0
    for t in (2,3,4,5):
        r=1<<t
        for _ in range(48):
            shared=rng.randrange(1<<(2*t))&rng.randrange(1<<(2*t))
            side=rng.randrange(1<<(2*t))
            aa=side|shared
            bb=(side^((1<<(2*t))-1))|shared
            f,g=({j&mask:rng.randint(-5,5) for j in range(r*r)} for mask in (aa,bb))
            z=[[f[(x*r+y)&aa]*g[(x*r+y)&bb] for y in range(r)] for x in range(r)]
            deficit=abs((side>>t).bit_count()-(side%(1<<t)).bit_count())
            cap=1<<(t-deficit+shared.bit_count())
            assert rank(z)<=cap
            for i in range(t+1):
                rows=[x for x in range(r) if x.bit_count()==i]
                cols=[x for x in range(r) if x.bit_count()==t-i]
                block=[[z[x][y] for y in cols] for x in rows]
                v=rank(block)
                dot=sum(z[x][y]*(-1)**((x&y).bit_count()) for x in rows for y in cols)
                assert v<=cap
                assert dot**2<=r*v*sum(x*x for row in block for x in row)
                blocks+=1
            cases+=1
    for T in range(1,32):
        for t in range(T+1):
            num=sum(comb(2*T-2*t,T-h) for h in range(2*t+1) if 0<=T-h<=2*T-2*t)
            assert 4**t*num <= (2*T+1)*comb(2*T,T)
    assert 2*160*16==5120
    print(f"Overlap rank: {cases} products, {blocks} weight blocks. Layer expectation through T=31.")


def disjoint_terms():
    # All perfect matchings of eight labeled vertices and all incident
    # slot choices for a fixed set of two vertices.
    def matching(points):
        if not points:
            yield ()
            return
        for i in range(1,len(points)):
            for rest in matching(points[1:i]+points[i+1:]):
                yield ((points[0],points[i]),)+rest
    checks=0
    for edges in matching(tuple(range(8))):
        hit=[i for i,(u,v) in enumerate(edges) if min(u,v)<2]
        assert len(hit)<=2
        for bits in product((0,1),repeat=4):
            a=tuple(bits[j] for j in hit)+(0,)*(2-len(hit))
            true=(-1)**(bits[0]*bits[1]+bits[2]*bits[3])
            values=[]
            for guess in product((0,1),repeat=2):
                b=list(bits)
                for i,j in enumerate(hit):
                    b[j]=guess[i]
                values.append((guess==a)*(-1)**(b[0]*b[1]+b[2]*b[3]))
            assert sum(values)==true and sum(map(abs,values))==1
            checks+=1
    print(f"Incident-edge representation: {checks:,} matching/input cases, exactly one active term.")


def contexts():
    # Two signed DNF branches for each stop. Some stops appear on several paths.
    # Enumerate the OR of sibling products, and test semantic context supports.
    checked=det=0
    for _ in range(120):
        tables=[[rng.randrange(2) for _ in range(8)] for _ in range(3)]
        choice=[rng.randrange(3) for _ in range(4)]
        flags=[rng.randrange(2) for _ in range(4)]
        for deterministic in (True,False):
            context=[[] for _ in range(3)]
            for x in range(32):
                local=[t[x&7] for t in tables]
                paths=[(x>>3)==j if deterministic else ((x>>j)&1)==flags[j]
                       for j in range(4)]
                truth=any(paths[j] and local[choice[j]] for j in range(4))
                for g in range(3):
                    context[g].append(any(paths[j] and choice[j]==g for j in range(4)))
                terms=[local[g]*context[g][x] for g in range(3)]
                assert any(terms)==truth
                if deterministic:
                    assert sum(terms)==truth
                    det+=1
                checked+=1
            for column in context:
                support={j for j in range(5) if any(column[x]!=column[x^(1<<j)] for x in range(32))}
                if deterministic:
                    assert support<={3,4}
    print(f"Context factorizations: {checked:,} evaluations, {det:,} with disjoint OR branches.")


def array_graph(x,y):
    # For side two, the two selector wires are simply opposite Boolean variables.
    g=[]
    def vertex(*vs):
        z=len(g)
        g.append(set(vs))
        for v in vs:
            g[v].add(z)
        return z
    f=vertex()
    j=vertex(f)
    d=vertex(f,j)
    def clone(v):
        a,b=vertex(v),vertex(v)
        g[a].add(b)
        g[b].add(a)
        return vertex(a,b)
    row0=vertex(d)
    row=[row0,vertex(d,row0)]
    col0=vertex(d)
    col=[col0,vertex(d,col0)]
    colmap=[]
    for i in range(2):
        opposite=col[1-i]
        v=vertex(opposite,j)
        vertex(opposite,v,f)
        colmap.append(v)
    for bits in (x,y):
        rows=[clone(a) for a in row]
        cols=[clone(b) for b in colmap]
        for i,u in enumerate(rows):
            for k,v in enumerate(cols):
                if not ((bits>>(2*i+k))&1):
                    g[u].add(v)
                    g[v].add(u)
    return g


def arrays():
    for x,y in product(range(16),repeat=2):
        assert colorable(array_graph(x,y))==bool(x&y)
    count=0
    for swaps in range(16):
        order=sorted(range(16),key=lambda x:(x.bit_count(),x))
        want=[[int((u & (15-v))==0) for v in order] for u in order]
        assert rank(want)==16
        for i,u in enumerate(order):
            for j,v in enumerate(order):
                x=(u&swaps)|((15-v)&(15-swaps))
                y=(u&(15-swaps))|((15-v)&swaps)
                assert want[i][j]==(not(x&y))
                if i>j:
                    assert not want[i][j]
        for modulus in range(3,21):
            p=next((z for z in (3,5,7,11,13,17,19) if modulus%z==0),2)
            # A one-sided predictor may replace a negative answer by a positive.
            out=[[int(x and rng.randrange(3)) for x in row] for row in want]
            z=[[1-2*int(bool(x))+modulus*rng.randrange(-7,8) for x in row] for row in out]
            def decode(b):
                if p==2:
                    assert b%2
                    return ((1-b)//2)%2
                return ((1-b)*pow(2,-1,p))%p
            decoded=[[decode(b) for b in row] for row in z]
            assert all(decoded[i][j]==int(bool(out[i][j])) for i,j in product(range(16),repeat=2))
            correct=sum(decoded[i][i] for i in range(16))
            assert rank(z)+1>=correct
            count+=1
    print(f"Two arrays: all 256 graph tests, all 16 orientations, {count} modular triangular tests.")




if __name__=="__main__":
    if not __debug__:
        raise SystemExit("Keep assertions enabled.")
    for check in (shifts_and_votes,coloring,coupling,overlaps,disjoint_terms,contexts,arrays):
        check()
