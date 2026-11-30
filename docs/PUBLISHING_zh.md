# 发布指引（交接 → GitHub 开源产物）

本目录是一个**自包含、可直接推送 GitHub** 的仓库包：只含 Lean 核心库证明，
不需要 Mathlib，不依赖原迁移包中的上游仓库快照。

## 1. 包内容与原件映射

| 发布包文件 | 原交接包文件 | 说明 |
| --- | --- | --- |
| `A104320_FiniteStructure.lean` | `proofs/A104320_有限结构真证明.lean` | 逐字一致（已核对） |
| `A104320_SpecialCases.lean` | `proofs/A104320_特例与零件.lean` | 逐字一致 |
| `Warmup_SumOdds.lean` | `proofs/第一个证明.lean` | 逐字一致 |
| `attempts/Rejected_NaiveBoundary.lean` | `proofs/A104320_被打回尝试.lean` | 按设计编译失败 |
| `attempts/Rejected_Reduction.lean` | `proofs/A104320_归约尝试.lean` | 按设计编译失败 |
| `logs/finite_structure.log` | `proofs/A104320_有限结构_编译日志.log` | 公理审计输出 |
| `logs/naive_boundary_rejection.log` | `proofs/A104320_内核打回记录.log` | kernel 打回原文 |
| `logs/rejection_reduction.log` | `proofs/A104320_归约尝试_卡点日志.log` | 卡点原文 |
| `logs/statement_comparison.log` | `proofs/A104320_陈述比对.log` | 归一化比对 |
| `reference/upstream_104320.lean` | `formal-conjectures/FormalConjectures/OEIS/104320.lean` | 逐字副本，含原版权头 |
| `docs/delivery_notes_zh.md` | `proofs/A104320_交付说明.md` | 原文保留，加发布包注 |
| `docs/deadend_report_zh.md` | `proofs/A104320_deadend报告.md` | 原文保留，加发布包注 |

原 `proofs/A104320_编译日志.log` 为**空文件**（零警告零错误的证据），其结论已写入 README；
空日志不再单独收录。原迁移包的上游仓库全量快照（`formal-conjectures/`）与 MANIFEST.json
不随包发布：上游按 Apache-2.0 钉住 commit 引用即可（见 `reference/PROVENANCE.md`）。

## 2. 推送步骤

```bash
cd 开源发布包
git init
git add .
git commit -m "A104320: kernel-verified finite results, honest dead-end records"
# 在 GitHub 新建空仓库（建议名：a104320-lean-proofs），然后：
git remote add origin https://github.com/<你的用户名>/a104320-lean-proofs.git
git branch -M main
git push -u origin main
```

推送后 GitHub Actions（`.github/workflows/verify.yml`）会自动安装钉住工具链并复验三个通过文件。
首次 CI 绿了才算「可复现」闭环。

## 3. 发布前待办（需要人来做）

1. **本地或 CI 复验**：打包会话的本机命令行环境异常且未装 Lean，本轮**未做本地复跑**；
   验证状态依据是交接包内钉住 v4.33.1 的原始编译日志。推送后请以 CI 结果为准，
   或先在本机跑 `scripts/setup_windows.ps1` / `scripts/setup_unix.sh`。
2. **版权署名**：`NOTICE` 目前写 "The A104320 Lean Proofs Contributors"。
   如要以个人名义发布，把该行换成你的姓名/ID（LICENSE 附录的占位符同理，可选）。
3. **仓库名与描述**：建议 `a104320-lean-proofs`；
   描述可用 "Kernel-verified Lean 4 finite results toward OEIS A104320 (Sloane's ternary-zero conjecture); main conjecture remains open"。
4. **可选**：加 topics `lean4` `oeis` `formal-verification` `number-theory`。

## 4. 诚实性边界（务必保留）

- README 首屏声明**主猜想仍开放**，本仓库不含其证明——任何后续修改不得移除该声明。
- `attempts/` 的失败文件与 `logs/` 的打回日志是产物的一部分，不要"清理"掉。
- `digits3` ↔ Mathlib `Nat.digits` 等价是论证而非机器检查，README 已如实标注。
- 扩域扫描（n=16..100000，0 反例）为原会话记录转述，扫描脚本未随交接包保留；
  如要机器复现该扫描，需另行补写脚本（不阻塞本次发布）。
