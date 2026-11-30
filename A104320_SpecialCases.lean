/-
条目：google-deepmind/formal-conjectures @ d0fda0934a9d758a213534fe0c14936c4386f777
文件：FormalConjectures/OEIS/104320.lean（namespace OeisA104320）
主猜想（仍开放，本文件不证）：∀ n : ℕ, 15 < n → a n > 0
其中 a n = (Nat.digits 3 (2 ^ n)).count 0。

本文件只含三类中的后两类：
  [特例] 主猜想在 n = 16..24 的有限实例；零点实例 n ∈ {0,1,2,3,4,15}；边界反例扫描 a 5 > 0。
  [零件] 3 ∤ 2^n 及其模 3 循环引理（三进制末位非零的必要条件）。

说明：核心库无 Nat.digits（属 Mathlib）。digits3 以带燃料上界的结构递归按同一定义方程
重实现三进制展开（n ≠ 0 时 digits n = n % 3 :: digits (n / 3)，digits 0 = []），
kernel 可计算；与 Mathlib 定义的逐点等价留待人眼复核（见交付说明）。
验证工具链：leanprover/lean4:v4.33.1（与仓库 lean-toolchain 一致）。
-/

def digits3Aux : Nat → Nat → List Nat
  | 0, _ => []
  | f + 1, x => if x = 0 then [] else x % 3 :: digits3Aux f (x / 3)

def digits3 (n : Nat) : List Nat := digits3Aux n n

def a (n : Nat) : Nat := (digits3 (2 ^ n)).count 0

/-! ### [特例] 零点实例：与仓库 test 引理 a_0..a_4 及独立扫描一致 -/

theorem z0 : a 0 = 0 := by decide
theorem z1 : a 1 = 0 := by decide
theorem z2 : a 2 = 0 := by decide
theorem z3 : a 3 = 0 := by decide
theorem z4 : a 4 = 0 := by decide
theorem z15 : a 15 = 0 := by decide

/-! ### [特例] 边界反例扫描：「16 之前全为零」不成立，n = 5 即反例 -/

theorem p5 : a 5 > 0 := by decide

/-! ### [特例] 主猜想的有限实例 n = 16..24 -/

theorem c16 : 15 < 16 → a 16 > 0 := by decide
theorem c17 : 15 < 17 → a 17 > 0 := by decide
theorem c18 : 15 < 18 → a 18 > 0 := by decide
theorem c19 : 15 < 19 → a 19 > 0 := by decide
theorem c20 : 15 < 20 → a 20 > 0 := by decide
theorem c21 : 15 < 21 → a 21 > 0 := by decide
theorem c22 : 15 < 22 → a 22 > 0 := by decide
theorem c23 : 15 < 23 → a 23 > 0 := by decide
theorem c24 : 15 < 24 → a 24 > 0 := by decide

/-! ### [零件] 模 3 循环：2^n mod 3 ∈ {1, 2} -/

theorem two_pow_mod_three (n : Nat) : 2 ^ n % 3 = 1 ∨ 2 ^ n % 3 = 2 := by
  induction n with
  | zero => exact Or.inl rfl
  | succ n ih =>
    rw [Nat.pow_succ, Nat.mul_mod]
    cases ih with
    | inl h => rw [h]; exact Or.inr rfl
    | inr h => rw [h]; exact Or.inl rfl

/-! ### [零件] 3 不整除 2^n：三进制末位非零的数论必要条件 -/

theorem three_not_dvd_two_pow (n : Nat) : ¬ 3 ∣ 2 ^ n := by
  intro h
  have hm : 2 ^ n % 3 = 0 := Nat.mod_eq_zero_of_dvd h
  cases two_pow_mod_three n with
  | inl h1 => omega
  | inr h2 => omega
