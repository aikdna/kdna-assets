# `kdna-assets` — Public KDNA Reference Works

[Website](https://aikdna.com) · [Download KDNA Reader (EN)](https://aikdna.com/en/downloads) · [下载 KDNA Reader (中文)](https://aikdna.com/zh/downloads) · [Reader Releases (`aikdna/kdna-reader-releases`)](https://github.com/aikdna/kdna-reader-releases) · [Protocol (`aikdna/kdna`)](https://github.com/aikdna/kdna) · [CLI (`aikdna/kdna-cli`)](https://github.com/aikdna/kdna-cli) · [Skills (`aikdna/kdna-skills`)](https://github.com/aikdna/kdna-skills) · [KDNA Work](https://github.com/aikdna/kdna-work)

Public repository for openly licensed `.kdna` judgment works, reproducible provenance records, version evolution notes, and current container/Read conformance checks.

---

## Featured Public Judgment Work

### 1. *AIKDNA Whitepaper* (`《AIKDNA白皮书》`) `v2.2.0` — Native Chinese & Equivalent English Editions

Our canonical official public demonstration `.kdna` judgment work, authored by KDNA originator **Zhang Ling (张零)**. Across **44 structured judgments** organized into 5 thematic sections (`#01–#09` Core Spine, `#10–#16` Judgment Anatomy, `#17–#25` Authoring, Provenance & Organizations, `#26–#37` Consumption, Safety & Evolution, `#38–#44` Ecosystem, Durability & Horizon), it explains why human choices, taste, and judgment deserve a file of their own, how `.kdna` complements Markdown, enterprise knowledge bases, AI wikis, and memory layers with a connected decision graph and mandatory brake closure, how individuals and frontline teams author and hand off living judgment files, how any Agent host consumes them safely across five universal principles, and how they evolve via explicit `kdna diff` revisions rather than silent overwrites.

| Field | Chinese Edition (`zh-CN`) | Native Equivalent English Edition (`en`) |
| --- | --- | --- |
| **Catalog & Asset ID** | `@aikdna/kdna-whitepaper` (`asset:kdna-whitepaper`) · `2.2.0` | `@aikdna/kdna-whitepaper-en` (`asset:kdna-whitepaper`) · `2.2.0` |
| **Creator** | `张零` (`actor:zhangling`) | `Zhang Ling` (`actor:zhangling`) |
| **Content License** | [`CC-BY-4.0`](https://creativecommons.org/licenses/by/4.0/) | [`CC-BY-4.0`](https://creativecommons.org/licenses/by/4.0/) |
| **Judgments & Sections** | `44` structured judgments (`5` thematic sections), `68` relations, `7` conflict brakes, `6` exceptions, `42` examples, `8` revisions | `44` structured judgments (`5` thematic sections), `68` relations, `7` conflict brakes, `6` exceptions, `42` examples, `8` revisions |
| **Artifact Path** | [`references/public/kdna-whitepaper/kdna-whitepaper-2.2.0.zh-CN.kdna`](./references/public/kdna-whitepaper/kdna-whitepaper-2.2.0.zh-CN.kdna) | [`references/public/kdna-whitepaper/kdna-whitepaper-2.2.0.en.kdna`](./references/public/kdna-whitepaper/kdna-whitepaper-2.2.0.en.kdna) |
| **Size** | `5,270,315` bytes | `5,354,792` bytes |
| **SHA-256** | `2edd8a43814ad7f2f4ff139721812471b8fc8cf9d30d1035cc2c9e1dd7116abb` | `17e277c605223e3f90fd06a775d8f22fc4b7ce15da4ba94d2dce60d103f7f2dc` |

- **Target Next Release (`v2.2.1`):** Next incremental public Whitepaper release (`kdna-whitepaper-2.2.1.zh-CN.kdna` & `kdna-whitepaper-2.2.1.en.kdna`) — exact byte sizes and SHA-256 checksums are pending `2.2.1` release publication fill-in. Frozen `v2.2.0` artifacts and verified SHA-256 checksums above remain untouched in this repository and `index/current.json`.
- **Release Notes, Provenance & `2.1.2` → `2.2.0` Evolution Summary:** [`references/public/kdna-whitepaper/README.md`](./references/public/kdna-whitepaper/README.md) (`1.0.1`, `1.0.2`, `2.1.0`, `2.1.1`, and `2.1.2` files remain preserved alongside `2.2.0` for explicit `kdna diff` comparison and version-pinned links).

#### Read & Download Locally

- **Open `.kdna` Format, CLI, MCP & Python SDK:** Permanently account-free offline verification and selective reading via `@aikdna/kdna-cli@0.47.11`, `@aikdna/kdna-mcp-server@0.9.3`, and PyPI `aikdna==0.9.1` (built on `@aikdna/kdna-core@0.37.17` & `@aikdna/kdna-read@0.13.11`).
- **KDNA Reader `v0.3.11` for macOS (Apple Silicon, Apple Notarized, `中文 / English` & `Light / Dark` UI):** [https://aikdna.com/en/downloads](https://aikdna.com/en/downloads) · [https://aikdna.com/zh/downloads](https://aikdna.com/zh/downloads) · GitHub Releases mirror & SHA-256: [`aikdna/kdna-reader-releases`](https://github.com/aikdna/kdna-reader-releases) (permanently free: opens the built-in bilingual *AIKDNA Whitepaper* and any local public or password-protected `.kdna` file offline without signing in, and checks `dl.aikdna.com/whitepaper/latest.json` for Whitepaper updates including `v2.2.1` once published; optional free `AIKDNA ID` unlocks multi-tab side-by-side comparison only)
- **KDNA Work `v0.2.1` (`Public preview` / `公开预览版`, `Apache-2.0`):** [https://kdnawork.com](https://kdnawork.com) · GitHub Releases & SHA-256: [`aikdna/kdna-work`](https://github.com/aikdna/kdna-work) (local-first desktop workspace with `.kdna` authoring and an embedded KDNA Reader; runs locally without signing in using your own LLM API keys or local Ollama)
- **Repository Artifacts (`v2.2.0`, frozen & verified; `v2.2.1` SHA-256 pending release fill-in):**
  - Chinese `v2.2.0` (`zh-CN`): [`references/public/kdna-whitepaper/kdna-whitepaper-2.2.0.zh-CN.kdna`](./references/public/kdna-whitepaper/kdna-whitepaper-2.2.0.zh-CN.kdna) ([`.sha256`](./references/public/kdna-whitepaper/kdna-whitepaper-2.2.0.zh-CN.kdna.sha256))
  - English `v2.2.0` (`en`): [`references/public/kdna-whitepaper/kdna-whitepaper-2.2.0.en.kdna`](./references/public/kdna-whitepaper/kdna-whitepaper-2.2.0.en.kdna) ([`.sha256`](./references/public/kdna-whitepaper/kdna-whitepaper-2.2.0.en.kdna.sha256))
- **Official Direct CDN Mirror (`dl.aikdna.com`, primary byte-identical download & SHA-256 verified):**
  - Latest manifest: [https://dl.aikdna.com/whitepaper/latest.json](https://dl.aikdna.com/whitepaper/latest.json)
  - Chinese `v2.2.0` (`zh-CN`): [`kdna-whitepaper-2.2.0.zh-CN.kdna`](https://dl.aikdna.com/whitepaper/2.2.0/kdna-whitepaper-2.2.0.zh-CN.kdna) ([`.sha256`](https://dl.aikdna.com/whitepaper/2.2.0/kdna-whitepaper-2.2.0.zh-CN.kdna.sha256))
  - English `v2.2.0` (`en`): [`kdna-whitepaper-2.2.0.en.kdna`](https://dl.aikdna.com/whitepaper/2.2.0/kdna-whitepaper-2.2.0.en.kdna) ([`.sha256`](https://dl.aikdna.com/whitepaper/2.2.0/kdna-whitepaper-2.2.0.en.kdna.sha256))
- **Official GitHub Release Fallback (`kdna-whitepaper-2.2.0`; `kdna-whitepaper-2.2.1` pending release publish):** [https://github.com/aikdna/kdna-assets/releases/tag/kdna-whitepaper-2.2.0](https://github.com/aikdna/kdna-assets/releases/tag/kdna-whitepaper-2.2.0)
- **Previous GitHub Releases (`kdna-whitepaper-2.1.2`, `kdna-whitepaper-2.1.1`, `kdna-whitepaper-2.1.0`, `kdna-whitepaper-1.0.2`):** [`kdna-whitepaper-2.1.2`](https://github.com/aikdna/kdna-assets/releases/tag/kdna-whitepaper-2.1.2) · [`kdna-whitepaper-2.1.1`](https://github.com/aikdna/kdna-assets/releases/tag/kdna-whitepaper-2.1.1) · [`kdna-whitepaper-2.1.0`](https://github.com/aikdna/kdna-assets/releases/tag/kdna-whitepaper-2.1.0) · [`kdna-whitepaper-1.0.2`](https://github.com/aikdna/kdna-assets/releases/tag/kdna-whitepaper-1.0.2)

#### Inspect & Selectively Read via `@aikdna/kdna-cli@0.47.11` (macOS / Windows / Linux)

```sh
# 0. Optional standalone download & SHA-256 check via primary mirror dl.aikdna.com
# (Manifest: https://dl.aikdna.com/whitepaper/latest.json | GitHub Release fallback:
#  https://github.com/aikdna/kdna-assets/releases/download/kdna-whitepaper-2.2.0/kdna-whitepaper-2.2.0.en.kdna
#  Substitute 2.2.1 once the 2.2.1 release and SHA-256 sidecars are published.)
curl -fsSLO https://dl.aikdna.com/whitepaper/2.2.0/kdna-whitepaper-2.2.0.en.kdna
curl -fsSLO https://dl.aikdna.com/whitepaper/2.2.0/kdna-whitepaper-2.2.0.en.kdna.sha256
shasum -a 256 -c kdna-whitepaper-2.2.0.en.kdna.sha256

# 1. Verify container structure, digests, checksums.json, and system checks
npx -y @aikdna/kdna-cli@0.47.11 validate \
  references/public/kdna-whitepaper/kdna-whitepaper-2.2.0.en.kdna \
  --system --format human

# 2. Run read-only craft & transitive-closure health diagnostics
npx -y @aikdna/kdna-cli@0.47.11 lint \
  references/public/kdna-whitepaper/kdna-whitepaper-2.2.0.en.kdna \
  --closure --allow-read --format human

# 3. Single-call bounded orientation across sections, catalog, worldview, value_order & conflicts
npx -y @aikdna/kdna-cli@0.47.11 read \
  references/public/kdna-whitepaper/kdna-whitepaper-2.2.0.en.kdna \
  --mode overview --allow-read --format human

# 4. Browse the 44-question catalog in plain text (< 1.0s)
npx -y @aikdna/kdna-cli@0.47.11 read \
  references/public/kdna-whitepaper/kdna-whitepaper-2.2.0.en.kdna \
  --mode catalog --allow-read --format human

# 5. Read selected judgments in English human text with mandatory closure intact
npx -y @aikdna/kdna-cli@0.47.11 read \
  references/public/kdna-whitepaper/kdna-whitepaper-2.2.0.en.kdna \
  --mode exact_selection \
  --judgment-id judgment:work-itself,judgment:organization-and-fde,judgment:agent-consumption-principles \
  --allow-read --format human

# 6. Emit closure-preserving compact JSON (with Tier-0 floor-preserving budget degradation)
npx -y @aikdna/kdna-cli@0.47.11 read \
  references/public/kdna-whitepaper/kdna-whitepaper-2.2.0.en.kdna \
  --mode exact_selection \
  --judgment-id judgment:origins,judgment:work-itself \
  --allow-read --compact --budget-strategy degrade

# 7. Compare 2.1.2 -> 2.2.0 explicitly before upgrading
npx -y @aikdna/kdna-cli@0.47.11 diff \
  references/public/kdna-whitepaper/kdna-whitepaper-2.1.2.en.kdna \
  references/public/kdna-whitepaper/kdna-whitepaper-2.2.0.en.kdna \
  --format human
```

### 2. Companion Domain Exemplar Judgment Systems (`Apache-2.0`)

Alongside the foundational *AIKDNA Whitepaper* `v2.2.0` stored in this repository, four bilingual (`zh-CN` & `en`) Container `0.6.0` domain exemplar judgment systems are published openly via `dl.aikdna.com` (manifest: [`https://dl.aikdna.com/exemplars/latest.json`](https://dl.aikdna.com/exemplars/latest.json)) and mirrored as GitHub Releases in this repository (account-free):

- **Overview & Complete Artifact Table:** [English](https://aikdna.com/en/explore/systems) · [中文](https://aikdna.com/zh/explore/systems) · [Direct CDN Manifest (`latest.json`)](https://dl.aikdna.com/exemplars/latest.json)
- **The "Human-Sounding Writing" Judgment System (`v1.0.1`, 22 judgments, `zh-CN` & `en` — with authored JSON, benchmark suite & case study):** [Case Study & Benchmark (EN)](https://aikdna.com/en/explore/human-writing) · [对比案例与实测数据（中文）](https://aikdna.com/zh/explore/human-writing) · [GitHub Release (`kdna-human-writing-system-1.0.1`)](https://github.com/aikdna/kdna-assets/releases/tag/kdna-human-writing-system-1.0.1)
- **The "Code Review" Judgment System (`v1.0.2`, 22 judgments, `zh-CN` & `en` — with authored JSON, benchmark suite & case study):** [Case Study & Benchmark (EN)](https://aikdna.com/en/explore/code-review) · [对比案例与实测数据（中文）](https://aikdna.com/zh/explore/code-review) · [GitHub Release (`kdna-code-review-system-1.0.2`)](https://github.com/aikdna/kdna-assets/releases/tag/kdna-code-review-system-1.0.2)
- **FDE Enterprise AI Delivery & Eval Judgment System (`v1.0.0`, 12 judgments, `zh-CN` & `en`, `CLI 0.47.7 lint --closure` clean):**
  - Direct CDN (`dl.aikdna.com`): [`kdna-fde-enterprise-ai-delivery-1.0.0.en.kdna`](https://dl.aikdna.com/exemplars/fde-enterprise-ai-delivery/1.0.0/kdna-fde-enterprise-ai-delivery-1.0.0.en.kdna) ([`.sha256`](https://dl.aikdna.com/exemplars/fde-enterprise-ai-delivery/1.0.0/kdna-fde-enterprise-ai-delivery-1.0.0.en.kdna.sha256), `585,649` bytes, `842e17c3f3981353c89742b5d35acc8854da4bc8efaf722d324dcad372d8b8c4`) · [`kdna-fde-enterprise-ai-delivery-1.0.0.zh-CN.kdna`](https://dl.aikdna.com/exemplars/fde-enterprise-ai-delivery/1.0.0/kdna-fde-enterprise-ai-delivery-1.0.0.zh-CN.kdna) ([`.sha256`](https://dl.aikdna.com/exemplars/fde-enterprise-ai-delivery/1.0.0/kdna-fde-enterprise-ai-delivery-1.0.0.zh-CN.kdna.sha256), `576,008` bytes, `7c9b77b33099aaccc562f7a2b3ed3a03721b54e3aa33173b92aa87a1f4b1d64e`)
  - GitHub Release fallback: [`kdna-fde-enterprise-ai-delivery-1.0.0`](https://github.com/aikdna/kdna-assets/releases/tag/kdna-fde-enterprise-ai-delivery-1.0.0)
- **Production Engineering & Release Gate Judgment System (`v1.0.0`, 12 judgments, `zh-CN` & `en`, `CLI 0.47.7 lint --closure` clean):**
  - Direct CDN (`dl.aikdna.com`): [`kdna-production-release-gate-1.0.0.en.kdna`](https://dl.aikdna.com/exemplars/production-release-gate/1.0.0/kdna-production-release-gate-1.0.0.en.kdna) ([`.sha256`](https://dl.aikdna.com/exemplars/production-release-gate/1.0.0/kdna-production-release-gate-1.0.0.en.kdna.sha256), `564,115` bytes, `34b61759273d72a8277dcaed57e081917bc1aec2edb6c7f30e43d0d2991a0a33`) · [`kdna-production-release-gate-1.0.0.zh-CN.kdna`](https://dl.aikdna.com/exemplars/production-release-gate/1.0.0/kdna-production-release-gate-1.0.0.zh-CN.kdna) ([`.sha256`](https://dl.aikdna.com/exemplars/production-release-gate/1.0.0/kdna-production-release-gate-1.0.0.zh-CN.kdna.sha256), `556,005` bytes, `a3d7f6b07bc608e6509208b0658960298477eb06576eb6b3c8e94bc453efb0af`)
  - GitHub Release fallback: [`kdna-production-release-gate-1.0.0`](https://github.com/aikdna/kdna-assets/releases/tag/kdna-production-release-gate-1.0.0)

---

## Repository Layout & Verification Boundaries

- [`references/public/`](./references/public) — Openly licensed `.kdna` works distributed in this repository, each accompanied by its provenance notes, license declaration, and SHA-256 digest.
- [`index/`](./index), [`src/`](./src) & [`tests/`](./tests) — Automated admission, `catalog` / `exact_selection` / `whole_asset` read checks, public-surface hygiene gates, and offline vendored dependency-pinning checks (public launch toolchain coordinates: `@aikdna/kdna-cli@0.47.11`, `@aikdna/kdna-core@0.37.17`, `@aikdna/kdna-read@0.13.11`, `@aikdna/kdna-mcp-server@0.9.3`, and PyPI `aikdna==0.9.1`; the repository's self-contained offline CI harness currently pins verified vendored tarballs under `vendor/` at `@aikdna/kdna-cli@0.47.9`, `@aikdna/kdna-core@0.37.17`, and `@aikdna/kdna-read@0.13.11`, see `package.json`, to be refreshed once `0.47.11` is live on npm).
- [`evidence/`](./evidence) — Allowlisted historical rebuild receipts retained for auditability and verified by `scripts/check-public-surface.mjs`.
- [`brand/`](./brand) — Canonical KDNA Master/Micro optical SVG marks, `1024×1024` square avatar, and bilingual brand & trademark usage guidelines (Trademark Reserved; see [`brand/README.md`](./brand/README.md)).

**Trust & Scope Reminder:**

- Passing technical validation (`kdna validate` and `npm test`) proves that the `.kdna` artifact bytes match their declared container specification, digests, and Read closure rules. Evaluating the substantive claims inside any work remains a human reader's responsibility.
- Public, local, and password-protected `.kdna` verification and reading are permanently account-free.

---

## Run All Verification Checks Locally

Requires **Node.js `>=22`** (all required dependencies are vendored under `vendor/` for offline installation):

```sh
npm ci --offline --ignore-scripts --omit=optional --no-audit --no-fund
node scripts/check-public-surface.mjs --strict
npm run validate:indexes
npm run audit
npm run audit:read
npm test
```

## License

Repository code and test tooling are licensed under [Apache-2.0](./LICENSE). Individual `.kdna` works under `references/public/` carry their own explicit content licenses (such as `CC-BY-4.0`) documented alongside each artifact. KDNA / AIKDNA names and marks in [`brand/`](./brand) are Trademark Reserved (All Rights Reserved) and are not licensed under `Apache-2.0`.
