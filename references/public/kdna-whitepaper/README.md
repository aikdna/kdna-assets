# 《AIKDNA白皮书》 / AIKDNA Whitepaper (`v2.2.2` · `@aikdna/kdna-whitepaper` & `@aikdna/kdna-whitepaper-en`)

`@aikdna/kdna-whitepaper` (`zh-CN`) and `@aikdna/kdna-whitepaper-en` (`en`) are the canonical public `.kdna` editions of **AIKDNA Whitepaper (`《AIKDNA白皮书》`)** at **`v2.2.2`**, authored by **张零 (Zhang Ling / `actor:zhangling`)** and published under **Creative Commons Attribution 4.0 International (`CC-BY-4.0`)**.

`《AIKDNA白皮书》`（`v2.2.2`，同步提供原生中文版 `kdna-whitepaper-2.2.2.zh-CN.kdna` 与独立原生等义英文版 `kdna-whitepaper-2.2.2.en.kdna`）是由 **张零（`Zhang Ling` · `actor:zhangling`）** 独立署名并以 **`CC-BY-4.0`** 协议公开发布的官方示范判断文件（共 **44 题、5 个核心篇章、68 条语义关系、7 组显式冲突刹车、6 项条件例外、42 项示例、10 轮公开版本演进**）。作品从无限 Agent 时代为何以独立开放文件承载并持续锻造人类的选择、品味与判断出发，阐明 `.kdna` 如何与 Markdown、企业知识库、AI 维基和记忆层形成双层互补，系统说明五分钟核心主干、议题与品味结构、防“只给油门不给刹车”的闭包机制、组织前线交接与团队传承、多 Agent 消费五原则、离线本地密码保护、面向未来的分层治理与格式长寿承诺。

---

## Coordinates / 作品坐标 (`v2.2.2`)

| Item / 项目 | Chinese Edition (`zh-CN`) | Native Equivalent English Edition (`en`) |
| --- | --- | --- |
| Catalog coordinate / 目录坐标 | `@aikdna/kdna-whitepaper` | `@aikdna/kdna-whitepaper-en` |
| Container asset ID / 资产标识 | `asset:kdna-whitepaper` | `asset:kdna-whitepaper` |
| Creator / 创建者 | `张零` (`actor:zhangling`) | `Zhang Ling` (`actor:zhangling`) |
| Publisher / 发布方 | AIKDNA (`https://aikdna.com`) | AIKDNA (`https://aikdna.com`) |
| Asset version / 资产版本 | `2.2.2` (`judgment_version: 2.2.2`) | `2.2.2` (`judgment_version: 2.2.2`) |
| Judgments & Chapters / 判题与篇章 | `44` structured judgments across `5` thematic sections (`#01–#09`, `#10–#16`, `#17–#25`, `#26–#37`, `#38–#44`), `68` relations, `7` conflict brakes, `6` exceptions, `42` examples, `10` revisions | `44` structured judgments across `5` thematic sections (`#01–#09`, `#10–#16`, `#17–#25`, `#26–#37`, `#38–#44`), `68` relations, `7` conflict brakes, `6` exceptions, `42` examples, `10` revisions |
| Artifact / 资产文件 | `kdna-whitepaper-2.2.2.zh-CN.kdna` (`5,385,169` bytes) | `kdna-whitepaper-2.2.2.en.kdna` (`5,600,956` bytes) |
| SHA-256 | `983dc6dde119cd71c23f4155b574f2ae766147090c4c2729de58ecdb18ce12f4` | `1f9caa0702b67da0ba107886b41e8086cb26b95edfe443b003684e621d2f0dc4` |
| Sidecar / 校验文件 | `kdna-whitepaper-2.2.2.zh-CN.kdna.sha256` | `kdna-whitepaper-2.2.2.en.kdna.sha256` |
| Container checksums / 容器校验 | `checksums.json` (`kdna.checksums.document/2`, `verified_document_2`) | `checksums.json` (`kdna.checksums.document/2`, `verified_document_2`) |
| Protocol coordinate / 协议坐标 | Native container `0.6.0`; payload `kdna.payload.judgment` `0.5.1`; Core `kdna.core/0.8.2`; Canonical IR `kdna.canonical-ir/0.6.1`; Read `kdna.read/0.7.0-candidate` | Same exact `0.6.0` protocol tuple (`100%` structural isomorphism) |
| Access & License / 访问与许可 | `public` (permanently account-free) · `CC-BY-4.0` (`repository_license_applies: false`) | `public` (permanently account-free) · `CC-BY-4.0` (`repository_license_applies: false`) |

- **Tooling & offline graph / 公开工具链与仓库离线校验链:** Public release toolchain and self-contained offline CI harness (`vendor/` & `package.json`) are aligned on `@aikdna/kdna-cli@0.48.0`, `@aikdna/kdna-core@0.38.0`, `@aikdna/kdna-read@0.14.0`, `@aikdna/kdna-mcp-server@0.10.0`, and PyPI `aikdna==0.9.2`.

---

## Read & Download Locally / 本地阅读与按需消费方式

### 1. KDNA Reader, KDNA Work & Release Staging

- **macOS Desktop App (`KDNA Reader v0.3.12`, Build 39, Apple Silicon, Apple Notarized / 苹果公证桌面版):** [https://aikdna.com/en/downloads](https://aikdna.com/en/downloads) · [https://aikdna.com/zh/downloads](https://aikdna.com/zh/downloads) · GitHub Releases mirror & SHA-256: [`aikdna/kdna-reader-releases`](https://github.com/aikdna/kdna-reader-releases)
- **Local-First Desktop Workspace (`KDNA Work v0.2.2`, `Public preview` / `公开预览版`, `Apache-2.0`):** [https://kdnawork.com](https://kdnawork.com) · GitHub Releases & SHA-256: [`aikdna/kdna-work`](https://github.com/aikdna/kdna-work) (local `.kdna` authoring, bundled *AIKDNA Whitepaper* `v2.2.2`—`v0.2.1` bundled `v2.2.1`—and embedded KDNA Reader; works locally without signing in using your chosen model provider or local Ollama)
- **Repository Files (`v2.2.2`, verified & indexed, account-free):**
  - Chinese `v2.2.2` (`zh-CN`): [`kdna-whitepaper-2.2.2.zh-CN.kdna`](./kdna-whitepaper-2.2.2.zh-CN.kdna) · [`kdna-whitepaper-2.2.2.zh-CN.kdna.sha256`](./kdna-whitepaper-2.2.2.zh-CN.kdna.sha256)
  - English `v2.2.2` (`en`): [`kdna-whitepaper-2.2.2.en.kdna`](./kdna-whitepaper-2.2.2.en.kdna) · [`kdna-whitepaper-2.2.2.en.kdna.sha256`](./kdna-whitepaper-2.2.2.en.kdna.sha256)
- **Direct CDN (`dl.aikdna.com`):** [`https://dl.aikdna.com/whitepaper/latest.json`](https://dl.aikdna.com/whitepaper/latest.json) · [`kdna-whitepaper-2.2.2.zh-CN.kdna`](https://dl.aikdna.com/whitepaper/2.2.2/kdna-whitepaper-2.2.2.zh-CN.kdna) · [`kdna-whitepaper-2.2.2.en.kdna`](https://dl.aikdna.com/whitepaper/2.2.2/kdna-whitepaper-2.2.2.en.kdna)
- **GitHub Release Tag:** [`kdna-whitepaper-2.2.2`](https://github.com/aikdna/kdna-assets/releases/tag/kdna-whitepaper-2.2.2) · **Zenodo Concept DOI:** [`10.5281/zenodo.24942588`](https://doi.org/10.5281/zenodo.24942588) (previous `kdna-whitepaper-2.2.1`, `2.2.0`, `2.1.2`, `2.1.1`, `2.1.0`, `1.0.2`, and `1.0.1` files remain preserved in this directory for explicit `kdna diff` inspection and version-pinned links).

`KDNA Reader` (`v0.3.12`) is permanently free without usage limits (`中文 / English` UI, `Light / Dark` mode, local password unlock, local multi-tab reading without signing in, and lossless `.kdna` export): both bundled bilingual *AIKDNA Whitepaper* `v2.2.2` editions and any local public or password-protected `.kdna` file open offline completely without signing in. `KDNA Reader` also checks `dl.aikdna.com/whitepaper/latest.json` directly for future incremental Whitepaper updates (earlier `KDNA Reader v0.3.11` and `aikdna` iOS `1.1` builds bundle `v2.2.1` offline).

### 2. Official CLI, MCP & Python SDK (`@aikdna/kdna-cli@0.48.0` · `@aikdna/kdna-mcp-server@0.10.0` · `aikdna==0.9.2` · macOS / Windows / Linux)

Always start with `--mode catalog --format human`, then read only the judgment IDs relevant to your question with `--format human` or `--compact` (never use `--mode whole_asset` to fetch judgment prose):

```sh
# Validate container integrity, checksums.json, and system checks (Chinese & English v2.2.2)
npx -y @aikdna/kdna-cli@0.48.0 validate references/public/kdna-whitepaper/kdna-whitepaper-2.2.2.zh-CN.kdna --system --format human
npx -y @aikdna/kdna-cli@0.48.0 validate references/public/kdna-whitepaper/kdna-whitepaper-2.2.2.en.kdna --system --format human

# Run read-only craft and mandatory-closure health diagnostics
npx -y @aikdna/kdna-cli@0.48.0 lint references/public/kdna-whitepaper/kdna-whitepaper-2.2.2.en.kdna --closure --allow-read --format human

# Step 1: Browse the 44-issue catalog (< 1.0s)
npx -y @aikdna/kdna-cli@0.48.0 read references/public/kdna-whitepaper/kdna-whitepaper-2.2.2.zh-CN.kdna --mode catalog --allow-read --format human
npx -y @aikdna/kdna-cli@0.48.0 read references/public/kdna-whitepaper/kdna-whitepaper-2.2.2.en.kdna --mode catalog --allow-read --format human

# Step 2: Selectively read specific judgments with mandatory closure intact
npx -y @aikdna/kdna-cli@0.48.0 read references/public/kdna-whitepaper/kdna-whitepaper-2.2.2.zh-CN.kdna \
  --mode exact_selection --judgment-id judgment:origins,judgment:work-itself,judgment:organization-and-fde --allow-read --format human
npx -y @aikdna/kdna-cli@0.48.0 read references/public/kdna-whitepaper/kdna-whitepaper-2.2.2.en.kdna \
  --mode exact_selection --judgment-id judgment:origins,judgment:work-itself,judgment:organization-and-fde --allow-read --format human

# Compare 2.2.1 -> 2.2.2 explicitly before upgrading
npx -y @aikdna/kdna-cli@0.48.0 diff \
  references/public/kdna-whitepaper/kdna-whitepaper-2.2.1.en.kdna \
  references/public/kdna-whitepaper/kdna-whitepaper-2.2.2.en.kdna \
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

## Version Evolution (`1.0.0` → `1.0.1` → `1.0.2` → `2.0.0` → `2.1.0` → `2.1.1` → `2.1.2` → `2.2.0` → `2.2.1` → `2.2.2`)

Updating a judgment work is never a silent background overwrite (`judgment:version-upgrade-consent`):

- **What Changed in `2.2.2` (`2026-12-22` · Craft Quality Contract, Catalog Routing Cues & Editorial Clarity; 44/44 IDs 100% Preserved):**
  1. **Craft & Catalog-Projection Refinement (`kdna.quality-contract/1`):** Rewrote 42 English topics into idiomatic questions, split compound Chinese questions (`#31` and `#18`), tightened all 44 `applies_when` cues for Step 1 `catalog` projection, neutralized control-plane provider wording (`#09`), removed non-conceptual jargon (`#14` and introductory materials), and split 29 long Chinese boundary sentences for natural readability.
  2. **100% Structural & ID Compatibility:** Preserves all 44 `judgment:*` IDs, 68 relations, 7 conflict brakes, 6 exceptions, and 42 examples, adds `revision:2.2.2` (`10` revisions total), and passes `@aikdna/kdna-cli@0.48.0` `validate --system` and `lint --closure --allow-read` with `0` warnings and `0` advisories (worst mandatory closure `9/44` = `20%`, max `4` hops).
- **What Changed in `2.2.1` (`2026-12-16` · Forge Positioning, Prompt-Caching & Evidentiary Guardrails, and Editorial Refinement; 44/44 IDs 100% Preserved):**
  1. **Refined 9 Judgments (`judgments: +0 -0 ~9 =35`, `relations: +0 -0 ~1 =67`):** Deepened the gradual forging rhythm, prompt-caching and autonomous multi-step evidentiary guardrails, and clear control-plane / living-judgment framing across `judgment:origins`, `judgment:meaning-of-judgment`, `judgment:living-judgment-vs-passive-wiki`, `judgment:kb-wiki-memory-complement`, `judgment:asset-quality`, `judgment:creation-three-paths`, `judgment:control-plane-architecture`, `judgment:open-ecosystem`, and `judgment:technical-evolution`, along with clean typographic polish across both languages.
  2. **100% Structural & ID Compatibility:** Preserves all 44 `judgment:*` IDs, 68 relations, 7 conflict brakes, 6 exceptions, and 42 examples, adds `revision:2.2.1` (`9` revisions total), and passes `@aikdna/kdna-cli@0.47.11` `validate --system` and `lint --closure --allow-read` with `0` warnings and `0` advisories (worst mandatory closure `9/44` = `20%`, max `4` hops).
- **What Changed in `2.2.0` (`2026-12-13` · Four New Architecture & Practice Judgments, 40/40 Prior IDs 100% Preserved):**
  1. **Four New First-Class Judgments (`40` → `44`):**
     - `#08` `judgment:kb-wiki-memory-complement`: Clarifies the two-layer partnership between enterprise knowledge bases, AI wikis, agent memory layers (facts, records, and retrieval), and `.kdna` (human trade-offs, taste, boundaries, and conflict brakes).
     - `#25` `judgment:organization-and-fde`: Explains how organizations and frontline teams turn field judgment into handoff-ready, layered shared `.kdna` files — paired with a 7th explicit conflict brake against `#17` (`judgment:creator-value`) so organizational governance stays strictly scoped to shared duties and never absorbs personal files.
     - `#26` `judgment:agent-consumption-principles`: Sets out five universal principles any Agent host should uphold when reading a `.kdna` file (explicit authorization, selective reading with full brake closure, clear conflict disclosure, live-fact priority, and strict separation between reading and action).
     - `#40` `judgment:multi-agent-delegation-horizon`: Frames the forward horizon for layered multi-agent governance under human apex authority, bounded by explicit action authorization (`#30` `judgment:permission`).
  2. **Clearer Core Framing & Respectful Partnerships:** Distinguishes `#01` (*What is AIKDNA, and what problems was it built to solve?*) cleanly from `#02` (*Why do your choices, taste, and judgment deserve a file of their own?*), frames `.kdna` alongside Markdown and Q&A manuals with the spreadsheet/HTML analogy rather than disparaging prior formats, explains Agent-native authoring (`#05`), clarifies why issue selection and ordering form a file's soul (`#13`), and deepens taste expression (`#14`).
  3. **Full Backward ID Compatibility & Clean Closure:** Preserves all 40 existing `judgment:*` IDs (`100%` non-breaking), expands to `68` semantic relationships (`+11` edges, `7` explicit conflict brakes, `6` conditional exceptions), and passes `@aikdna/kdna-cli@0.47.8` `validate --system` and `lint --closure --allow-read` with `0` warnings and `0` advisories (worst mandatory closure `9/44` = `20%`, max `4` hops).
- **What Changed in `2.1.2` (`2026-12-09` · Editorial Clarity & Readability Refinement, 40/40 IDs Preserved):** Tightened front-door and conflict phrasing across all 40 judgments with 100% structural stability (`57` relations, `42` examples).
- **What Changed in `2.1.1` (`2026-12-09` · Same-Spine Philosophical & Structural Deepening, 40/40 IDs Preserved):** Sharpened the three-zone split (`#03`), ordinary-person entry (`#04`), spectrum calibration (`#09`), and dual-engine evolution (`#26` ↔ `#33` / `#16`).
- **What Changed in `2.1.0` (`40` Structured Judgments Across `5` Sections):** Consolidated `1.0.2` (45 judgments) into 40 non-overlapping judgments across five sections with 6 explicit conflict edges and container `checksums.json`.
- **What Changed in `1.0.2` (`2026-11-18`) & `1.0.1` (`2026-11-12`):** Language-neutral ASCII `method_roles`, five reading sections, and self-contained native bilingual editions.

---

## Technical Observation & Boundaries / 技术观测与协议边界

- Both `2.2.2` artifacts are admitted by the bound public Core (`status: accepted`, `reason: null`, `checksum_integrity: verified_document_2`) and disclosed by the bound public Read (`read_envelope` / `catalog_only` on catalog audit; `ready` on `exact_selection` and `whole_asset`) under explicit per-call local read permission.
- Public, local, and password-protected (`0.6.0`) `.kdna` reading and verification never require any online account. Read permission covers only the local call and checked bytes; it is not a transferable credential, remote delivery acknowledgment, or action authorization.
- Listings in [`index/current.json`](../../../index/current.json) record exact byte and protocol observations (`proof_limits` remain `not_evaluated` at the adapter layer). The root Apache-2.0 repository license does not apply to these assets; [`LICENSE`](./LICENSE) (`CC-BY-4.0`) governs the asset content and distribution.
