#! /usr/bin/env bqn
in←⊑•FLines ≠◶"02.in"‿⊑ •args

Dist←+´·+⟜(6×0⊸=)6|·-˜´˘2↕"roygbv"⊐"r"⊸∾

•Show Dist in # Part 1
•Show Dist ∾so⥊¨˜+´˘in=⌜˜so←"rvbgyo" # Part 2

