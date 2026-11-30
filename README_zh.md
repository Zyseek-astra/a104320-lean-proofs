# A104320 Lean 证明 · Sloane 三进制零猜想的有限结果

OEIS [A104320](https://oeis.org/A104320)（`2^n` 三进制表示中零的个数）相关**有限实例**与
**结构引理**的 Lean 4 机器检查证明，以及**如实保留的失败尝试记录**（含内核打回日志）。

> **状态：主猜想仍然开放。**
> 本仓库**不包含** Sloane 猜想 `∀ n > 15, a(n) > 0` 的证明，只包含内核验证通过的有限特例、
> 辅助引理，以及记录在案的死胡同。全程无 `sorry`、无 `native_decide`、无自定义公理。

- [English README](README.md)
- 钉住工具链：`leanprover/lean4:v4.33.1`（与上游 `lean-toolchain` 一致）
- 许可证：Apache-2.0
- CI：GitHub Actions 在每次推送时复验全部证明（`.github/workflows/verify.yml`）

## 猜想来源

[google-deepmind/formal-conjectures](https://github.com/google-deepmind/formal-conjectures)，
钉住 commit `d0fda0934a9d758a213534fe0c14936c4386f777`，
文件 `FormalConjectures/OEIS/104320.lean`（逐字摘录，完整文件见 `reference/`）：

```lean
def a (n : ℕ) : ℕ :=
  (Nat.digits 3 (2 ^ n)).count 0

/--
Conjecture from N. J. A. Sloane: $a(n) > 0$ for $n > 15$.
-/
@[category research open, AMS 11]
theorem conjecture : ∀ n : ℕ, 15 < n → a n > 0 := by
  sorry
```

## 本仓库真正证明了什么

全部证明**仅用 Lean 4 核心库**（不依赖 Mathlib）。核心库没有 `Nat.digits`，故按同一定义方程
重实现三进制展开 `digits3`（`digits 0 = []`；`n ≠ 0` 时 `digits n = n % 3 :: digits (n / 3)`），
采用带燃料上界的结构递归，保证内核 `decide` 可计算。与 Mathlib `Nat.digits 3` 的逐点等价
是定义方程层面的论证，**未经机器检查**，见下方「复核点」。

### `A104320_SpecialCases.lean`（内核验证，零警告）

- 零点实例 `z0 z1 z2 z3 z4 z15`：`n ∈ {0,1,2,3,4,15}` 时 `a n = 0`
- 边界反例 `p5 : a 5 > 0`：否定「16 之前全为零」的朴素读法
- 有限特例 `c16`…`c24`：与主猜想同形的 `15 < n → a n > 0`（n = 16..24）
- 零件 `two_pow_mod_three`：`2^n % 3 ∈ {1,2}`；`three_not_dvd_two_pow`：`¬ 3 ∣ 2^n`
  （只保证三进制末位非零，**不蕴含**主猜想）

### `A104320_FiniteStructure.lean`（内核验证，零警告）

- `adm` / `adm_succ`：容许后缀（低位三进制数字全非零）及其分解
- `lift_law_d1`：深度 1→2 提升律——每个容许 1-后缀恰有 2 个容许提升（t=1,2），t=0 被拒
  （Saye 2022 递归树的最小心脏）
- `obstruction_143`：n=143 > 15 但 `2^143` 低 20 位窗无零——固定深度路线的具体障碍
- 模 3 零件同上；特例抽查 `c32 c48 c64`

公理审计（`#print axioms`，见 `logs/finite_structure.log`）：

```
'lift_law_d1' depends on axioms: [propext, Quot.sound]
'obstruction_143' does not depend on any axioms
'three_not_dvd_two_pow' depends on axioms: [propext, Quot.sound]
```

`propext`、`Quot.sound` 为 Lean 标准公理；无 `sorryAx`、无 `Lean.ofReduceBool`。

### `Warmup_SumOdds.lean`

环境烟雾测试：前 n 个正奇数之和等于 n²。

## 失败尝试（有意保留）

`attempts/` 收录被内核打回的红方尝试及原始日志：

- `Rejected_NaiveBoundary.lean`：断言 `a 5 = 0`，内核 `decide` 裁决其为**假**（真反例）
- `Rejected_Reduction.lean`：R1 固定深度低位窗路线——符号 n 上 `decide` 不可判定、
  低窗命题与全展开命题类型不匹配（缺前缀引理）；且文献（Repunit 2026）已证固定深度路线不可能

这些文件**按设计不能编译通过**，CI 不编译它们。

## 背景与已知结果

| 结果 | 来源 |
| --- | --- |
| 两猜想（no-0 与 no-2）验证至 n ≤ 2·3^45 ≈ 5.9×10^21；周期 T_d = 2·3^{d-1}；提升律 | R. I. Saye 2022, [arXiv:2202.13256](https://arxiv.org/abs/2202.13256) |
| 深度 d 容许剩余类比例 (2/3)^d；容许后缀树永不终止 ⇒ 不存在固定有限深度证明路线 | Repunit Coordinates 2026, [arXiv:2610.03789](https://arxiv.org/abs/2610.03789) |
| 3-adic / Cantor 集交集框架 | J. C. Lagarias 2009, JLMS 79:562–588, [arXiv:math/0512006](https://arxiv.org/abs/math/0512006) |
| 数字频率近均匀（n ≤ 10^6，统计而非证明） | C. Roettger 2025, [arXiv:2511.03861](https://arxiv.org/abs/2511.03861) |
| 例外集猜想为 {0,1,2,3,4,15} | OEIS [A102483](https://oeis.org/A102483) |

交接报告中另引（本包未逐条独立复核）：Abram & Lagarias 2014；Dimitrov & Howe 2021/2025；
Dupuy & Weirich 2016。

原工作会话的独立 Python 扫描覆盖 n = 16..100000，**0 反例**（42 个低窗幸存者经全展开复核）。
扫描脚本未随交接包保留，结果按 `docs/deadend_report_zh.md` 记录转述。

## 复现

一键脚本（安装 elan + Lean 4.33.1 后编译主证明文件）：

```bash
# macOS / Linux
bash scripts/setup_unix.sh

# Windows（PowerShell）
powershell -ExecutionPolicy Bypass -File scripts/setup_windows.ps1
```

手动复验任一通过文件（仓库根目录下）：

```bash
lean A104320_FiniteStructure.lean    # 退出码 0、无警告
lean A104320_SpecialCases.lean
lean Warmup_SumOdds.lean
```

成功判据：退出码 0、零警告，`#print axioms` 不含 `sorryAx` / `Lean.ofReduceBool`。

提示：不要把仓库放在网盘同步目录或不支持符号链接的文件系统上；GitHub 下载慢可挂代理或镜像，
但工具链必须钉住 v4.33.1。

## 复核点（留给人眼）

1. `digits3` 与 Mathlib `Nat.digits 3` 的逐点等价（定义方程已对齐，机器等价未建）。
2. 特例范围 n = 16..24 加抽查 32/48/64；扩范围只需追加 `decide` 引理。
3. `3 ∤ 2^n` 只保证末位非零，不构成主猜想的证明路径。

## 目录结构

```
A104320_FiniteStructure.lean   已验证：提升律、障碍实例、模 3 零件、抽查
A104320_SpecialCases.lean      已验证：n=16..24 特例、零点实例、边界扫描
Warmup_SumOdds.lean            已验证：热身定理
attempts/                      被内核打回的尝试（按设计不可编译）
logs/                          原始编译 / 打回 / 陈述比对日志
reference/                     上游条目逐字副本 + 钉住 commit 信息
docs/                          交接报告（中文，AI 生成）
scripts/                       一键安装与复验脚本
.github/workflows/verify.yml   CI：推送时复验全部通过文件
```

## 归属与许可

- 猜想陈述与序列定义引自
  [google-deepmind/formal-conjectures](https://github.com/google-deepmind/formal-conjectures)
  （Apache-2.0），commit `d0fda0934a9d758a213534fe0c14936c4386f777`；
  条目文件逐字保留于 `reference/`，含原版权头。
- 本仓库证明文件、日志与报告由 **AI 在形式化工作会话中生成**，以 Apache-2.0 发布
  （见 `LICENSE` 与 `NOTICE`）。
- 本项目与 Google DeepMind 及 Formal Conjectures 作者无隶属关系。
