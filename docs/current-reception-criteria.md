# Receiving Public Reference Assets (Container `0.6.0`)

This page defines the technical reception criteria and current status for openly licensed `.kdna` works indexed in `aikdna/kdna-assets`. It describes verification boundaries only; listing an asset in `index/current.json` records a concrete technical and licensing observation and never implies endorsement, truth, or legal clearance.

## 1. Five-Step Reception Criteria

A public reference work is received into `index/current.json` only after one identified toolchain graph completes all five steps in order:

1. **Creation & Export** — Bytes are authored and exported by an identified Container `0.6.0` toolchain (`@aikdna/kdna-cli@0.47.11` or its exact recorded release version).
2. **Core Admission** — Public `@aikdna/kdna-core` admits the exact bytes (`status: "accepted"`, `reason: null`, verified container checksums when present).
3. **Selective Read Disclosure** — Public `@aikdna/kdna-read` discloses `catalog` and `exact_selection` under explicit per-call local permission (`--allow-read`).
4. **Human Preview** — A human reviewer opens and inspects the work in desktop **KDNA Reader** (macOS Apple Silicon; hosted Web Reader is permanently closed) or via plain-text `kdna review` / `kdna read --format human`.
5. **Indexed Provenance & License** — The entry records exact byte count, SHA-256 sidecar, creator attribution, per-work content license (`repository_license_applies: false`), and explicit `not_evaluated` `proof_limits`.

Steps 2, 3, and 4 are independent observations. Passing `kdna validate` or running a synthetic fixture never substitutes for human review or licensing review.

## 2. Current Active Status (`2026-12-16`)

- **Indexed Repository Reference Works (`index/current.json`):**
  - `@aikdna/kdna-whitepaper` (`zh-CN`, `v2.2.0`, `5,270,315` bytes, `CC-BY-4.0`, 44 judgments) — [`references/public/kdna-whitepaper/kdna-whitepaper-2.2.0.zh-CN.kdna`](../references/public/kdna-whitepaper/kdna-whitepaper-2.2.0.zh-CN.kdna)
  - `@aikdna/kdna-whitepaper-en` (`en`, `v2.2.0`, `5,354,792` bytes, `CC-BY-4.0`, 44 judgments) — [`references/public/kdna-whitepaper/kdna-whitepaper-2.2.0.en.kdna`](../references/public/kdna-whitepaper/kdna-whitepaper-2.2.0.en.kdna)
  - Target next incremental Whitepaper release: `v2.2.1` (`kdna-whitepaper-2.2.1.{zh-CN,en}.kdna`, exact byte sizes and SHA-256 digests pending `2.2.1` release publication fill-in; frozen `v2.2.0` artifacts and checksums remain untouched and verified in `index/current.json`).
  - Earlier `v1.0.1`, `v1.0.2`, `v2.1.0`, `v2.1.1`, and `v2.1.2` editions remain preserved alongside `v2.2.0` for explicit `kdna diff` verification and version-pinned links.
- **Companion Domain Exemplars (Account-Free via `dl.aikdna.com/exemplars/latest.json`, `aikdna.com/en/explore/systems`, `kdnahub.com` & GitHub Releases):**
  - `human-writing-system` `v1.0.1` (`Apache-2.0`, bilingual `zh-CN` & `en`, 22 judgments)
  - `code-review-system` `v1.0.2` (`Apache-2.0`, bilingual `zh-CN` & `en`, 22 judgments)
  - `fde-enterprise-ai-delivery` `v1.0.0` (`Apache-2.0`, bilingual `zh-CN` & `en`, 12 judgments)
  - `production-release-gate` `v1.0.0` (`Apache-2.0`, bilingual `zh-CN` & `en`, 12 judgments)
- **Active Toolchain & Offline CI Harness:**
  - Public launch toolchain: `@aikdna/kdna-cli@0.47.11`, `@aikdna/kdna-core@0.37.17`, `@aikdna/kdna-read@0.13.11`, `@aikdna/kdna-mcp-server@0.9.3`, and PyPI `aikdna==0.9.1` (Container `0.6.0`, Payload `kdna.payload.judgment/0.5.1`, Core `kdna.core/0.8.2`, Canonical IR `kdna.canonical-ir/0.6.1`, Read `kdna.read/0.7.0-candidate`).
  - Self-contained offline CI harness in this repository (`vendor/`): pins immutable vendored tarballs declared in `package.json` (`@aikdna/kdna-cli@0.47.9`, `@aikdna/kdna-core@0.37.17`, `@aikdna/kdna-read@0.13.11`) for deterministic offline auditing (`npm run audit`, `npm run audit:read`, `npm test`), to be refreshed to `@aikdna/kdna-cli@0.47.11` once `0.47.11` is published to npm.
- **Desktop Distribution Boundary:** Desktop **KDNA Reader** (`v0.3.11`, macOS Apple Silicon, Apple Notarized; [`aikdna/kdna-reader-releases`](https://github.com/aikdna/kdna-reader-releases)) ships with offline bilingual *AIKDNA Whitepaper* bundled inside the app, fetches incremental updates (including `v2.2.1` once published) via `dl.aikdna.com/whitepaper/latest.json`, and opens any local public or password-protected `.kdna` file completely offline without signing in. Desktop **KDNA Work** (`v0.2.1`, Public preview, `Apache-2.0`, BYO-LLM / local-first without login; [`kdnawork.com`](https://kdnawork.com) & [`aikdna/kdna-work`](https://github.com/aikdna/kdna-work)) adds local `.kdna` authoring alongside an embedded KDNA Reader. Hosted Web Reader is permanently closed; non-Mac users consume `.kdna` works via `@aikdna/kdna-cli@0.47.11`, `@aikdna/kdna-mcp-server@0.9.3`, PyPI `aikdna==0.9.1`, or `/explore/*` pages.
- **Withdrawn Historical Entries:** Early pre-`0.6.0` references (`@aikdna/laozi-wuwei@0.1.1`, `@aikdna/epictetus-control-and-character@0.1.1`, `@aikdna/verification-scope@0.1.5`) remain withdrawn from the public surface and index; their historical rebuild notes remain in [`docs/creating-laozi-and-epictetus-kdna.md`](./creating-laozi-and-epictetus-kdna.md) and [`evidence/README.md`](../evidence/README.md).

## 3. Non-Negotiable Integrity Rules

- **Never mutate registered bytes.** Updating a work always produces a new semantic version (`1.0.1` → `1.0.2`) inspectable via `kdna diff`, never a silent in-place overwrite.
- **Never relabel synthetic test fixtures as user-facing works.** Fixtures under `tests/` and `fixtures/` exist strictly for conformance testing.
- **Never imply external endorsement.** Every entry declares explicit creator attribution, independent per-asset license, and `not_evaluated` `proof_limits`.

## 4. Reception Checklist for Future Works

| Step | What the Entry Must Record | What Fails Reception |
| --- | --- | --- |
| Creation | Exporting CLI/tool exact version and Core/Read graph | Unversioned or "latest" claim |
| Bytes | Artifact path, media type, exact byte length, SHA-256 sidecar | Reused or unverified digest |
| Core admission | Observed `status: "accepted"` and checksum verification state | Treating version strings as admission proof |
| Selective Read | Verified `catalog` and `exact_selection` observations under `--allow-read` and declared budget | Claiming disclosure from container validation alone |
| Human preview | Desktop KDNA Reader or `kdna review` human inspection scope | Treating preview as truth or identity proof |
| Source & license | Creator attribution, referenced public sources, explicit per-asset `LICENSE` (`repository_license_applies: false`) | Assuming repo `Apache-2.0` covers content |
| Protocol tuple | Asset version, Container `0.6.0` / Payload `0.5.1` tuple, `judgment_version` | Conflating asset version with protocol version |
| Proof limits | Explicit `not_evaluated` boundaries for creation truth, identity, and action authority | Implicit or omitted boundaries |

## Related

- [`README.md`](../README.md) — Current featured works, companion exemplars, and offline verification commands.
- [`references/public/kdna-whitepaper/README.md`](../references/public/kdna-whitepaper/README.md) — *AIKDNA Whitepaper* `v2.2.0` coordinates and `1.0.0` → `1.0.1` → `1.0.2` → `2.0.0` → `2.1.0` → `2.1.1` → `2.1.2` → `2.2.0` evolution notes.
- [`docs/collection-workspace.md`](./collection-workspace.md) — Offline adapter layout for separately supplied collections.
- [`docs/creating-laozi-and-epictetus-kdna.md`](./creating-laozi-and-epictetus-kdna.md) — Retained historical archive note for withdrawn early references.
