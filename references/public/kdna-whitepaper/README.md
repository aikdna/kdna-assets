# 《AIKDNA白皮书》 / AIKDNA Whitepaper (`v2.1.1` · `@aikdna/kdna-whitepaper` & `@aikdna/kdna-whitepaper-en`)

`@aikdna/kdna-whitepaper` (`zh-CN`) and `@aikdna/kdna-whitepaper-en` (`en`) are the canonical public `.kdna` editions of **AIKDNA Whitepaper (`《AIKDNA白皮书》`)** at **`v2.1.1`**, authored by **张零 (Zhang Ling / `actor:zhangling`)** and published under **Creative Commons Attribution 4.0 International (`CC-BY-4.0`)**.

`《AIKDNA白皮书》`（`v2.1.1`，同步提供原生中文版 `kdna-whitepaper-2.1.1.zh-CN.kdna` 与独立原生等义英文版 `kdna-whitepaper-2.1.1.en.kdna`）是由 **张零（`Zhang Ling` · `actor:zhangling`）** 独立署名并以 **`CC-BY-4.0`** 协议公开发布的官方示范判断文件（共 **40 题、5 个核心篇章、57 条语义关系、42 项示例、6 轮公开版本演进**）。作品从无限 Agent 时代为何以独立开放文件承载并持续进化人类的选择、品味与判断出发，阐述五分钟核心主干（北极星、后果主权与三区划分、普通人在场判断、工具语法税终结、按议题组织的原生进化容器与五类开放生态架构角色）、判断结构与混合语义图防“只给油门不给刹车”、现实纠偏与正面生长双引擎演进、离线本地密码保护，以及 `KDNA Reader`、`KDNA Work`、`KDNA Hub` 与生态自我检验。

---

## Coordinates / 作品坐标 (`v2.1.1`)

| Item / 项目 | Chinese Edition (`zh-CN`) | Native Equivalent English Edition (`en`) |
| --- | --- | --- |
| Catalog coordinate / 目录坐标 | `@aikdna/kdna-whitepaper` | `@aikdna/kdna-whitepaper-en` |
| Container asset ID / 资产标识 | `asset:kdna-whitepaper` | `asset:kdna-whitepaper` |
| Creator / 创建者 | `张零` (`actor:zhangling`) | `Zhang Ling` (`actor:zhangling`) |
| Publisher / 发布方 | AIKDNA (`https://aikdna.com`) | AIKDNA (`https://aikdna.com`) |
| Asset version / 资产版本 | `2.1.1` (`judgment_version: 2.1.1`) | `2.1.1` (`judgment_version: 2.1.1`) |
| Judgments & Chapters / 判题与篇章 | `40` structured judgments across `5` thematic sections (`#01–#08`, `#09–#15`, `#16–#23`, `#24–#34`, `#35–#40`), `57` relations, `42` examples, `6` revisions | `40` structured judgments across `5` thematic sections (`#01–#08`, `#09–#15`, `#16–#23`, `#24–#34`, `#35–#40`), `57` relations, `42` examples, `6` revisions |
| Artifact / 资产文件 | `kdna-whitepaper-2.1.1.zh-CN.kdna` (`4,254,169` bytes) | `kdna-whitepaper-2.1.1.en.kdna` (`4,329,432` bytes) |
| SHA-256 | `33f547847a699728c188c4a91bd1075e112cdcecb4d9761ab7a4ed55de84509b` | `03fca29bf303329f4ebb62a7a31d93d5fa01872cb712906afcffab58087fa686` |
| Sidecar / 校验文件 | `kdna-whitepaper-2.1.1.zh-CN.kdna.sha256` | `kdna-whitepaper-2.1.1.en.kdna.sha256` |
| Container checksums / 容器校验 | `checksums.json` (`kdna.checksums.document/2`, `verified_document_2`) | `checksums.json` (`kdna.checksums.document/2`, `verified_document_2`) |
| Protocol coordinate / 协议坐标 | Native container `0.6.0`; payload `kdna.payload.judgment` `0.5.1`; Core `kdna.core/0.8.2`; Canonical IR `kdna.canonical-ir/0.6.1`; Read `kdna.read/0.7.0-candidate` | Same exact `0.6.0` protocol tuple (`100%` structural isomorphism) |
| Access & License / 访问与许可 | `public` (permanently account-free) · `CC-BY-4.0` (`repository_license_applies: false`) | `public` (permanently account-free) · `CC-BY-4.0` (`repository_license_applies: false`) |

- **Tooling & offline graph / 公开 CLI 与仓库离线校验链:** Live public toolchain is `@aikdna/kdna-cli@0.47.7`, `@aikdna/kdna-core@0.37.16`, `@aikdna/kdna-read@0.13.10`, and `@aikdna/kdna-mcp-server@0.8.11`; the repository's self-contained offline test harness uses pinned vendored tarballs under `vendor/` (see `package.json`).

---

## Read & Download Locally / 本地阅读与按需消费方式

### 1. KDNA Reader for macOS & Release Staging

- **macOS Desktop App (`KDNA Reader`, Apple Silicon, Apple Notarized / 苹果公证桌面版):** [https://aikdna.com/en/downloads](https://aikdna.com/en/downloads) · [https://aikdna.com/zh/downloads](https://aikdna.com/zh/downloads) · GitHub Releases mirror & SHA-256: [`aikdna/kdna-reader-releases`](https://github.com/aikdna/kdna-reader-releases)
- **Repository Files (`v2.1.1`, account-free):**
  - Chinese `v2.1.1` (`zh-CN`): [`kdna-whitepaper-2.1.1.zh-CN.kdna`](./kdna-whitepaper-2.1.1.zh-CN.kdna) · [`kdna-whitepaper-2.1.1.zh-CN.kdna.sha256`](./kdna-whitepaper-2.1.1.zh-CN.kdna.sha256)
  - English `v2.1.1` (`en`): [`kdna-whitepaper-2.1.1.en.kdna`](./kdna-whitepaper-2.1.1.en.kdna) · [`kdna-whitepaper-2.1.1.en.kdna.sha256`](./kdna-whitepaper-2.1.1.en.kdna.sha256)
- **Direct CDN (`dl.aikdna.com`):** [`https://dl.aikdna.com/whitepaper/latest.json`](https://dl.aikdna.com/whitepaper/latest.json)
- **GitHub Release Tag (live):** [`kdna-whitepaper-2.1.1`](https://github.com/aikdna/kdna-assets/releases/tag/kdna-whitepaper-2.1.1) · **Zenodo Concept DOI:** [`10.5281/zenodo.24942588`](https://doi.org/10.5281/zenodo.24942588) (previous `kdna-whitepaper-2.1.0`, `1.0.2`, and `1.0.1` files remain preserved in this directory for explicit `kdna diff` inspection and version-pinned links).

`KDNA Reader` is permanently free without usage limits (`中文 / English` UI, `Light / Dark` mode, local password unlock, and lossless `.kdna` export): both built-in bilingual *AIKDNA Whitepaper* editions and any local public or password-protected `.kdna` file open offline completely without signing in. Optional free `AIKDNA ID` sign-in unlocks multi-tab side-by-side comparison only.

### 2. Official CLI (`@aikdna/kdna-cli` · macOS / Windows / Linux)

Always start with `--mode catalog --format human`, then read only the judgment IDs relevant to your question with `--format human` or `--compact` (never use `--mode whole_asset` to fetch judgment prose):

```sh
# Validate container integrity, checksums.json, and system checks (Chinese & English v2.1.1)
npx -y @aikdna/kdna-cli@0.47.7 validate references/public/kdna-whitepaper/kdna-whitepaper-2.1.1.zh-CN.kdna --system --format human
npx -y @aikdna/kdna-cli@0.47.7 validate references/public/kdna-whitepaper/kdna-whitepaper-2.1.1.en.kdna --system --format human

# Run read-only craft and mandatory-closure health diagnostics
npx -y @aikdna/kdna-cli@0.47.7 lint references/public/kdna-whitepaper/kdna-whitepaper-2.1.1.en.kdna --closure --allow-read --format human

# Step 1: Browse the 40-issue catalog (< 1.0s)
npx -y @aikdna/kdna-cli@0.47.7 read references/public/kdna-whitepaper/kdna-whitepaper-2.1.1.zh-CN.kdna --mode catalog --allow-read --format human
npx -y @aikdna/kdna-cli@0.47.7 read references/public/kdna-whitepaper/kdna-whitepaper-2.1.1.en.kdna --mode catalog --allow-read --format human

# Step 2: Selectively read specific judgments with mandatory closure intact
npx -y @aikdna/kdna-cli@0.47.7 read references/public/kdna-whitepaper/kdna-whitepaper-2.1.1.zh-CN.kdna \
  --mode exact_selection --judgment-id judgment:origins,judgment:work-itself --allow-read --format human
npx -y @aikdna/kdna-cli@0.47.7 read references/public/kdna-whitepaper/kdna-whitepaper-2.1.1.en.kdna \
  --mode exact_selection --judgment-id judgment:origins,judgment:work-itself --allow-read --format human

# Compare 2.1.0 -> 2.1.1 explicitly before upgrading
npx -y @aikdna/kdna-cli@0.47.7 diff \
  references/public/kdna-whitepaper/kdna-whitepaper-2.1.0.en.kdna \
  references/public/kdna-whitepaper/kdna-whitepaper-2.1.1.en.kdna \
  --format human
```

### 3. Offline Workspace Adapter (`kdna-assets`)

```sh
npm ci --offline --ignore-scripts --omit=optional --no-audit --no-fund
npm run audit
npm run audit:read
npm run read -- --id @aikdna/kdna-whitepaper --allow-read --mode catalog
npm run read -- --id @aikdna/kdna-whitepaper-en --allow-read --mode catalog
```

---

## Version Evolution (`1.0.0` → `1.0.1` → `1.0.2` → `2.0.0` → `2.1.0` → `2.1.1`)

Updating a judgment work is never a silent background overwrite (`judgment:version-upgrade-consent`):

- **What Changed in `2.1.1` (`2026-12-09` · Same-Spine Philosophical & Structural Deepening, 40/40 IDs 100% Preserved):**
  1. **Front-Door Manifesto & Worldview Deepening:** Reshaped `summary` into a crisp 3-sentence manifesto, sharpened `highest_question` around human choices, taste, and judgment, and added a 4th worldview declaration anchoring positive ontology, consequence sovereignty, and Day-1 imperfect human-agent co-evolution.
  2. **Three-Zone Split (`#03`), Ordinary-Person Entry (`#04`) & Real-World Example:** Upgraded `#03` to separate verifiable facts/blind spots, multi-optima irreversible-cost trade-offs (`tradeoff.accepted_cost` / `value_order`), and non-right/wrong subjective choices/taste (`preference` / `selection` / `feeling`); lowered the Day-1 barrier in `#04`; added illustrative `example:navigation-and-familiar-road` across `#03` and `#26`.
  3. **Spectrum Calibration (`#09`), Dual-Engine Evolution (`#26` ↔ `#33` / `#16`) & Issue-Indexed Container (`#07`, `#12`, `#34`):** Added `reason:meaning-of-judgment:spectrum` mapping Container `0.6.0` primitives; established reality-correction (`#26`) + positive-growth (`#16` / `#33`) dual-engine small-step versioning with `example:ordinary-taste-evolution`; reinforced the issue-indexed container vs. Markdown + Git contrast; upgraded 5 catalog titles (`#02`, `#05`, `#07`, `#12`, `#34`) and added 3 structural edges (`[complement] #26 -> #33`, `[support] #12 -> #33`, `[complement] #07 -> #33`, total 57 edges, closure `<= 8/40` clean).
  4. **Terminology Hygiene & Ecosystem Alignment (`#08`, `#35–#39`):** Retired legacy control-layer and academic phrasing while keeping `#08`'s ID (`judgment:control-plane-architecture`) unchanged, and aligned `#35–#39` with `KDNA Reader`, `KDNA Work`, `KDNA Hub`, and the native `draft-patch / proposal / kdna diff / activate` toolchain.
- **What Changed in `2.1.0` (`40` Structured Judgments Across `5` Sections):**
  1. **5-Minute Core Spine (`#01–#08`) & 40-Judgment Consolidation:** Consolidated `1.0.2` (45 judgments) into 40 non-overlapping judgments across five sections with 6 explicit conflict edges, 6 conditional exceptions, and a single connected graph.
  2. **Native Bilingual Parity & Container `checksums.json`:** Both `2.1.0` files remain preserved in this directory alongside `1.0.2` and `1.0.1` for explicit `kdna diff` comparison and version-pinned links.
- **What Changed in `1.0.2` (`2026-11-18`) & `1.0.1` (`2026-11-12`):** Language-neutral ASCII `method_roles`, five reading sections, and self-contained native bilingual editions.

---

## Technical Observation & Boundaries / 技术观测与协议边界

- Both `2.1.1` artifacts are admitted by the bound public Core (`status: accepted`, `reason: null`, `checksum_integrity: verified_document_2`) and disclosed by the bound public Read (`read_envelope` / `catalog_only` on catalog audit; `ready` on `exact_selection` and `whole_asset`) under explicit per-call local read permission.
- Public, local, and password-protected (`0.6.0`) `.kdna` reading and verification never require any online account. Read permission covers only the local call and checked bytes; it is not a transferable credential, remote delivery acknowledgment, or action authorization.
- Listings in [`index/current.json`](../../../index/current.json) record exact byte and protocol observations (`proof_limits` remain `not_evaluated` at the adapter layer). The root Apache-2.0 repository license does not apply to these assets; [`LICENSE`](./LICENSE) (`CC-BY-4.0`) governs the asset content and distribution.
