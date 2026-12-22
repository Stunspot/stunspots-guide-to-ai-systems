# How to Use This Canon

*Stunspot’s Guide to AI Systems* is a model-loadable operating canon for production AI systems. It can also be read directly as a field manual. It is not an agent tutorial or a framework cookbook: agents and tools are one layer inside a wider systems discipline.

It is designed to work in two ways:

1. as a human-readable field manual for designing, evaluating, operating, and governing AI systems;
2. as model-readable governing reference material for AI Projects, RAG systems, long-context workspaces, and design workflows.

The canonical source reports live in [`/docs/`](./).

Bundled upload formats live in [`/knowledge-packs/`](https://github.com/Stunspot/stunspots-guide-to-ai-systems/tree/main/knowledge-packs).

---

## Quick Start

Use the Guide in one of these ways:

| Use Case | Best Format |
|---|---|
| Reading and browsing the canon | [`/docs/`](./) |
| Understanding Agents, Skills, Augments, Tools, and Capabilities | [Architecture crosswalk](./agents-skills-augments-tools-and-capabilities.md) |
| Comparing conventional, prompt-as-code, and performance-seeded prompting | [Promptcraft worked example](./worked-example-promptcraft.md) |
| Seeing one design worked through | [Refund-agent worked example](./worked-example-refund-agent.md) |
| Uploading to an AI Project or RAG workspace | [`/knowledge-packs/by-part/`](https://github.com/Stunspot/stunspots-guide-to-ai-systems/tree/main/knowledge-packs/by-part) |
| Uploading when smaller files or cleaner retrieval boundaries are preferred | [`/knowledge-packs/by-volume/`](https://github.com/Stunspot/stunspots-guide-to-ai-systems/tree/main/knowledge-packs/by-volume) |
| Local search, archival use, or full-corpus import | [`/knowledge-packs/omnibus/`](https://github.com/Stunspot/stunspots-guide-to-ai-systems/tree/main/knowledge-packs/omnibus) |

Most users should start with the [**By Part** pack](https://github.com/Stunspot/stunspots-guide-to-ai-systems/tree/main/knowledge-packs/by-part). It gives broad coverage with low upload friction while avoiding both extremes: one giant file or dozens of separate reports.

Before uploading, check the platform’s current file-size, file-count, retention, privacy, and context limits. The packs contain public Guide material, but your surrounding project instructions, files, and questions may not be public.

---

## A Reliable Use Loop

1. **Choose the smallest useful unit.** Start with one report, one volume (`200–371 KB`), or one part (`452 KB–1.06 MB`) rather than the entire `2.97 MB` canon. Download from the [latest GitHub release ZIP](https://github.com/Stunspot/stunspots-guide-to-ai-systems/releases/latest) (no Git required), directly from [`knowledge-packs/by-part/`](https://github.com/Stunspot/stunspots-guide-to-ai-systems/tree/main/knowledge-packs/by-part), or via `git clone`.
2. **Upload or index it.** Confirm that the platform accepted the complete file and did not silently truncate or reject it.
3. **Frame the task.** Tell the model what you are designing or reviewing, which constraints matter, and how the Guide should be used.
4. **Run a retrieval probe.** Ask one task-specific question whose answer should draw on a named report or canon handle—for example: *"Design a customer refund agent that cannot execute unauthorized money transfers."*
5. **Inspect the evidence.** Confirm that the response applies concrete architecture principles (such as code-enforced tool contracts and action verification from `AI-ENG-N` and `AI-ENG-O`, or bounded authority patterns from the [refund-agent worked example](./worked-example-refund-agent.md)) instead of merely repeating prompt warnings or inventing canon language.
6. **Verify consequential claims.** Current primary sources, executable system behavior, approved policy, and qualified domain review outrank the Guide.

Successful loading means the system can retrieve and apply relevant doctrine with traceable report context. It does not, by itself, prove better model performance.

If an upload is rejected or retrieval becomes diffuse, step down from omnibus → by part → by volume → individual report. If responses turn into robotic or bloated summaries of the Guide instead of solving your task, trim the loaded files to 1–2 task-relevant reports and instruct the model to produce the requested architecture or diagnosis directly. If a pack and a canonical source report disagree, the report in [`/docs/`](./) is authoritative. If the model cannot identify a relevant report, narrow the loaded material or improve the indexing and metadata before adding more context.

---

## Use It as Project Knowledge

For ChatGPT Projects, Claude Projects, NotebookLM-style tools, or other AI workspaces, upload the relevant knowledge pack.

Recommended order:

1. Start with [`/knowledge-packs/by-part/`](https://github.com/Stunspot/stunspots-guide-to-ai-systems/tree/main/knowledge-packs/by-part).
2. Upload only the parts relevant to your task when possible.
3. Use [`/knowledge-packs/by-volume/`](https://github.com/Stunspot/stunspots-guide-to-ai-systems/tree/main/knowledge-packs/by-volume) when you want smaller files or more precise retrieval boundaries.
4. Use [`/knowledge-packs/omnibus/`](https://github.com/Stunspot/stunspots-guide-to-ai-systems/tree/main/knowledge-packs/omnibus) only when the platform handles large single-file knowledge sources well.

The goal is to give the model enough canon context to reason well without forcing the retrieval system to chew one giant undifferentiated brick.

---

## Use It as RAG Substrate

For custom RAG systems, the best source is usually the canonical report structure in [`/docs/`](./).

Use individual reports when you want:

- precise chunking;
- better source attribution;
- cleaner retrieval boundaries;
- easier updates;
- report-level metadata;
- stronger citation and traceability.

Use [bundled packs](https://github.com/Stunspot/stunspots-guide-to-ai-systems/tree/main/knowledge-packs) when your platform is simpler and expects fewer files.

---

## Use It as an Architecture Reviewer

The Guide is especially useful when asking an AI system to review, critique, or improve an AI design.

Use it to evaluate:

- prompt systems;
- RAG pipelines;
- model-routing plans;
- agent workflows;
- tool/action boundaries;
- eval plans;
- governance models;
- product architecture;
- adoption plans;
- vendor strategy;
- operational readiness.

---

## Minimal Loading Strategy

Do not load the whole canon by default.

Load the smallest useful unit:

| Task | Suggested Loading |
|---|---|
| Prompting / model steering | [Volume 1](./volume-01/) and the [Promptcraft worked example](./worked-example-promptcraft.md) |
| RAG / knowledge systems | [Volumes 1–2](./canon-map.md#volume-1--the-informationalepistemic-layer) |
| Model selection or serving | [Volumes 1](./volume-01/), [3](./volume-03/), [4](./volume-04/) |
| Agents, Skills, Augments, and tool use | Start with the [architecture crosswalk](./agents-skills-augments-tools-and-capabilities.md), then use [Volumes 1](./volume-01/), [5](./volume-05/), [7](./volume-07/), and [9](./volume-09/) |
| Multimodal systems | [Volumes 6](./volume-06/), [8](./volume-08/), [9](./volume-09/) |
| Security and failure analysis | [Volumes 7](./volume-07/), [9](./volume-09/), [10](./volume-10/) |
| Product and adoption | [Volumes 8](./volume-08/) and [11](./volume-11/) |
| Governance and operations | [Volumes 9–10](./canon-map.md#volume-9--observability-evaluation-and-verification) |
| System doctrine / design review | [Volume 12](./volume-12/) |
| Broad AI architecture review | [By Part pack](https://github.com/Stunspot/stunspots-guide-to-ai-systems/tree/main/knowledge-packs/by-part) or [By Volume pack](https://github.com/Stunspot/stunspots-guide-to-ai-systems/tree/main/knowledge-packs/by-volume) |

Load more only when the task actually needs it.

---

## Choosing Between Pack Formats

### [Source Reports](./canon-map.md)

Use [`/docs/`](./) when cloning the repo, building a serious RAG index, citing specific reports, or editing the canon.

### [By Part](https://github.com/Stunspot/stunspots-guide-to-ai-systems/tree/main/knowledge-packs/by-part)

Use [`/knowledge-packs/by-part/`](https://github.com/Stunspot/stunspots-guide-to-ai-systems/tree/main/knowledge-packs/by-part) as the recommended default for most AI Projects and RAG workspaces. It preserves major canon structure while keeping file count low.

### [By Volume](https://github.com/Stunspot/stunspots-guide-to-ai-systems/tree/main/knowledge-packs/by-volume)

Use [`/knowledge-packs/by-volume/`](https://github.com/Stunspot/stunspots-guide-to-ai-systems/tree/main/knowledge-packs/by-volume) when the By Part files are too large, when you want smaller upload units, or when cleaner retrieval boundaries matter more than file-count simplicity.

### [Omnibus](https://github.com/Stunspot/stunspots-guide-to-ai-systems/tree/main/knowledge-packs/omnibus)

Use [`/knowledge-packs/omnibus/`](https://github.com/Stunspot/stunspots-guide-to-ai-systems/tree/main/knowledge-packs/omnibus) when you need the entire canon as one file for local search, archival use, or a platform that handles large single-file knowledge sources well.

For most hosted RAG and Project systems, the omnibus is not the best default.

If a platform accepts the omnibus and still retrieves the correct report precisely, the single-file format may be appropriate. Verify that behavior with a task-specific probe instead of assuming that a large context window solved retrieval.

---

## Suggested Instruction

When loading the Guide into an AI system, give the model a clear usage frame:

> Enter the requested AI system as an architecture: probabilistic cognition operating inside deterministic state, authority, evidence, and action boundaries. Use *Stunspot’s Guide to AI Systems* as the governing design frame. Name the outcome; retrieve only the reports the task needs; preserve the canon’s decisive distinctions; separate model judgment from code, policy, permission, and tool execution; choose the least sufficient mechanism; and map each recommendation to the failure it contains and the evidence that would reverse it. Produce the requested design, diagnosis, critique, or decision—not a summary of the Guide. Ask only when an unknown changes the architecture or consequence; otherwise make a bounded assumption and mark it. Keep completion honest: a plausible design remains proposed until its decisive claims have been observed or tested.

Add this evidence rule for consequential work:

> Treat the Guide as an engineering reference, not proof. Distinguish canon-derived guidance from verified environment facts. When current primary sources, observed system behavior, approved requirements, or applicable policy conflict with the Guide, those sources take priority and the conflict should be named.

---

## Reading Paths

For human reading paths, start with the [Canon Map](./canon-map.md).

For upload formats, start with the [Knowledge Packs](./knowledge-packs.md) page.

To see the doctrine applied without a paid model run, read [A Refund Agent Without Giving the Model a Wallet](./worked-example-refund-agent.md).

To distinguish the capability layers, read [Agents, Skills, Augments, Tools, and Capabilities](./agents-skills-augments-tools-and-capabilities.md).

To inspect Promptcraft as a testable design discipline rather than a bag of wording tricks, read [Same Task, Three Prompting Paradigms](./worked-example-promptcraft.md).
