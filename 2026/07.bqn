#! /usr/bin/env bqn
⟨ToNums,ToNats,Split⟩←•Import "../bqn-libs/strings.bqn"
in←•FLines "07.in"
locs←(⊑' '⊸Split)¨ in

types←{∨´"is at"⊸⍷𝕩?"is at";∨´"from"⊸⍷𝕩?"from";"between"}¨ in
P1←{
  memo←•HashMap˜⟨⟩
  Locate←{𝕊 𝕩:
    memo.Has 𝕩 ? memo.Get 𝕩 ;
    idx←/𝕩⊸≡¨locs
    t←idx⊑types
    ins←idx⊑in
    l←{
      𝕊 "is at": ToNums ins;
      𝕊 "from": (ToNums ins) + Locate ⊑⌽' ' Split ins;
      𝕊 "between": 0.5×+´ Locate¨ (0‿2)⊏ ⌽ ' ' Split ins
    } t
    𝕩 memo.Set l
    l
  }
  Locate 𝕩
}


P1 "SHOVEL"

