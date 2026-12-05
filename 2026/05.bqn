# helpers
Digits←{
  𝕊0:⟨0⟩;
  𝕊𝕩:10{𝕩=0?↕0;(𝕊⌊𝕩÷𝕗)∾𝕗|𝕩}𝕩;
  𝕊⁼𝕩:10⊸×⊸+˜´⌽𝕩
}
_fix←{𝔽∘⊢⍟≢⟜𝔽_𝕣∘⊢⍟≢⟜𝔽𝕩}

# operator definition
_Mul←{𝕗×𝕩}
_Div←{⌊𝕩÷𝕗}
Bksp←⌊÷⟜10
_Repl_←{from _𝕣_ to 𝕩:
  Digits⁼ (to×˜¬m)+d×m←from≠d←Digits 𝕩
}
_App←{∾⟜𝕗⌾Digits 𝕩}
Oct←{𝕊0:0;Digits⁼ 8{𝕩=0?↕0;(𝕊⌊𝕩÷𝕗)∾𝕗|𝕩}𝕩}

# input functions
fs←⟨9 _Mul, Bksp, 1 _Repl_ 9, 9 _App, 0 _Repl_ 6, 8 _Mul, 2 _App, 3 _Div, Oct⟩

Push←{⍷𝕩∾∾{fs {𝕎𝕩}¨𝕩}¨𝕩}
•Show +´Push⍟3 <0 # Part 1
Push2←{⍷𝕩∾∾{(4≥≠∘Digits¨)⊸/ fs {𝕎𝕩}¨𝕩}¨𝕩}
•Show +´Push2 _fix <0 # Part 2

