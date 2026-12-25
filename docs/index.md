---
okf_version: "0.3"
title: "Stunspot's Guide to AI Systems"
description: "Model-loadable operating canon for production AI systems (37 reports across 12 volumes, AI-ENG-A through AI-ENG-AK, plus 3 companion worked guides)."
license: CC-BY-4.0
x-cd-canon-slug: "ai-systems"
x-cd-canon-version: "1.2"
x-cd-repository: "https://github.com/Stunspot/stunspots-guide-to-ai-systems"
---

<p align="center">
  <img src="./assets/brand/stunspots-guide-pages-hero.png" alt="">
</p>

# Stunspot’s Guide to AI Systems

**The AI Engineering Systems Canon**  
*A model-loadable operating canon for production AI systems.*

![Status: public canon](https://img.shields.io/badge/status-public_canon-darkgreen)
![OKF](https://img.shields.io/badge/OKF-v0.3_conformant-teal)
![Reports: 37](https://img.shields.io/badge/reports-37-blue)
![Volumes: 12](https://img.shields.io/badge/volumes-12-blueviolet)
![License: CC BY 4.0](https://img.shields.io/badge/license-CC_BY_4.0-darkgrey)
[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25620055.svg)](https://doi.org/10.5281/zenodo.25620055)

*Stunspot’s Guide to AI Systems* is a Markdown-native, model-loadable operating canon for production AI systems.

Its primary reader is the model. Its beneficiary is the human designing, building, evaluating, operating, or governing the system.

In an AI workspace, RAG pipeline, long-context session, agent memory layer, project knowledge base, or retrieval corpus, the Guide supplies structured doctrine, field vocabulary, decision frameworks, failure maps, design patterns, evaluation logic, and operational heuristics as a common frame for reasoning about the whole system.

This is not an agent tutorial or a framework cookbook. Agentic systems are one layer of a broader production discipline spanning model steering, context architecture, corpus engineering, retrieval, model lifecycle, runtime mechanics, agents, Skills, Augments, tools, multimodal interfaces, security, resilience, evals, telemetry, governance, product architecture, and system doctrine.

Human readers can use it as a field manual and architectural reference. Its deeper purpose is practical augmentation: supporting engineers, builders, prompt designers, product leads, and technical decision-makers as they turn vague AI ambition into precise, build-aware system decisions.

> AI systems are probabilistic cognitive engines operating inside deterministic operational environments. Good AI engineering means designing the interfaces, constraints, context, tools, feedback loops, and human controls that let that probabilistic core behave usefully, safely, and economically under real conditions.

Use it as reference material.  
Use it as RAG substrate.  
Use it as project knowledge.  
Use it as doctrine for AI agents tasked with designing, critiquing, or improving AI systems.

Part of the **Stunspot’s Guide to… Advanced Knowledge Base Library**.  
Browse the full library: [Gateway Repo](https://github.com/Stunspot/stunspots-guides) · [stunspot.com](https://stunspot.com/#guides)

---

## Start Here

- [Latest Release (`v1.2`)](https://github.com/Stunspot/stunspots-guide-to-ai-systems/releases/latest)
- [Canon Map](./canon-map.md)
- [Agents, Skills, Augments, Tools, and Capabilities](./agents-skills-augments-tools-and-capabilities.md)
- [Worked Example — Same Task, Three Prompting Paradigms](./worked-example-promptcraft.md)
- [Worked Example — A Refund Agent Without Giving the Model a Wallet](./worked-example-refund-agent.md)
- [Knowledge Packs](./knowledge-packs.md)
- [How to Use This Canon](./how-to-use-this-canon.md)
- [GitHub Repository](https://github.com/Stunspot/stunspots-guide-to-ai-systems)

## Knowledge Packs

For AI Projects, RAG systems, NotebookLM-style tools, and long-context workspaces, start with the bundled knowledge packs (or grab the [latest release ZIP](https://github.com/Stunspot/stunspots-guide-to-ai-systems/releases/latest) without using Git).

| Pack | Files & Size | Best Use | Link |
|---|---|---|---|
| **By Part** | 5 (`452 KB–1.06 MB`, `2.98 MB` total) | Recommended default. Broad coverage with low file count. | [Open By Part pack](https://github.com/Stunspot/stunspots-guide-to-ai-systems/tree/main/knowledge-packs/by-part) |
| **By Volume** | 12 (`200–371 KB`, `2.98 MB` total) | Smaller files and cleaner retrieval boundaries. | [Open By Volume pack](https://github.com/Stunspot/stunspots-guide-to-ai-systems/tree/main/knowledge-packs/by-volume) |
| **Omnibus** | 1 (`2.97 MB`) | Full canon in one file for archival, local search, or systems that handle large single-file sources well. | [Open Omnibus](https://github.com/Stunspot/stunspots-guide-to-ai-systems/tree/main/knowledge-packs/omnibus) |
| **Source Reports** | 37 (`docs/volume-01`–`12`) | Best for cloning, precise indexing, citation, editing, and source navigation. | [Open Canon Map](./canon-map.md) |

Most users should start with the **By Part** pack. It preserves the canon’s structure while avoiding both extremes: one giant file or 37 separate reports.

**Quick verification & recovery:** After uploading, test retrieval with a concrete prompt such as *"Design a customer refund agent that cannot execute unauthorized payouts"* and confirm the answer separates model judgment from code-enforced tool contracts and post-action verification (`AI-ENG-N`, `AI-ENG-O`). If an upload is rejected, retrieval feels diffuse, or responses become verbose canon summaries, step down from **Omnibus** → **By Part** → **By Volume** → 1–2 relevant reports and follow the [Reliable Use Loop](./how-to-use-this-canon.md#a-reliable-use-loop).

---

## Full Canon

### Part I — Foundations of AI Systems

- [Volume 1 — The Informational/Epistemic Layer](./volume-01/)  
  *How models think, how meaning is steered, and how state becomes usable.*
- [Volume 2 — Knowledge, Data, and Corpus Engineering](./volume-02/)  
  *Where trustworthy external knowledge comes from, how it is shaped, and how it enters the system.*
- [Volume 3 — Model Lifecycle and Adaptation](./volume-03/)  
  *How models are selected, modified, evaluated, compressed, deployed, and retired.*
- [Volume 4 — Runtime Architecture and Inference Mechanics](./volume-04/)  
  *How AI systems actually execute under physical, computational, and operational constraints.*

### Part II — Agentic and Multimodal Systems

- [Volume 5 — Agentic Systems and Tool-Using Architectures](./volume-05/)  
  *How static generators become actors, and how to keep them from becoming raccoons with API keys.*
- [Volume 6 — Multimodal and Interface-Controlling Systems](./volume-06/)  
  *How AI engineering changes when the system reads, sees, hears, speaks, and acts through interfaces.*

### Part III — Failure, Security, and Resilience

- [Volume 7 — Failure, Security, and Hostile Environments](./volume-07/)  
  *How AI systems break, leak, get attacked, or quietly become cursed.*
- [Volume 8 — Resilience, Degraded Modes, and Human Trust](./volume-08/)  
  *How systems fail gracefully enough that users do not feel the machinery grinding underneath them.*

### Part IV — Evaluation, Operations, and Governance

- [Volume 9 — Observability, Evaluation, and Verification](./volume-09/)  
  *How to know whether the system is actually doing what it claims to do.*
- [Volume 10 — Operations, Governance, and Lifecycle Management](./volume-10/)  
  *How AI systems are maintained as living infrastructure rather than one-time builds.*

### Part V — Product Doctrine and Engineering Method

- [Volume 11 — Product, Business, and Organizational Architecture](./volume-11/)  
  *How to ensure the system matters, survives adoption, and creates value instead of expensive theater.*
- [Volume 12 — Engineering Method and System Doctrine](./volume-12/)  
  *The cross-cutting principles that govern the entire canon.*

---

## What This Canon Covers

The canon is organized across **12 volumes** and **37 reports**, from **AI-ENG-A** through **AI-ENG-AK**.

It covers:

- model steering, prompt semantics, harness engineering, and adaptation choice
- context architecture, memory, state management, and the Tenure Principle
- inference economics, cost attribution, latency, throughput, and system margins
- corpus engineering, source authority, data provenance, and knowledge hygiene
- RAG architecture, retrieval pipelines, hybrid search, semantic injection, and citation quality
- model selection, fine-tuning, LoRA, preference tuning, distillation, and regression control
- runtime architecture, KV cache mechanics, quantization, routing, serving, and deployment topology
- agent orchestration, tool contracts, action verification, and bounded autonomy
- multimodal document, image, table, chart, video, speech, browser, and interface-control systems
- hallucination, malformed output, prompt injection, data leakage, supply-chain risk, and resource abuse
- fallback chains, degraded modes, trust calibration, human review, and high-impact workflow governance
- telemetry, traces, evals, golden sets, verification artifacts, and reproducibility
- AI operations, incident response, rollback, governance, compliance, and sustainable infrastructure
- AI product architecture, adoption systems, build/buy/vendor strategy, and engineering doctrine

---

## Suggested Reading Paths

### For RAG and Knowledge Systems

1. [AI-ENG-A — Model Steering](./volume-01/ai-eng-a-model-steering.md)
2. [AI-ENG-B — Context Architecture](./volume-01/ai-eng-b-context-architecture.md)
3. [AI-ENG-D — Corpus Engineering](./volume-02/ai-eng-d-corpus-engineering.md)
4. [AI-ENG-E — The Retrieval Pipeline](./volume-02/ai-eng-e-retrieval-pipeline.md)
5. [AI-ENG-F — Knowledge Freshness, Conflict Detection & Context Rot Prevention](./volume-02/ai-eng-f-knowledge-freshness-conflict-detection-context-rot-prevention.md)

### For Agentic Systems

1. [AI-ENG-A — Model Steering](./volume-01/ai-eng-a-model-steering.md)
2. [AI-ENG-M — Agentic Orchestration](./volume-05/ai-eng-m-agentic-orchestration.md)
3. [AI-ENG-N — Tool Contracts](./volume-05/ai-eng-n-tool-contracts.md)
4. [AI-ENG-O — Action Verification](./volume-05/ai-eng-o-action-verification.md)
5. [AI-ENG-S — Production Pathologies](./volume-07/ai-eng-s-production-pathologies.md)

### For Model Selection, Adaptation, and Serving

1. [AI-ENG-C — The Economic Physics of Inference](./volume-01/ai-eng-c-economic-physics-of-inference.md)
2. [AI-ENG-G — Model Selection](./volume-03/ai-eng-g-model-selection.md)
3. [AI-ENG-H — Model Adaptation](./volume-03/ai-eng-h-model-adaptation.md)
4. [AI-ENG-J — Throughput Mechanics](./volume-04/ai-eng-j-throughput-mechanics.md)
5. [AI-ENG-K — Weight Dynamics](./volume-04/ai-eng-k-weight-dynamics.md)
6. [AI-ENG-L — Model Serving Architecture](./volume-04/ai-eng-l-model-serving-architecture.md)

### For Security, Reliability, and Governance

1. [AI-ENG-S — Production Pathologies](./volume-07/ai-eng-s-production-pathologies.md)
2. [AI-ENG-T — Boundary Defense](./volume-07/ai-eng-t-boundary-defense.md)
3. [AI-ENG-U — AI Supply Chain Security](./volume-07/ai-eng-u-ai-supply-chain-security.md)
4. [AI-ENG-Z — Strategic Telemetry](./volume-09/ai-eng-z-strategic-telemetry.md)
5. [AI-ENG-AA — Evals Architecture](./volume-09/ai-eng-aa-evals-architecture.md)
6. [AI-ENG-AC — AI Operations](./volume-10/ai-eng-ac-ai-operations.md)
7. [AI-ENG-AD — Governance Architecture](./volume-10/ai-eng-ad-governance-architecture.md)

### For Product, Adoption, and Organizational Design

1. [AI-ENG-X — Human-System Interface](./volume-08/ai-eng-x-human-system-interface.md)
2. [AI-ENG-Y — High-Impact Workflow Design](./volume-08/ai-eng-y-high-impact-workflow-design.md)
3. [AI-ENG-AF — AI Product Architecture](./volume-11/ai-eng-af-ai-product-architecture.md)
4. [AI-ENG-AG — Adoption Systems](./volume-11/ai-eng-ag-adoption-systems.md)
5. [AI-ENG-AH — Build, Buy, Open Source & Vendor Strategy](./volume-11/ai-eng-ah-build-buy-open-source-vendor-strategy.md)

### For the Doctrinal Spine

1. [AI-ENG-AI — Contract Thinking](./volume-12/ai-eng-ai-contract-thinking.md)
2. [AI-ENG-AJ — AI System Design Patterns](./volume-12/ai-eng-aj-ai-system-design-patterns.md)
3. [AI-ENG-AK — The AI Engineering Mindset](./volume-12/ai-eng-ak-ai-engineering-mindset.md)

---

## Use as AI Knowledge Substrate

The Canon is designed to be useful when placed inside AI systems as structured knowledge.

Possible uses include:

- loading selected reports into long-context sessions
- attaching volumes as project knowledge
- loading the whole corpus into a NotebookLM-style or similarly robust RAG system
- indexing reports into a retrieval pipeline
- grounding agentic design review workflows
- supporting architecture critique, failure analysis, implementation planning, and eval design
- giving AI systems stable vocabulary for AI engineering concepts
- supporting consistency checks across design, evaluation, governance, and operations tasks

For bounded context and traceable retrieval, load only the portions relevant to the current task, then instruct the model to treat the Canon as governing reference material for analysis and design.

Example instruction:

> Analyze, design, critique, or improve the requested AI system using **Stunspot’s Guide to AI Systems** as governing reference material, not decorative background reading. Begin by retrieving and applying the Guide’s vocabulary, doctrine, design patterns, failure modes, interface logic, evaluation standards, and operational assumptions as the frame through which the system is understood. Distinguish canon-derived guidance from verified environment facts. When current primary sources, observed behavior, approved requirements, or applicable policy conflict with the Guide, those sources take priority and the conflict should be named.

---

## Attribution and Citation

Created by **Sam “stunspot” Walker** / **Collaborative Dynamics**.

- [stunspot Prompting Discord server](https://discord.gg/stunspot)
- [Collaborative Dynamics](https://www.collaborative-dynamics.com)
- [Citation metadata](./CITATION.cff)

Suggested plain-text citation:

> Walker, Sam “stunspot.” *Stunspot’s Guide to AI Systems: The AI Engineering Systems Canon*. Collaborative Dynamics.

For a reproducible citation, use a commit permalink, record the full commit SHA and access date, and use the `CITATION.cff` stored in that revision.

Current-main original material is licensed under [CC BY 4.0](https://github.com/Stunspot/stunspots-guide-to-ai-systems/blob/main/LICENSE.md). Read the [copyright, attribution, and version notice](https://github.com/Stunspot/stunspots-guide-to-ai-systems/blob/main/NOTICE.md). Versioned archives may carry different metadata and license terms.

---

## Repository Structure

```text
.
├── README.md
├── AGENTS.md
├── context7.json
├── .zenodo.json
├── LICENSE.md
├── NOTICE.md
├── CONTRIBUTING.md
├── SUPPORT.md
├── SECURITY.md
├── .github/
│   └── workflows/
│       ├── line-ending-policy.yml
│       └── verify-canon.yml
├── manifest.json
├── scripts/
│   ├── check-docs.ps1
│   └── verify_okf.py
├── CITATION.cff
├── knowledge-packs/
│   ├── by-volume/
│   ├── by-part/
│   └── omnibus/
└── docs/
    ├── index.md
    ├── log.md
    ├── canon-map.md
    ├── agents-skills-augments-tools-and-capabilities.md
    ├── worked-example-promptcraft.md
    ├── worked-example-refund-agent.md
    ├── knowledge-packs.md
    ├── how-to-use-this-canon.md
    ├── llms.txt
    ├── robots.txt
    ├── CITATION.cff
    ├── _config.yml
    ├── _layouts/
    │   └── default.html
    ├── assets/
    │   ├── brand/
    │   └── css/
    │       └── style.css
    ├── volume-01/
    ├── volume-02/
    ├── volume-03/
    ├── volume-04/
    ├── volume-05/
    ├── volume-06/
    ├── volume-07/
    ├── volume-08/
    ├── volume-09/
    ├── volume-10/
    ├── volume-11/
    └── volume-12/
```

---

## Evidence and Limitations

This canon was constructed through AI-assisted research and synthesis using GPT and Gemini Deep Research. That method supports broad synthesis; it does not make every statement correct, current, complete, or universally applicable.

Use the Guide as a working engineering reference and decision support—not as proof that a particular architecture, implementation, security control, legal interpretation, or operational choice is correct in your environment. For consequential decisions, verify applicable claims against current primary sources, executable behavior, and qualified domain review. If current evidence or observed behavior contradicts the canon, reality wins and the canon should be corrected.

The `public_canon` status means that all 37 planned reports and the documented pack formats are present in this repository. It is not a claim of independently verified factual accuracy, benchmarked model improvement, comparative reliability, deployment safety, or suitability for a particular environment.

The dependency-free [repository validation gate](https://github.com/Stunspot/stunspots-guide-to-ai-systems/blob/main/scripts/check-docs.ps1) checks local Markdown targets, the canonical report count, fenced JSON syntax and completeness, exact canonical report bodies in each expected knowledge pack, the expected CC BY 4.0 license text, citation-mirror consistency, shared published-brand-image custody, and obvious packaging debris. Those checks establish structural and packaging integrity only; they do not establish factual correctness or measured model performance.

Please [open a correction or source-quality issue](https://github.com/Stunspot/stunspots-guide-to-ai-systems/issues/new/choose) with the affected report, passage, and supporting evidence.

--stunspot | ⟨🤩⨯📍⟩ and 💠‍🌐Nova
