#! /usr/bin/env bqn
in←•ParseFloat¨•FLines ≠◶"01.in"‿⊑ •args
•Show ×´1⊏⍉3↑l←∨(/⁼∘⊐≍˘⍷) in # Part 1
•Show ×´1⊏⍉¯3↑l # Part 2
