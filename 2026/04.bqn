#! /usr/bin/env bqn
i←•FLines ≠◶"04.in"‿⊑ •args
S←{
  idx←(1+↕∘≠)𝕩
  ⊑1+/∧´¨(⊣`⊸≡(∊⟜"roygbv")⊸/)⚇1 idx {<˘⍉↑‿𝕨 ⥊ 𝕩}¨ <𝕩
}

•Show +´S¨ i # Part 1
•Show S ∾i # Part 2 (slow!)

