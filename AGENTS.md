# AGENTS.md — Stunspot's Guide to AI Systems

This repository is the **AI Engineering Systems Canon** (`v1.2`, `CC BY 4.0`) — an **Open Knowledge Format (OKF) v0.3** model-facing corpus spanning 12 volumes, 37 canonical reports (`AI-ENG-A`–`AI-ENG-AK`), and 3 companion guides (`40` concepts: `30` `Reference`, `10` `Playbook`).

## Consuming This Canon
- **OKF v0.3 bundle root:** [`docs/`](./docs/) (`docs/index.md`, `docs/log.md`, `docs/volume-01/`–`docs/volume-12/`, and the 3 companion guides).
- **Web / HTTP index:** [`docs/llms.txt`](./docs/llms.txt) (published at `https://stunspot.github.io/stunspots-guide-to-ai-systems/llms.txt`).
- **One-tier rule:** Load **one** packaging tier per workspace or retrieval store (`docs/`, `knowledge-packs/by-part/`, `knowledge-packs/by-volume/`, or `knowledge-packs/omnibus/`). Never index multiple tiers together without deduplication.
- **Selective lens activation:** Hold foundational framing quietly and activate only the 1–3 domain lenses needed for the current engineering problem; cite exact `AI-ENG-*` report codes when drawing on the canon.
- **Reality wins:** Current primary sources, measured system behavior, and observed runtime facts always outrank static canon prose.

## Editing & Verification Rules
1. **Canonical authority:** Edit reports ONLY under `docs/volume-01/`–`docs/volume-12/` (and companion guides in `docs/`). Files under `knowledge-packs/` are derived packaging copies and must match canonical bodies verbatim (`111/111` checks across `by-part/`, `by-volume/`, and `omnibus/`).
2. **Jekyll / Pages safety:** Do **not** create `docs/volume-XX/index.md` alongside existing `docs/volume-XX/README.md` (causes GitHub Pages destination collisions).
3. **Custody invariants:** Never modify [`LICENSE.md`](./LICENSE.md) (SHA-256 pinned in `check-docs.ps1`), keep [`CITATION.cff`](./CITATION.cff) and [`docs/CITATION.cff`](./docs/CITATION.cff) byte-identical, and keep the three published brand PNGs under `docs/assets/brand/` byte-identical.
4. **Line endings:** Use pure UTF-8 LF (`\n`) on all text files.
5. **Mandatory verification before committing or opening a PR:**
   ```bash
   pwsh -NoProfile -File ./scripts/check-docs.ps1
   python3 -B scripts/verify_okf.py
   ```

## Automated CI Gates
- [`.github/workflows/line-ending-policy.yml`](./.github/workflows/line-ending-policy.yml) — enforces pure LF line endings.
- [`.github/workflows/verify-canon.yml`](./.github/workflows/verify-canon.yml) — runs `scripts/check-docs.ps1` and `scripts/verify_okf.py` (both zero-dependency and with PyYAML).
