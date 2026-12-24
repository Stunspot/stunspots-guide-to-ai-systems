# Knowledge Packs

*Stunspot’s Guide to AI Systems* is available in multiple packaging formats for AI Projects, RAG systems, local search, and long-context workspaces.

The reports in [`/docs/`](https://github.com/Stunspot/stunspots-guide-to-ai-systems/tree/main/docs) are canonical. Files in [`/knowledge-packs/`](https://github.com/Stunspot/stunspots-guide-to-ai-systems/tree/main/knowledge-packs) are derived packaging copies. If a pack and a source report disagree, the source report wins.

## Recommended Default

Use the **By Part** pack unless you have a specific reason not to.

It gives you five files: one per multi-volume canon part. This is the lowest-file-count option that still preserves major retrieval boundaries instead of collapsing everything into one omnibus file.

Before upload, check the platform’s current file-size, file-count, retention, privacy, and context limits. Upload only the units relevant to the task when possible.

## Pack Types

Download individual files from the links in this table, or grab the complete repository archive from the [latest GitHub release](https://github.com/Stunspot/stunspots-guide-to-ai-systems/releases/latest) (no Git required).

| Pack | Files & Size | Best Use | Link |
|---|---|---|---|
| **By Part** | 5 (`452 KB–1.06 MB`, `2.98 MB` total) | Recommended default. Good broad coverage with low file count. | [Open By Part pack](https://github.com/Stunspot/stunspots-guide-to-ai-systems/tree/main/knowledge-packs/by-part) |
| **By Volume** | 12 (`200–371 KB`, `2.98 MB` total) | Use when you want smaller files and cleaner retrieval boundaries. | [Open By Volume pack](https://github.com/Stunspot/stunspots-guide-to-ai-systems/tree/main/knowledge-packs/by-volume) |
| **Omnibus** | 1 (`2.97 MB`) | Use for archival, local search, local models, or platforms that handle large single-file knowledge sources well. | [Open Omnibus](https://github.com/Stunspot/stunspots-guide-to-ai-systems/tree/main/knowledge-packs/omnibus) |
| **Source Reports** | 37 (`docs/volume-01`–`12`) | Best for cloning the repo, precise indexing, citation, editing, and source navigation. | [Open Canon Map](./canon-map.md) |

## Use and Recovery

1. Choose the smallest pack that covers the task.
2. Confirm that the platform accepted the complete file.
3. Ask one task-specific question that should retrieve a named report or canon handle.
4. Inspect the retrieved passage or cited report before relying on the answer.

If upload fails or retrieval is diffuse, step down from **Omnibus** → **By Part** → **By Volume** → **Source Report**. Adding more text is not a retrieval strategy; sometimes it is merely a larger haystack wearing an innovation badge.

For the complete load, probe, verification, and recovery procedure, see [How to Use This Canon](./how-to-use-this-canon.md).

## How to Choose

Use **By Part** when you want the best default Project/RAG upload format: five files, broad coverage, low upload friction.

Use **By Volume** when you want smaller files, cleaner retrieval boundaries, or more selective loading.

Use **Omnibus** when you want the entire canon as one searchable local file or archival artifact.

Use **Source Reports** when you are cloning the repo, building a precise RAG index, citing specific reports, or editing the canon.

Pack presence and report-heading coverage are checked by the repository’s deterministic validation gate. That establishes packaging completeness, not model retrieval quality or factual correctness.

## OKF v0.3 Agent Bundle

For OKF v0.3 agents (`okf-consume` / `scan.py`), point directly at the `/docs/` bundle root (`docs/index.md` + `docs/log.md` + 37 canonical `Reference`/`Playbook` reports + 3 companion guides). The derived `by-part/`, `by-volume/`, and `omnibus/` packs live outside `/docs/` to prevent duplicate ingestion.
