# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    OEIS A193020 minus-four conjecture on distinct binary self-shuffles

## Original statement

    For a positive integer $n$, write its ordinary binary expansion as a word with no leading zeros. A self-shuffle interleaves two copies of that word, using every digit of both copies and preserving the order of the digits in each copy. Let $a(n)$ count the distinct resulting words, so that each word is counted once.
    
    Show that there is a natural number $K\ge 3$ such that every natural number $k\ge K$ satisfies
    
    $$a(2^k-4)=\frac{k(k-1)}{2}.$$

## Source or original work

    John W. Layman, OEIS A193020, revision 13. COMMENTS, second paragraph, second identity, “a(2^k-4)=k*(k-1)/2”, under the common caveat that k must exceed a certain lower bound.

## Definitions and assumptions

    The lower bound $K\ge 3$ ensures that every input $2^k-4$ is positive. The product $k(k-1)$ is even, so its quotient by $2$ is an integer.
