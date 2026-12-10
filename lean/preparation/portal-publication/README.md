# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Lee–Staecker Question 7.4 on single-point deletion in 1-reducible planar digital images

## Original statement

    Let $(X,c_u)$ be a finite digital image in $\mathbb{Z}^2$, with $u\in\{1,2\}$. Suppose it is 1-reducible. Must there be a point $p\in X$ such that $(X,c_u)$ and $(X\setminus\{p\},c_u)$ are 1-homotopy equivalent? Prove or disprove this universal statement for the two planar coordinate adjacencies.

## Source or original work

    Dae-Woong Lee and P. Christopher Staecker, Homotopy equivalence of digital pictures in ℤ², arXiv:2509.03023v2 (2025), Question 7.4, p. 19. Definitions 2.1–2.4 and Lemma 2.5, pp. 3–4, the definition of homotopy equivalence, p. 5, and the definition of reducibility, p. 18.

## Definitions and assumptions

    For points of $\mathbb{Z}^d$, the reflexive coordinate relation $c_v$ means that each corresponding coordinate differs by at most one and at most $v$ coordinates differ. On the plane $c_1$ is 4-adjacency and $c_2$ is 8-adjacency, both including equality. All subsets carry the induced adjacency. A digitally continuous map preserves adjacency. Two continuous maps are 1-homotopic if they are joined by a finite sequence of continuous maps whose consecutive values are adjacent at every point. Two digital images are 1-homotopy equivalent when there are continuous maps in both directions with both composites 1-homotopic to the respective identities. The 1-reducibility hypothesis means that there exists a finite coordinate-adjacency digital image $(Z,c_v)$ in some $\mathbb{Z}^d$ with $d,v\in\mathbb{N}$ and $|Z|<|X|$ that is 1-homotopy equivalent to $(X,c_u)$. The adjacency of the punctured image is inherited from $X$.
