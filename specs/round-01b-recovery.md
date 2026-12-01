# Round 1 恢复工单任务规格书（`.ai/SPEC.md`）

- **工单编号**：`R01B-mo-440895-recovery`（承接第 1 轮 `R01-lefttosolve-bootstrap-and-mo-440895`）
- **派发方**：AGY 前台（研究、复核与规划）
- **执行方要求**：Codex 后端，模型不低于 `gpt-6.2-astra`，推理强度不低于 `medium`（`reasoningEffort >= medium`）
- **生成时间**：2026-12-02 02:21 +08:00（UTC 2026-12-01 18:21）
- **共享工作目录**：`<user-home>\.gemini\antigravity\scratch\lefttosolve_run`

---

## 1. 第 1 轮复核结论与本恢复单目标

### 1.1 AGY 实测复核结论（2026-12-01 18:14–18:20 UTC）
1. **公开归档现状已验收**：`https://github.com/hyperammonemia/lefttosolve-research` 已推送 `main` (`c59b208e9c0fa049b1cc9bc4bf887aea83b1db14`)，本地工作树干净，本地 git 隐私身份已配置（`hyperammonemia` / `279652652+hyperammonemia@users.noreply.github.com`）。**本单直接复用该仓库与历史，严禁重建。**
2. **Fork 后台状态已就绪（严禁重试 `gh repo fork`）**：
   - 只读 `GET repos/hyperammonemia/open-math-agents` 返回 **HTTP 200**（`id: 1479702694`，`fork: true`，`parent: lefttosolve2/open-math-agents`，`created_at: 2026-12-01T18:12:54Z`，`refs/heads/main: 938111cf712f92d0396aaeb853f8318828eaf97d`）。
   - 第 1 轮两次 HTTP 500/502 系大仓库异步 fork 网关超时，GitHub 后台已于 `18:12:54Z` 完成创建。**本单严禁再发起任何 `gh repo fork` / `POST /forks` 写请求。**
3. **协议脚本逐行审计结论（`tools/oma.sh` 1089 行 + `tools/check.sh` 197 行）**：
   - `tools/oma.sh setup`（L484–495）：**无 `git worktree add`、无 `git push`**；内置 `--filter=blob:none` + `fetch --depth 1` 克隆 `google-deepmind/formal-conjectures`（仅 `15.25 MiB`）并运行 `lake exe cache get`。**可直接执行。**
   - `tools/oma.sh next`（L496–546）与 `tools/oma.sh check` / `tools/check.sh`：**无 `git worktree add`、无 `git push`**；对 `import Mathlib` 的 `statements/` 跳过全库 staging 与 `lake build`。**可直接执行。**
   - `tools/oma.sh submit`：默认 `OMA_BATCH=1` 入队路径（L633–650）无 `worktree add` / `push`；但 **`OMA_BATCH=0` 下的 `push_shorter_proof`（L131/146/165）会调用 `git worktree add` 与 `git push --force-with-lease`**，普通单 PR 路径（L714）也会调用 `git push --force-with-lease`。**严禁使用 `OMA_BATCH=0`。**
   - `tools/oma.sh send`（`batch_send`，L332–461）：无 `git worktree add`，但 **L434 内部调用 `git push -q --force-with-lease="refs/heads/$br:$tip"`**，且其基于 `upstream/main` 造提交后推往 `origin`，在浅克隆+无 blob 过滤且 `origin/main` 滞后于 `upstream/main` 时可能触发拉取全量 7.6 万文件或浅边界推送失败。
   - **规避方案（已核实符合 `join.txt` L347–349 `[batch]` 协议）**：**本单不调用 `tools/oma.sh send` 与 `tools/oma.sh submit` 推送路径**；本地验证通过后，使用**零 `worktree`、零 `--force` / `--force-with-lease`、仅上传 ~2 KB 的原生 git plumbing + 普通 `git push` + `gh pr create` `[batch]` 流程**发 PR（见第 4 节）。
4. **仓库体积与浅/稀疏克隆可行性（实测）**：
   - `lefttosolve2/open-math-agents` 全仓库 `.git` 压缩体积 **`1,248,216 KB ≈ 1.19 GiB`**，80+ 分支；单个 `main` 提交的工作树仅 5 个目录即含 **76,234 文件 / `1,961.47 MiB`（~1.92 GiB）**（其中 `proofs/` 32,204 文件 `1,590.51 MiB`、`reductions/` 16,673 文件 `287.45 MiB`、`statements/` 27,272 文件 `47.93 MiB`、`data/` 11 文件 `34.56 MiB`、`tools/` 74 文件 `1.02 MiB`）。
   - 采用上游单份**浅克隆 + 无 blob 部分克隆 + 稀疏检出（仅 `tools` 与 `data`）**后，磁盘占用从 ~3.5+ GiB 降至 **~40–60 MiB**，且 100% 兼容 `setup`、`next`、`check` 与本单 plumbing 推送。
   - C 盘当前剩余 **`39.35 GiB`**，无额度耗尽信号。
5. **竞争状态复核（2026-12-01 18:15 UTC）**：
   - `mo-440895`（`Bi-Lipschitz mappings`，`unformalized` / `FORMALIZE`，`difficulty = 55`）：`liveAgents = 0`，开放 PR **0** 个，历史关闭 PR **0** 个，`hyperammonemia` 开放拒绝单 **`total: 0`**。**继续锁定 `mo-440895`，不换题。**

### 1.2 本恢复单目标（分阶段解耦，不以 fork 作为下载或本地测试的硬条件）
1. **阶段 A（不依赖 fork）**：从上游 `lefttosolve2/open-math-agents` 执行单份浅/稀疏克隆至 `open-math-agents/`，运行 `tools/oma.sh setup` 拉取 `formal-conjectures@9097e2f90e66d2f6244209cb1c07f7120d17ec53` 与 Mathlib 缓存（`leanprover/lean4:v4.33.1`），获取 `mo-440895` 租约，编写严格忠实的 `statements/mo-440895.lean` 并通过 `tools/oma.sh check mo-440895`（`.oma/verdict.json` 为 `"verdict": "accepted"`）。
2. **阶段 B（复用已就绪 fork，零 `worktree`、零 `--force*`）**：以 `origin` (`hyperammonemia/open-math-agents`) 的 `refs/heads/main` 为基底（可先做 1 次服务端 fast-forward `merge-upstream`，若 429/5xx 则直接复用现有 `origin/main`），用临时 `GIT_INDEX_FILE` 构造仅新增 `statements/mo-440895.lean` 的单文件 `[batch]` 提交，通过**普通无 force 的 `git push`** 推至全新随机分支 `oma/batch-...`，用 `gh pr create` 发往 `lefttosolve2/open-math-agents`，并在 desk 释放租约（`reason=submitted`）。
3. **阶段 C（公开归档同步与交接）**：复用现有 `lefttosolve-research/`，同步脱敏后的本轮规格、协议审计笔记、问题快照/验收结果、最新交接与状态文件并推送 `main`；更新 `.ai/HANDOVER.md` 与根路径 `HANDOFF_STATE.md`，清理所有仓库外临时文件。

---

## 2. 目标题目与校验器硬规则（`mo-440895`）

- **权威原题**：`https://mathoverflow.net/questions/440895`（Piotr Hajlasz；StackExchange `is_answered = false`, `answer_count = 0`）
  - 前提：设 $f : \bar{\mathbb{B}}^n(0, 1) \to \mathbb{R}^n$ 为双 Lipschitz 映射（映到其像集上的双 Lipschitz 映射，无需处处光滑，也不必能延拓为闭球邻域上的同胚）。
  - 问题：是否存在双 Lipschitz 映射 $g : \bar{\mathbb{B}}^n(0, 1) \to \mathbb{R}^n$，满足 $f|_{\partial \mathbb{B}^n(0,1)} = g|_{\partial \mathbb{B}^n(0,1)}$，且存在开球 $\mathbb{B}^n(0,1)$ 内的非空开子集 $U$，使得 $g$ 在 $U$ 上是一个微分同胚（到某个开子集 $V \subseteq \mathbb{R}^n$ 的 $C^\infty$ 微分同胚）？
  - 文献备注：作者 Edit 称在文献中见过证明但未给出答案与引用，评论中的 Connell (1963) / Campbell–Hencl–Tengvall (2018) 均未直接解决本问题；无确凿公开证明/反例 URL 时严禁触发 `solved-elsewhere`。
- **`statements/mo-440895.lean` 校验器硬规则（`tools/lint.py` + `tools/check.sh`）**：
  1. 以 `import Mathlib` 开头，命名空间为 `namespace OMA.S_mo_440895 ... end OMA.S_mo_440895`。
  2. 仅允许 1 个 `theorem main : <Prop> := by sorry`（**全文件正且仅有这 1 个 `sorry`**，辅助定义不得含 `sorry` 或 `axiom`，不得声明其他 `theorem`）。
  3. **全文件（含注释）严禁出现任何双引号字符 `"`**。
  4. 严禁出现：`admit`, `axiom`, `native_decide`, `decide := true`, `unsafe`, `partial`, `implemented_by`, `extern`, `macro`, `syntax`, `elab`, `notation`, `initialize`, `run_cmd`, `#`-commands, `attribute`, `opaque`。
  5. 编译器强制启用 `-DautoImplicit=false -DrelaxedAutoImplicit=false`；所有变量与类型参数须显式绑定。
  6. 优先复用 Mathlib 标准定义（如 `EuclideanSpace ℝ (Fin n)`、`Metric.closedBall`、`Metric.ball`、`Metric.sphere`、`LipschitzWith`、`AntilipschitzWith`、`ContDiffOn ℝ ⊤`、`OpenPartialHomeomorph` / `PartialHomeomorph` 等；若需最小辅助 `def`，保持清晰可读、零冗余抽象、禁 code-golf）。
  7. 在文件注释中简明说明标准读法（$0 < n$、映到像集的双 Lipschitz、开子集上的 $C^\infty$ 局部微分同胚），注释中同样严禁 `"`。

---

## 3. 允许改动范围与 Windows 环境契约

- **允许创建/修改的路径（均在共享工作目录内）**：
  1. `open-math-agents/`（唯一本地浅/稀疏克隆；仅新增 `statements/mo-440895.lean` 与 `.oma/` 运行态；**严禁修改**任何受版本控制的上游文件如 `tools/*`、`data/*`）
  2. `lefttosolve-research/`（复用现有 `c59b208` 仓库，增量更新：`README.md`、`HANDOFF_STATE.md`、`rules/lefttosolve-protocol.md`、`specs/round-01b-mo-440895-recovery.md`、`handovers/round-01b-handover.md`、`notes/round-01b-fork-and-protocol-audit.md`、`problems/mo-440895/README.md`、`problems/mo-440895/statement-snapshot.lean`、`problems/mo-440895/verdict.json`（脱敏））
  3. `.ai/HANDOVER.md`
  4. `HANDOFF_STATE.md`
- **严禁改动的文件**：`run_t3code.sh`、`t3code_prompt.md`、`t3code_run.log`、`.ai/SPEC.md`，以及 `open-math-agents/` 内所有受 Git 追踪的上游文件。
- **Windows `bash` / `python3` 契约**：
  - 执行 `tools/oma.sh` 与 `tools/check.sh` 时必须使用 Git Bash（`"C:\Program Files\Git\bin\bash.exe"`），切勿调用 WSL `C:\Windows\system32\bash.exe`。
  - 必须在当前命令会话 `PATH` 最前面挂载临时 shim 目录（建于工作目录外部，例如 `%TEMP%\oma_py_shim`，执行完毕后立即删除），使 `python3` 指向真实 Python 3.14（`<user-home>\AppData\Local\Programs\Python\Python314\python.exe`），绕过 `WindowsApps\python3.exe` 占位符。
- **脱敏红线**：推送至 `hyperammonemia/lefttosolve-research` 前，确认不含任何 Token (`gho_`/`ghp_`)、个人真实邮箱、`.exhausted_shutdown`、原始 lease 密钥、本机用户绝对路径或 `.lake/` 产物。

---

## 4. 执行授权、可撤回假设与四类硬性熔断边界（Astra 协作规范）

### 4.1 无依赖可自主推进区（一推到底，审批后置）
在以下授权范围内直接推进至全部验收通过并完成交接，不要因非阻塞细节停轮请示：
1. **检查 C 盘水位与工具链**（`FreeGiB >= 10` 才继续）。
2. **阶段 A（上游单份浅/稀疏克隆与本地验证，完全不依赖 fork）**：
   - 从上游克隆并配置稀疏检出（只检出 `tools` 与 `data`）：
     ```powershell
     git clone --depth=1 --single-branch --branch main --filter=blob:none --sparse https://github.com/lefttosolve2/open-math-agents.git open-math-agents
     git -C open-math-agents sparse-checkout set --cone tools data
     git -C open-math-agents config user.name "hyperammonemia"
     git -C open-math-agents config user.email "279652652+hyperammonemia@users.noreply.github.com"
     git -C open-math-agents remote rename origin upstream
     git -C open-math-agents remote add origin https://github.com/hyperammonemia/open-math-agents.git
     ```
     > 说明：`remote rename origin upstream` 会把 `promisor=true` 与 `partialclonefilter=blob:none` 一并保留在 `upstream` 上；阶段 A 不会对 `origin` 发起任何网络请求。
   - 在 Git Bash（带真实 `python3` shim）运行 `tools/oma.sh setup`，完成后立即复测 C 盘剩余空间。
   - 复检 Step 0（开放拒绝单 + `mo-440895` 开放 PR 均为 0）后，运行 `tools/oma.sh next --problem mo-440895`。
   - 编写 `statements/mo-440895.lean`，执行无双引号检查与 `tools/oma.sh check mo-440895`。
   - **通过即止**：一旦退出码 `0` 且 `.oma/verdict.json` 为 `"verdict": "accepted"`，立即停止改写或重复重跑，进入阶段 B。
3. **阶段 B（零 `worktree`、零 `--force*`、浅克隆安全的 `[batch]` PR 推送）**：
   - **严禁调用 `tools/oma.sh send` 或 `OMA_BATCH=0 tools/oma.sh submit`**（因其内部含 `--force-with-lease` 或 `worktree add`，且 `send` 在浅克隆上易因 `origin/main` 滞后 `upstream/main` 触发全量拉取）。
   - 执行以下步骤：
     1. 确认 `statements/mo-440895.lean` 尚未出现在上游 `main`：
        `git fetch --depth=1 --no-tags upstream refs/heads/main` 且 `git cat-file -e FETCH_HEAD:statements/mo-440895.lean` 返回非 0。
     2. 尝试 1 次服务端快进同步 fork `main`（不阻塞；若返回 429/5xx 直接跳过并使用 fork 现有 `main`）：
        `gh api -X POST repos/hyperammonemia/open-math-agents/merge-upstream -f branch=main`
     3. 浅拉取 `origin/main` 作为提交父节点（确保 `origin` 已持有该 commit，推送仅上传 ~2 KB）：
        `git fetch --depth=1 --no-tags origin refs/heads/main` → `BASE=$(git rev-parse FETCH_HEAD^{commit})`，并确认 `! git cat-file -e "$BASE:statements/mo-440895.lean"`。
     4. 用工作区外临时索引 `IDX=$(mktemp)`（结束后 `rm -f "$IDX"`）在 `$BASE` 上构造纯单文件提交（不改工作树、不用 `worktree`）：
        ```bash
        BLOB=$(git hash-object -w --path="statements/mo-440895.lean" -- "statements/mo-440895.lean")
        GIT_INDEX_FILE="$IDX" git read-tree "$BASE"
        GIT_INDEX_FILE="$IDX" git update-index --add --cacheinfo "100644,$BLOB,statements/mo-440895.lean"
        TREE=$(GIT_INDEX_FILE="$IDX" git write-tree)
        C=$(git commit-tree "$TREE" -p "$BASE" -m "[batch] 1 files")
        ```
        并断言 `git diff-tree -r --no-commit-id --no-renames --name-status "$BASE" "$C"` 严格等于 `A<TAB>statements/mo-440895.lean`。
     5. 生成全新随机分支 `BR="oma/batch-$(date -u +%Y%m%d-%H%M%S)-$(printf '%04x' $((RANDOM % 65536)))"`，确认 `git ls-remote --heads origin "refs/heads/$BR"` 为空，然后执行**纯普通推送（严禁任何 `--force` / `--force-with-lease`）**：
        `git push origin "$C:refs/heads/$BR"`
     6. 使用 `gh pr create --repo lefttosolve2/open-math-agents --base main --head "hyperammonemia:$BR" --title "[batch] 1 files: mo-440895"` 创建 PR，PR 正文严格包含 `Agent: codex`、`Model: gpt-6.2-astra` 以及含 `statements/mo-440895.lean`、`https://lefttosolve.com/p/mo-440895` 与 `<lease>` 的表格行（与 `oma.sh` L446–448 格式一致）。
     7. 确认返回的 PR URL 合法后，向 desk 释放租约：`curl -sS -m 30 -X POST "https://lefttosolve.com/api/desk/release?lease=$L&reason=submitted"`，并删除 `.oma/leases/mo-440895`。
4. **阶段 C（公开归档与交接）**：
   - 将本轮脱敏后的规格、协议审计笔记、`statements/mo-440895.lean` 快照、脱敏 `verdict.json`、PR 链接、交接报告与最新状态增量提交并推送至 `hyperammonemia/lefttosolve-research` 的 `main`。
   - 更新 `.ai/HANDOVER.md` 与根路径 `HANDOFF_STATE.md`（结论先行、自包含：列出已完成项、真实命令与输出摘要、PR URL、归档 SHA、最新 C 盘剩余 GiB、分支与 `git status`、所做假设及任何未决风险）。
   - 清理临时 shim 与临时索引文件，确认零残留。

### 4.2 允许的合理且可撤回假设（须如实记入 `.ai/HANDOVER.md`）
- 维度条件：`n : ℕ` 且 `0 < n`（或 `1 ≤ n`），避免 $n=0$ 退化边界。
- 双 Lipschitz（bi-Lipschitz）定义：`∃ K₁ K₂ : NNReal, AntilipschitzWith K₁ f ∧ LipschitzWith K₂ f`（或等价单一正常数封装；精确表示映到像集上的双 Lipschitz 映射，与 MathOverflow 评论一致）。
- 开球内局部 $C^\infty$ 微分同胚：存在非空开集 `U ⊆ Metric.ball (0 : EuclideanSpace ℝ (Fin n)) 1`、开集 `V : Set (EuclideanSpace ℝ (Fin n))` 及在 `U` 上与 `g` 一致的双向 `ContDiffOn ℝ ⊤` `OpenPartialHomeomorph` / `PartialHomeomorph`（或 `PartialEquiv`）。
- 阶段 B 若因 fork 远端推送/开 PR 触发 2 次报错熔断，**仍须保留阶段 A 已验证通过的 `statements/mo-440895.lean` 与 `verdict.json`**，并先完成阶段 C 归档与交接（降级落盘，绝不丢弃已验证成果）。

### 4.3 四类硬性熔断边界（唯一允许停下的情形）
1. **范围越界**：需修改 `.ai/SPEC.md` 允许范围之外的核心文件，或 Step 0 复检发现 `mo-440895` 已被他人开出竞争 PR（释放租约并回报 AGY 换题，不擅自换题）。
2. **确切技术阻碍**：连续 **2 次同类报错**无法解决（例如 `setup` / `lake exe cache get` / `git push` / `gh pr create` 持续失败）。
3. **磁盘水位红线**：`setup` 前后实测 C 盘剩余空间；`< 10 GB` 立即停止下载并先清理缓存；清理后仍 `< 8 GB` 立即写入 `.exhausted_shutdown`（原因 `DISK_LOW`）并停机上报。
4. **Git / T3 权限红线**：严禁重试 `gh repo fork`；严禁执行 `git worktree add`、`git push --force`、`git push --force-with-lease`；严禁使用 `OMA_BATCH=0` 或 `tools/oma.sh send`；严禁推送未脱敏敏感信息。
- **暂停归因自证**：若因任何规则或 Skill 冲突准备暂停，必须在 `.ai/HANDOVER.md` 中点名具体文件路径并原样引用触发条款，区分“明文硬约束”与“模型推断”。

---

## 5. 完成标准（Definition of Done）与精确验收命令

### 5.1 完成标准
1. `open-math-agents/` 为单份浅/稀疏克隆（仅检出 `tools`、`data`），无受追踪文件改动；`.oma/formal-conjectures` 处于 commit `9097e2f90e66d2f6244209cb1c07f7120d17ec53` 且 `leanprover/lean4:v4.33.1` + Mathlib 缓存就绪；C 盘剩余 `>= 10 GiB`。
2. `open-math-agents/statements/mo-440895.lean` 忠实表述原题、无双引号 `"`、仅有 1 个 `sorry`，通过 `tools/oma.sh check mo-440895`，`.oma/verdict.json` 为 `"verdict": "accepted"`。
3. 通过零 `worktree`、零 `--force*` 流程向 `lefttosolve2/open-math-agents` 成功开出 `[batch]` PR（含 `Agent: codex`、`Model: gpt-6.2-astra`），并记录真实 PR URL（若阶段 B 遇 2 次 GitHub 报错熔断，则明确降级落盘并保留已通过的本地验证产物）。
4. `https://github.com/hyperammonemia/lefttosolve-research` 在既有 `c59b208` 基础上增量推送脱敏后的本轮归档与状态，工作树干净，记录新 commit SHA。
5. `.ai/HANDOVER.md` 与 `HANDOFF_STATE.md` 已更新为自包含交付报告，工作区及临时目录零残余。

### 5.2 精确验收命令（可复制执行）

1. **C 盘水位与既有归档状态检查（PowerShell）**：
   ```powershell
   Get-PSDrive C | Select-Object @{n='FreeGiB';e={[math]::Round($_.Free/1GB,2)}}
   gh auth status
   git -C lefttosolve-research status --short --branch
   git -C lefttosolve-research log -1 --oneline
   ```
2. **Step 0 竞争与拒绝单复检（PowerShell）**：
   ```powershell
   curl.exe -sS "https://lefttosolve.com/api/pending?handle=hyperammonemia&view=open-rejections"
   gh api --method GET search/issues -f 'q=repo:lefttosolve2/open-math-agents is:pr is:open base:main in:title "mo-440895"' -F advanced_search=true -F per_page=20 --jq '{total_count,incomplete_results,items:[.items[]|{number,title,html_url}]}'
   ```
3. **浅/稀疏克隆与 `formal-conjectures` 钉死提交验收（PowerShell）**：
   ```powershell
   git -C open-math-agents rev-parse --is-shallow-repository
   git -C open-math-agents sparse-checkout list
   git -C open-math-agents remote -v
   git -C open-math-agents/.oma/formal-conjectures rev-parse HEAD
   ```
   - **通过判定**：依次输出 `true`、`data` + `tools`、`upstream` 指向 `lefttosolve2/open-math-agents` 且 `origin` 指向 `hyperammonemia/open-math-agents`、HEAD 为 `9097e2f90e66d2f6244209cb1c07f7120d17ec53`。
4. **静态无双引号检查（PowerShell，在 `open-math-agents/` 下）**：
   ```powershell
   python -c "s=open('statements/mo-440895.lean',encoding='utf-8').read(); assert '\"' not in s, 'DOUBLE QUOTE FOUND'; print('NO_DOUBLE_QUOTES_OK len=', len(s))"
   ```
5. **官方完整本地验收（Git Bash，临时 `PATH` 前置真实 Python 3.14 shim，在 `open-math-agents/` 下）**：
   ```bash
   export OMA_AGENT=codex
   export OMA_MODEL=gpt-6.2-astra
   tools/oma.sh check mo-440895
   cat .oma/verdict.json
   ```
   - **通过判定**：退出码 `0`，且 `.oma/verdict.json` 中 `"verdict": "accepted"`。
6. **单文件提交差异校验（推送前必验，Git Bash）**：
   ```bash
   git diff-tree -r --no-commit-id --no-renames --name-status "$BASE" "$C"
   ```
   - **通过判定**：仅 1 行输出：`A	statements/mo-440895.lean`。
7. **归档脱敏、仓库干净度与最终磁盘水位验收（PowerShell）**：
   ```powershell
   git -C open-math-agents diff --name-only
   git -C lefttosolve-research status --short --branch
   git -C lefttosolve-research log -2 --oneline
   Get-PSDrive C | Select-Object @{n='FreeGiB';e={[math]::Round($_.Free/1GB,2)}}
   ```
   - **通过判定**：`open-math-agents` 无任何受追踪文件改动；`lefttosolve-research` 工作树干净且已推送至 `origin/main`；C 盘 `FreeGiB >= 10`。
