/-- 前 n 个正奇数之和 -/
def sumOdds : Nat → Nat
  | 0 => 0
  | n + 1 => sumOdds n + (n + n + 1)

/-- 烟雾测试：加法交换律 -/
theorem add_comm' (a b : Nat) : a + b = b + a := by
  induction a with
  | zero => rw [Nat.zero_add, Nat.add_zero]
  | succ n ih => rw [Nat.succ_add, Nat.add_succ, ih]

/-- 第一个正式目标：前 n 个正奇数之和等于 n 的平方 -/
theorem sumOdds_eq_square (n : Nat) : sumOdds n = n * n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    calc sumOdds (n + 1)
      _ = sumOdds n + (n + n + 1) := rfl
      _ = n * n + (n + n + 1) := by rw [ih]
      _ = (n + 1) * (n + 1) := by
        rw [Nat.succ_mul, Nat.mul_succ]
        ac_rfl
