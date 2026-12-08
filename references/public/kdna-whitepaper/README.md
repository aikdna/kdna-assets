# 《AIKDNA白皮书》 / AIKDNA Whitepaper (`v2.1.0` · `@aikdna/kdna-whitepaper` & `@aikdna/kdna-whitepaper-en`)

`@aikdna/kdna-whitepaper` (`zh-CN`) and `@aikdna/kdna-whitepaper-en` (`en`) are the canonical public `.kdna` editions of **AIKDNA Whitepaper (`《AIKDNA白皮书》`)** at **`v2.1.0`**, authored by **张零 (Zhang Ling / `actor:zhangling`)** and published under **Creative Commons Attribution 4.0 International (`CC-BY-4.0`)**.

`《AIKDNA白皮书》`（`v2.1.0`，同步提供原生中文版 `kdna-whitepaper-2.1.0.zh-CN.kdna` 与独立原生等义英文版 `kdna-whitepaper-2.1.0.en.kdna`）是由 **张零（`Zhang Ling` · `actor:zhangling`）** 独立署名并以 **`CC-BY-4.0`** 协议公开发布的官方示范 KDNA 判断作品（共 **40 题、5 个核心篇章**）。作品从 Agent 时代为何独立承载并发展主体的判断系统出发，阐述五分钟核心主干（北极星、模型对齐与人类指导的边界、普通人在场判断、工具语法税终结、活判断资产与五类架构角色）、判断结构与混合语义图防“只给油门不给刹车”、三条创建路径与归属隐私边界、采用冲突与永久免账号的离线本地加密、桌面端 `KDNA Reader` 与 `KDNA Work` 协作，以及生态持久性与自我检验。

---

## Coordinates / 作品坐标 (`v2.1.0`)

| Item / 项目 | Chinese Edition (`zh-CN`) | Native Equivalent English Edition (`en`) |
| --- | --- | --- |
| Catalog coordinate / 目录坐标 | `@aikdna/kdna-whitepaper` | `@aikdna/kdna-whitepaper-en` |
| Container asset ID / 资产标识 | `asset:kdna-whitepaper` | `asset:kdna-whitepaper` |
| Creator / 创建者 | `张零` (`actor:zhangling`) | `Zhang Ling` (`actor:zhangling`) |
| Publisher / 发布方 | AIKDNA (`https://aikdna.com`) | AIKDNA (`https://aikdna.com`) |
| Asset version / 资产版本 | `2.1.0` (`judgment_version: 2.1.0`) | `2.1.0` (`judgment_version: 2.1.0`) |
| Judgments & Chapters / 判题与篇章 | `40` structured judgments across `5` thematic sections (`#01–#08`, `#09–#15`, `#16–#23`, `#24–#34`, `#35–#40`), `40` examples, `5` revisions | `40` structured judgments across `5` thematic sections (`#01–#08`, `#09–#15`, `#16–#23`, `#24–#34`, `#35–#40`), `40` examples, `5` revisions |
| Artifact / 资产文件 | `kdna-whitepaper-2.1.0.zh-CN.kdna` (`3,983,067` bytes) | `kdna-whitepaper-2.1.0.en.kdna` (`4,056,299` bytes) |
| SHA-256 | `d62152e349ead0380d2becaac28a70cab787623e8f57daab984d650355d2ed24` | `16fce819610990dfb9a01000804ca241728098878120cfe6d9f90adc35640c3b` |
| Sidecar / 校验文件 | `kdna-whitepaper-2.1.0.zh-CN.kdna.sha256` | `kdna-whitepaper-2.1.0.en.kdna.sha256` |
| Container checksums / 容器校验 | `checksums.json` (`kdna.checksums.document/2`, `verified_document_2`) | `checksums.json` (`kdna.checksums.document/2`, `verified_document_2`) |
| Protocol coordinate / 协议坐标 | Native container `0.6.0`; payload `kdna.payload.judgment` `0.5.1`; Core `kdna.core/0.8.2`; Canonical IR `kdna.canonical-ir/0.6.1`; Read `kdna.read/0.7.0-candidate` | Same exact `0.6.0` protocol tuple (`100%` structural isomorphism) |
| Access & License / 访问与许可 | `public` (permanently account-free) · `CC-BY-4.0` (`repository_license_applies: false`) | `public` (permanently account-free) · `CC-BY-4.0` (`repository_license_applies: false`) |

- **Tooling & offline graph / 公开 CLI 与仓库离线校验链:** Live public toolchain is `@aikdna/kdna-cli@0.47.7`, `@aikdna/kdna-core@0.37.16`, `@aikdna/kdna-read@0.13.10`, and `@aikdna/kdna-mcp-server@0.8.11`; the repository's self-contained offline test harness uses pinned vendored tarballs under `vendor/` (see `package.json`).

---

## Read & Download Locally / 本地阅读与按需消费方式

### 1. KDNA Reader for macOS & Release Staging

- **macOS Desktop App (`KDNA Reader`, Apple Silicon, Apple Notarized / 苹果公证桌面版):** [https://aikdna.com/en/downloads](https://aikdna.com/en/downloads) · [https://aikdna.com/zh/downloads](https://aikdna.com/zh/downloads) · GitHub Releases mirror & SHA-256: [`aikdna/kdna-reader-releases`](https://github.com/aikdna/kdna-reader-releases)
- **Repository Files (`v2.1.0`, account-free):**
  - Chinese `v2.1.0` (`zh-CN`): [`kdna-whitepaper-2.1.0.zh-CN.kdna`](./kdna-whitepaper-2.1.0.zh-CN.kdna) · [`kdna-whitepaper-2.1.0.zh-CN.kdna.sha256`](./kdna-whitepaper-2.1.0.zh-CN.kdna.sha256)
  - English `v2.1.0` (`en`): [`kdna-whitepaper-2.1.0.en.kdna`](./kdna-whitepaper-2.1.0.en.kdna) · [`kdna-whitepaper-2.1.0.en.kdna.sha256`](./kdna-whitepaper-2.1.0.en.kdna.sha256)
- **GitHub Release Tag (live):** [`kdna-whitepaper-2.1.0`](https://github.com/aikdna/kdna-assets/releases/tag/kdna-whitepaper-2.1.0) · **Zenodo DOI:** [`10.5281/zenodo.24942589`](https://zenodo.org/records/24942589) (Concept DOI `10.5281/zenodo.24942588`; previous `kdna-whitepaper-1.0.2` and `1.0.1` files remain preserved in this directory for explicit `kdna diff` inspection and version-pinned links).

`KDNA Reader` is permanently free without usage limits (`中文 / English` UI, `Light / Dark` mode, local password unlock, and lossless `.kdna` export): both built-in bilingual *AIKDNA Whitepaper* editions and any local public or password-protected `.kdna` file open offline completely without signing in. Optional free `AIKDNA ID` sign-in unlocks multi-tab side-by-side comparison only.

### 2. Official CLI (`@aikdna/kdna-cli` · macOS / Windows / Linux)

Always start with `--mode catalog --format human`, then read only the judgment IDs relevant to your question with `--format human` or `--compact` (never use `--mode whole_asset` to fetch judgment prose):

```sh
# Validate container integrity, checksums.json, and system checks (Chinese & English v2.1.0)
npx -y @aikdna/kdna-cli@0.47.7 validate references/public/kdna-whitepaper/kdna-whitepaper-2.1.0.zh-CN.kdna --system --format human
npx -y @aikdna/kdna-cli@0.47.7 validate references/public/kdna-whitepaper/kdna-whitepaper-2.1.0.en.kdna --system --format human

# Step 1: Browse the 40-issue catalog (< 1.0s)
npx -y @aikdna/kdna-cli@0.47.7 read references/public/kdna-whitepaper/kdna-whitepaper-2.1.0.zh-CN.kdna --mode catalog --allow-read --format human
npx -y @aikdna/kdna-cli@0.47.7 read references/public/kdna-whitepaper/kdna-whitepaper-2.1.0.en.kdna --mode catalog --allow-read --format human

# Step 2: Selectively read specific judgments with mandatory closure intact
npx -y @aikdna/kdna-cli@0.47.7 read references/public/kdna-whitepaper/kdna-whitepaper-2.1.0.zh-CN.kdna \
  --mode exact_selection --judgment-id judgment:origins,judgment:work-itself --allow-read --format human
npx -y @aikdna/kdna-cli@0.47.7 read references/public/kdna-whitepaper/kdna-whitepaper-2.1.0.en.kdna \
  --mode exact_selection --judgment-id judgment:origins,judgment:work-itself --allow-read --format human

# Compare 1.0.2 -> 2.1.0 explicitly before switching
npx -y @aikdna/kdna-cli@0.47.7 diff \
  references/public/kdna-whitepaper/kdna-whitepaper-1.0.2.en.kdna \
  references/public/kdna-whitepaper/kdna-whitepaper-2.1.0.en.kdna \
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

## Version Evolution (`1.0.0` → `1.0.1` → `1.0.2` → `2.0.0` → `2.1.0`)

Updating a judgment work is never a silent background overwrite (`judgment:version-upgrade-consent`):

- **What Changed in `2.1.0` (`40` Structured Judgments Across `5` Sections):**
  1. **5-Minute Core Spine (`一·五分钟核心主干：北极星、哲学与控制面`, `#01–#08`):** Refines the opening spine around AIKDNA's North Star in the infinite-Agent era (`judgment:origins`, `judgment:work-itself`, `judgment:alignment-vs-steering`, `judgment:anti-entropy-and-ordinary-agency`, `judgment:syntax-tax-and-invisible-compilation`, `judgment:independent-file`, `judgment:living-judgment-vs-passive-wiki`, `judgment:control-plane-architecture`).
  2. **Streamlined 40-Judgment Architecture Across 5 Thematic Sections:** Consolidates overlapping entries from `1.0.2` (45 judgments) into 40 sharper, non-overlapping judgments across five sections (`#01–#08`, `#09–#15`, `#16–#23`, `#24–#34`, `#35–#40`), accompanied by 40 examples and a complete 5-revision lineage (`1.0.0` → `1.0.1` → `1.0.2` → `2.0.0` → `2.1.0`).
  3. **Native Bilingual Parity & Container `checksums.json`:** Both `kdna-whitepaper-2.1.0.zh-CN.kdna` and `kdna-whitepaper-2.1.0.en.kdna` pass `kdna validate --system` cleanly with `checksums.json` (`verified_document_2`). Both `1.0.1` and `1.0.2` files remain preserved in this directory for `kdna diff` comparison and version-pinned links.
- **What Changed in `1.0.2` (`2026-11-18` · Precision Protocol & Editorial Polish, Zero Claim Change):**
  1. **Language-Neutral ASCII `method_roles`:** Migrates underlying method component role identifiers to canonical ASCII keys with zero Chinese characters in the English binary.
  2. **Complete Bilingual Entity Display Names & Five Reading Sections:** Populates human-readable display names and `kdna.reading-sections/1` chapter structure alongside verified `kdna.checksums.document/2` checksums.
- **What Changed in `1.0.1` (`2026-11-12`):**
  1. **Self-Contained Origins, Issue Organization, Sole Human Authorship & Native Equivalent English Edition (`en`).**

---

## Technical Observation & Boundaries / 技术观测与协议边界

- Both `2.1.0` artifacts are admitted by the bound public Core (`status: accepted`, `reason: null`, `checksum_integrity: verified_document_2`) and disclosed by the bound public Read (`read_envelope` / `catalog_only` on catalog audit; `ready` on `exact_selection` and `whole_asset`) under explicit per-call local read permission.
- Public, local, and password-protected (`0.6.0`) `.kdna` reading and verification never require any online account. Read permission covers only the local call and checked bytes; it is not a transferable credential, remote delivery acknowledgment, or action authorization.
- Listings in [`index/current.json`](../../../index/current.json) record exact byte and protocol observations (`proof_limits` remain `not_evaluated` at the adapter layer). The root Apache-2.0 repository license does not apply to these assets; [`LICENSE`](./LICENSE) (`CC-BY-4.0`) governs the asset content and distribution.
