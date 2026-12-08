#! /usr/bin/env bqn
⟨ToNats,Split⟩←•Import "../bqn-libs/strings.bqn"
i←•FLines ≠◶"08.in"‿⊑ •args
seed←1⊑' 'Split⊑i
start←⊑ToNats 1⊑i
len←⊑ToNats 2⊑i

F←{
  s←𝕩-≠seed
  n←⌈0.5×1-˜√1+8×s
  t←(0.5×1⊸+⊸×) n
  n+t-s
}

p1←F •_while_ (>⟜(≠seed))¨ start+↕len
•Show seed⊏˜p1-1 # Part 1

p2←F •_while_ (>⟜(≠seed))¨ 100000000000000+start+↕len
•Show seed⊏˜p2-1 # Part 2

