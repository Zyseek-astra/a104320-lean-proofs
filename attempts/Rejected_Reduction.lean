/-
证明尝试（R1 轮）：路线 R1「固定深度低位窗 + 周期剩余类有限检查」。
陈述与仓库 OEIS/104320.lean 的 conjecture 同形（核心库渲染）。
策略：先对符号 n 断言低 20 位窗含零，再期望用前缀引理抬到全展开。
预期卡点：符号 n 上 decide 不可判定；且文献(Repunit 2026)已证固定深度路线不可能。
-/

def digits3Aux : Nat → Nat → List Nat
  | 0, _ => []
  | f + 1, x => if x = 0 then [] else x % 3 :: digits3Aux f (x / 3)

def digits3 (n : Nat) : List Nat := digits3Aux n n

def a (n : Nat) : Nat := (digits3 (2 ^ n)).count 0

theorem conjecture : ∀ n : Nat, 15 < n → a n > 0 := by
  intro n hn
  have h : (digits3 (2 ^ n % 3 ^ 20)).count 0 > 0 := by decide
  exact h
