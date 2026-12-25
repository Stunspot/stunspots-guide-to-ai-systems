# Stunspot's Guide to AI Systems — Bundle Update Log

## 2026-12-24
* **Upgrade**: Adopted Open Knowledge Format (OKF) v0.3 bundle metadata rooted at `docs/` (`index.md` with `okf_version: "0.3"` and `license: CC-BY-4.0`, this `log.md`, and YAML 1.2 frontmatter across all 37 canonical reports—29 `Reference`, 8 `Playbook`—plus 3 companion guides).
* **Standards & CI**: Added `docs/llms.txt` (`llmstxt.org`), root `AGENTS.md`, `context7.json`, `.zenodo.json`, Schema.org `Dataset` JSON-LD + `jekyll-sitemap` + `docs/robots.txt`, and `.github/workflows/verify-canon.yml`.
* **Archival DOI**: Minted persistent Zenodo Concept DOI `10.5281/zenodo.25620055` (via `v1.2.1` archival release `25620056`) and synced `CITATION.cff`, `docs/CITATION.cff`, `manifest.json`, and Schema.org `Dataset` JSON-LD.
* **Verification**: Updated `scripts/check-docs.ps1` to strip YAML frontmatter during canonical-body parity checks (keeping `by-part/`, `by-volume/`, and `omnibus/` pure prose outside the OKF bundle root), added `manifest.json` and `scripts/verify_okf.py`, and synced `CITATION.cff` / `docs/CITATION.cff` to `v1.2`.

## 2026-12-22
* **Reconciliation**: Completed v1.1 canon overhaul and Hesperos prospective-user quickstart/documentation pass across all 37 reports, 12 volumes, 5 part packs, and the omnibus.
