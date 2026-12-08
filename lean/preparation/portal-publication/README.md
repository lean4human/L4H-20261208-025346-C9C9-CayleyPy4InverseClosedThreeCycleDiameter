# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    CayleyPy-4 Conjecture 16 for inverse-closed consecutive 3-cycles in Schreier coset graphs

## Original statement

    Let $N$ and $L$ be integers with $N>3$ and $2\le L\le N$. Consider the Schreier coset graph $G$ of $S_N/(S_L\times S_{N-L})$ on binary words of length $N$ with exactly $L$ zeros and $N-L$ ones. One move applies the cycle $(i,i+1,i+2)$ or its inverse, for any zero-based index $0\le i\le N-3$. Thus the three entries $(a,b,c)$ in that window can become $(b,c,a)$ or $(c,a,b)$, with all other entries fixed.
    
    Let $v_0=0^L1^{N-L}$ be the central state and let $d_G(x,y)$ be the shortest number of moves from $x$ to $y$. Prove that
    $$
    \operatorname{ecc}_G(v_0)=\max_{y\in V(G)}d_G(v_0,y)
    =\operatorname{diam}(G)=\max_{x,y\in V(G)}d_G(x,y)
    =\left\lceil\frac{L(N-L)}{2}\right\rceil .
    $$

## Source or original work

    A. Chervov et al., CayleyPy-4: AI-Holography. Towards analogs of holographic string dualities for AI tasks. (Preliminary version), arXiv:2603.22195v1 (23 March 2026), DOI 10.48550/arXiv.2603.22195. §8.8, Conjecture 16, inverse-closed k = 3 clause (p. 74). See §8.1 (p. 55) for generators and §10.1 (p. 123) for eccentricity.

## Definitions and assumptions

    The generators use consecutive windows wholly inside the word, without wraparound. Including both directions makes the graph undirected. $S_0$ is the trivial group. The allowed range includes $L=N$, where the only word is $0^N$ and both distances are zero. The ceiling is encoded in Lean by natural number division as $(L(N-L)+1)/2$. The paper prints “from $L\ge 2$(?)” for this clause. The target uses $2\le L\le N$ together with the standing generator assumption $N>3$.
