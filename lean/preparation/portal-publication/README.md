# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Critch–Morton Conjecture 9 on Open-Boundary Matrix Product State Recovery

## Original statement

    For every $N\ge 3$, does a generic translation-invariant open-boundary matrix product state on $N$ qubits with $D=d=2$ have the following property?
    
    The reduced density matrix on any one block of three consecutive sites determines the full state among all states in the model up to a unit phase. For each block of one or two consecutive sites, a nonzero state in the model has the same reduced density matrix on that block and is not a phase multiple of the original state. The competing state may depend on the block.

## Source or original work

    Andrew Critch and Jason Morton. Algebraic Geometry of Matrix Product States. SIGMA 10 (2014), 095. arXiv:1210.2812v4. DOI 10.3842/SIGMA.2014.095. Section 2, Conjecture 9 on printed and PDF p. 6, the first-three-qubit formula on p. 7, and Eq. (2) on p. 5 for the state model. The authors give the prefix case explicitly. The formal target quantifies over every block placement and takes 3 as the first length that contains a three-site block. The paper does not specify a precise genericity convention. The first posted version, arXiv:1210.2812v1 (10 October 2012), already states the three-site recovery and minimality conjecture in its open-boundary model.

## Definitions and assumptions

    Write $S_N$ for the actual image of the amplitudes $\psi_w=b_0^{\mathsf T}A_{w_1}\cdots A_{w_N}b_1$ with two fixed complex $2\times 2$ matrices and arbitrary complex boundary vectors. A block of $k$ sites has $p$ left and $q$ right exterior sites, where $p+k+q=N$. For words $u,v$ on the block, use the unnormalized partial trace
    
    $$Q_{p,k,q}(\psi)_{u,v}=\sum_{a\in\{0,1\}^p,\ b\in\{0,1\}^q}\psi_{aub}\overline{\psi_{avb}}.$$
    
    For each length, the formal target uses one nonzero real polynomial in the real and imaginary parts of the full amplitudes. Its nonvanishing locus in $S_N$ is nonempty, relatively open and dense in the Euclidean topology, consists of nonzero states, and serves all the stated blocks at that length. Phase equivalence means $\phi=z\psi$ for a complex scalar $z$ with $|z|=1$.
