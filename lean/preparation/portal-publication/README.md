# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Exact classification of the boundary family of greedy three-sumfree sequences

## Original statement

    Prove the following exact classification for every integer $d\ge3$. The least first-difference preperiod $k$, least positive first-difference period $p$, and value increment $m$ over one period are given by
    
    $$
    (k,p,m)=\begin{cases}
    (5,1,5)&d=3,\\
    (7,3,27)&d=4,\\
    (13,10,104)&d=5,\\
    (d+3,d,8d-3)&d\ge6.
    \end{cases}
    $$
    
    For the three small parameters, let $H_d$ and $B_d$ be the head and first block shown below.
    
    $$
    \begin{aligned}
    H_3&=\{1,2,5,6,7\}, & B_3&=\{11\}\\
    H_4&=\{1,3,7,8,9,10,15\}, & B_4&=\{29,35,36\}\\
    H_5&=\{1,4,9,10,11,12,13,19,37,45,46,72,79\}, & B_5&=\{80,81,114,115,116,123,149,150,158,176\}.
    \end{aligned}
    $$
    
    $$S_d=H_d\cup\bigcup_{j\ge0}(B_d+jm),\qquad d\in\{3,4,5\}.$$
    
    For the remaining parameters the full range is given by
    
    $$
    S_d=\{1,d-1,4d-1\}\cup[2d-1,3d-2]
    \cup\bigcup_{j\ge1}\bigl(j(8d-3)+[2d-2,3d-3]\bigr),\qquad d\ge6.
    $$
    
    For each onset $K\ge0$ and positive candidate period $P$,
    
    $$
    \bigl(\forall i\ge K,\ D_{i+P}=D_i\bigr)\quad\Longleftrightarrow\quad K\ge k\ \land\ p\mid P .
    $$
    
    Advancing by $p$ entries adds $m$ throughout the periodic tail.
    
    $$s_{i+p}=s_i+m\qquad (i\ge k).$$
    
    For every positive membership shift $q$, the following equivalence also holds.
    
    $$
    \bigl(\exists N\ge0,\ \forall n\ge N,\ n\in S_d\iff n+q\in S_d\bigr)
    \quad\Longleftrightarrow\quad m\mid q .
    $$

## Source or original work

    ElonSG posed the full-family follow-up in GitHub issue #37695, comment #7401184474, on 2026-12-04 at 04:24:13 UTC. Daan van Berkel and Wieb Bosma’s On t-sumfree sequences, arXiv:2609.16843v2, §1, pp. 1–3, gives the sequence and the original Conjecture 4. ElonSG’s subsequent Trureturing classification supplies the prior solution.

## Definitions and assumptions

    For each integer $d\ge3$, start with $s_0=1$, $s_1=d-1$ and $s_2=2d-1$. Scan successive integers greater than $s_2$. Accept a value exactly when it is unavailable as a sum $a+b+c$ of earlier accepted values $a<b<c$. Write $S_d$ for the full range and $s_0,s_1,\ldots$ for its increasing enumeration. Set $D_i=s_{i+1}-s_i$ for $i\ge0$. All index variables are nonnegative integers, and all interval endpoints are included.
