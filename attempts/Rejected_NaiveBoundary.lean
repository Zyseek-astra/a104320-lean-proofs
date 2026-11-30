/-
Round 1（RED）：朴素边界读法「16 之前都没有零」的具体实例 a 5 = 0。
独立 Python 扫描已给出反例线索：a(5) = 1。此处交给 kernel 裁决。
-/

def digits3Aux : Nat → Nat → List Nat
  | 0, _ => []
  | f + 1, x => if x = 0 then [] else x % 3 :: digits3Aux f (x / 3)

def digits3 (n : Nat) : List Nat := digits3Aux n n

def a (n : Nat) : Nat := (digits3 (2 ^ n)).count 0

example : a 5 = 0 := by decide
