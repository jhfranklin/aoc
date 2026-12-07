#! /usr/bin/env bqn
⟨ToNats,Split⟩←•Import "../bqn-libs/strings.bqn"
•FLines ≠◶"06.sample"‿⊑ •args
in←•FLines ≠◶"06.in"‿⊑ •args
manual←ToNats⚇1 '-'⊸Split¨ in

edges←⍉>∧∾{𝕊 l‿r: ∾⟜(⌽¨)(⊑l)∾¨r}¨manual
nodes←⍷⥊edges
edgecnt←+´˘nodes =⌜ ⊏edges
corners←nodes/˜edgecnt=2
unseen←nodes/˜nodes(¬∘∊)corners 

Step←{𝕊 unseen‿frontier:
  nextf←⍷(⊏⌽edges)/˜frontier∊˜⊏edges
  nextu←unseen/˜unseen ¬∘∊ nextf
  nextu‿nextf
}

•Show ⊑⊑ Step •_while_(1<≠∘⊑) unseen‿corners # Part 1

_DistTo←{tgt _𝕣 seen‿dist‿frontier:
  nextf←⍷(⊏⌽edges)/˜frontier∊˜⊏edges
  dist +↩ 1
  (⊑tgt∊nextf)‿dist‿nextf
}
ds←{1⊑ 2026 _DistTo •_while_ (0=⊑) 0‿0‿⟨𝕩⟩}¨1‿2‿3

PlusMD←{𝕨 +⚇∞‿1 (𝕩=+´∘|¨)⊸/ ⥊⋈⌜˜{𝕩-˜↕1+2×𝕩}𝕩}
candidates←∨(∊/⊣)´ ⟨47‿30,29‿59,56‿35⟩ PlusMD¨ ds
idsatmd←{ds⊸≡˘ ⍉1‿2‿3 {1⊑𝕨 _DistTo •_while_ (0=⊑) 0‿0‿⟨𝕩⟩}⌜𝕩}⊸/ {⍷(⊏⌽edges)/˜(⊏edges)∊𝕩}⍟(2×≠candidates)⟨2026⟩
distfromend←⌈´1+/1⊸</⁼⊐0.5×∧{1⊑2026 _DistTo •_while_ (0=⊑) 0‿0‿⟨𝕩⟩}¨idsatmd
•Show duo←distfromend⊸⊑¨  ⌽⊸⋈ candidates # Part 2: 2 possible answers...

