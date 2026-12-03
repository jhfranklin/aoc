#! /usr/bin/env bqn
g←'#'=>•FLines ≠◶"03.in"‿⊑ •args
t←/○⥊⟜(↕≢)g             # get location of trees
F←{𝕨 ≡ 𝕩 ? 0 ;          # if points 𝕨 and 𝕩 are the same then 0
  a‿b 𝕊 c‿d:            # 𝕨→(a,b), 𝕩→(c,d)
  n←(d-b)∾a-c           # n←(dy,-dx)
  y←𝕨+n                 # getting new candidate point y and...
  z←𝕩+n                 # z based on (dy,-dx) movement from 𝕨 and 𝕩
  ∧´∊⟜t y⋈z ? a⋈c ; 0   # checks y and z are in t. If so, return the rows of 𝕨 and 𝕩, else 0
}
s←0⊸≢¨⊸/ ⥊F⌜˜t          # generate row pairs for points that create a square
•Show 2÷˜+´=´¨s         # Part 1: counts cases where rows match. Square has 2 rows so ÷2
•Show 4÷˜≠s             # Part 2: just counts pairs for points that make a square. 4 corners so ÷4

