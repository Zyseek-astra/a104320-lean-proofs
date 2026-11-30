/-
正式交付（零警告目标）：所选路线中"可证有限部分"的真证明。
钉住 commit d0fda0934a9d758a213534fe0c14936c4386f777，条目 OEIS/104320.lean。
内容：
  [零件/有限结构] adm 谓词（深度 d 内三进制位全非零）及其_succ 分解；
  [零件/有限结构] 深度 1→2 的提升律真证明：容许后缀恰有 2 个容许提升（t=1,2），t=0 被拒
    （Saye 2022 递归树的最小心脏，此处为 kernel 检查的初等证明）；
  [卡点实例] n=143 > 15 但低 20 位窗无零：固定深度路线的具体障碍（kernel 检查）；
  [零件] 模 3 循环与 3 ∤ 2^n（沿用上一交付）；
  [特例] n=32,48,64 的抽查实例。
主猜想仍开放：本文件不含其证明，不含 sorry / native_decide / 自定义公理。
-/

def digits3Aux : Nat → Nat → List Nat
  | 0, _ => []
  | f + 1, x => if x = 0 then [] else x % 3 :: digits3Aux f (x / 3)

def digits3 (n : Nat) : List Nat := digits3Aux n n

def a (n : Nat) : Nat := (digits3 (2 ^ n)).count 0

/-- 深度 d 内（自低位起）三进制数字全非零 -/
def adm (d r : Nat) : Prop := ∀ i, i < d → (r / 3 ^ i) % 3 ≠ 0

theorem adm_succ (d r : Nat) : adm (d + 1) r ↔ adm d r ∧ (r / 3 ^ d) % 3 ≠ 0 := by
  constructor
  · intro h
    constructor
    · intro i hi
      exact h i (by omega)
    · exact h d (by omega)
  · intro h i hi
    have : i < d ∨ i = d := by omega
    cases this with
    | inl hlt => exact h.1 i hlt
    | inr heq => subst heq; exact h.2

/-- 提升律（深度 1→2）：r 为容许 1-后缀时，t=1,2 的提升容许、t=0 的提升不容许 -/
theorem lift_law_d1 (r : Nat) (hr : r < 3) (h : r % 3 ≠ 0) :
    adm 2 (r + 1 * 3) ∧ adm 2 (r + 2 * 3) ∧ ¬ adm 2 (r + 0 * 3) := by
  refine ⟨?_, ?_, ?_⟩
  · intro i hi
    cases i with
    | zero => omega
    | succ i =>
      cases i with
      | zero => omega
      | succ i => omega
  · intro i hi
    cases i with
    | zero => simp [Nat.add_mod]; omega
    | succ i =>
      cases i with
      | zero => omega
      | succ i => omega
  · intro hh
    have := hh 1 (by omega)
    omega

/-- 固定深度路线的具体障碍：n=143 > 15，但低 20 位三进制窗无零 -/
theorem obstruction_143 : (digits3 (2 ^ 143 % 3 ^ 20)).count 0 = 0 := by decide

theorem two_pow_mod_three (n : Nat) : 2 ^ n % 3 = 1 ∨ 2 ^ n % 3 = 2 := by
  induction n with
  | zero => exact Or.inl rfl
  | succ n ih =>
    rw [Nat.pow_succ, Nat.mul_mod]
    cases ih with
    | inl h => rw [h]; exact Or.inr rfl
    | inr h => rw [h]; exact Or.inl rfl

theorem three_not_dvd_two_pow (n : Nat) : ¬ 3 ∣ 2 ^ n := by
  intro h
  have hm : 2 ^ n % 3 = 0 := Nat.mod_eq_zero_of_dvd h
  cases two_pow_mod_three n with
  | inl h1 => omega
  | inr h2 => omega

theorem c32 : 15 < 32 → a 32 > 0 := by decide
theorem c48 : 15 < 48 → a 48 > 0 := by decide
theorem c64 : 15 < 64 → a 64 > 0 := by decide

#print axioms lift_law_d1
#print axioms obstruction_143
#print axioms three_not_dvd_two_pow
