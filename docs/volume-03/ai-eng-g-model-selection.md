---
type: Reference
title: "AI-ENG-G — Model Selection - Capability Fit, Deployment Fit & Failure Tolerance"
description: "Covers choosing models by task profile, reasoning depth, context length, tool use, modality, latency tolerance, cost ceiling, license constraints, language coverage, privacy requirements, hardware target, and acceptable failure modes."
tags:
  - ai-systems
  - ai-engineering
  - ai-eng-g
  - model
  - selection
  - capability
  - fit
status: stable
generated:
  by: "team:collaborative-dynamics"
  at: "2026-12-22T09:30:00Z"
verified:
  - by: "process:cd-canon-v1.1-reconciliation"
    at: "2026-12-22T09:30:00Z"
sources:
  - id: canon-ai-eng-a
    resource: "/volume-01/ai-eng-a-model-steering.md"
    title: "AI-ENG-A - Model Steering - Harness Engineering, Prompt Semantics, and Adaptation Choice"
  - id: canon-ai-eng-b
    resource: "/volume-01/ai-eng-b-context-architecture.md"
    title: "AI-ENG-B — Context Architecture - State Management & The Tenure Principle"
  - id: canon-ai-eng-c
    resource: "/volume-01/ai-eng-c-economic-physics-of-inference.md"
    title: "AI-ENG-C — The Economic Physics of Inference - Tradeoffs, Cost Attribution & System Margins"
  - id: canon-ai-eng-h
    resource: "/volume-03/ai-eng-h-model-adaptation.md"
    title: "AI-ENG-H — Model Adaptation - Fine-Tuning, LoRA, Preference Tuning & Distillation"
  - id: canon-ai-eng-i
    resource: "/volume-03/ai-eng-i-regression-control.md"
    title: "AI-ENG-I — Regression Control - Model Registries, Rollouts & Behavioral Drift"
  - id: canon-ai-eng-j
    resource: "/volume-04/ai-eng-j-throughput-mechanics.md"
    title: "AI-ENG-J — Throughput Mechanics - Memory Pressure, KV Cache, and Hardware Realities"
  - id: canon-ai-eng-m
    resource: "/volume-05/ai-eng-m-agentic-orchestration.md"
    title: "AI-ENG-M — Agentic Orchestration - Autonomy Boundaries, Loop Budgets & Termination"
  - id: canon-ai-eng-n
    resource: "/volume-05/ai-eng-n-tool-contracts.md"
    title: "AI-ENG-N — Tool Contracts - Function Calling, Schemas, Validation & Idempotency"
  - id: ai-systems-canon
    resource: "https://github.com/Stunspot/stunspots-guide-to-ai-systems"
    title: "Stunspot's Guide to AI Systems (canonical repository)"
    author: "human:stunspot"
x-cd-canon: "Stunspot's Guide to AI Systems"
x-cd-canon-version: "1.2"
x-cd-report-code: "AI-ENG-G"
x-cd-volume: "Volume 3 — Model Lifecycle and Adaptation"
x-cd-part: "Part I — Foundations of AI Systems (Volumes 1–4)"
---
# AI-ENG-G — Model Selection - Capability Fit, Deployment Fit & Failure Tolerance

## Conceptual Foundations of Model Selection

Model selection is the architectural discipline of matching model capability, deployment constraints, economics, governance requirements, and tolerated failure modes to the actual task graph of a production system. Within a mature engineering posture, model selection is treated as an architectural commitment rather than leaderboard shopping. Leaderboards, model cards, pricing pages, and provider claims represent raw, unvetted inputs; the final decision is a high-dimensional trade-off determined by task profile, user risk, operational constraints, and failure survivability.
This report establishes the core doctrine of Volume 3: **Capability fit before prestige: select the model whose strengths, limits, operating constraints, and failure behavior match the workflow, not the model with the most impressive general benchmark score.**
The fundamental question of model selection is not which model is absolute best, but which model, or portfolio of models, provides sufficient capability for a specific workflow under the system’s constraints. This report builds a rigorous, profile-matching framework to answer that question, inheriting the concepts of layered control from AI-ENG-A, context-tenure from AI-ENG-B, and cost-per-success from AI-ENG-C.

### Conceptual Glossary

| Term | Architectural Definition |
| :---- | :---- |
| **Model Selection** | The multi-criteria decision process of choosing and committing to a model or portfolio based on empirical validation against a specific system task graph. |
| **Capability Fit** | The alignment between a model's specialized functional behaviors (e.g., schema adherence, math deductive execution, visual grounding) and the demands of the task. |
| **Deployment Fit** | The physical compatibility of a model with target infrastructure, latency SLAs, region restrictions, security policies, and cost margins. |
| **Task Profile** | The formal specification of a workflow's input/output properties, required cognitive depth, and operational constraints. |
| **Reasoning Depth** | The quantity of computational steps and validation loops required to resolve a query, matching the task's complexity and economic boundaries. |
| **Context Fit** | The empirical performance of a model across variable context lengths, including retrieval-grounded synthesis and instruction-hierarchy preservation. |
| **Tool-Use Reliability** | The structural and semantic accuracy of a model when generating function-call parameters and managing state transitions. |
| **Structured-Output Reliability** | The mathematical guarantee or empirical probability that a model's output strictly adheres to a targeted schema. |
| **Modality Fit** | The capability of a model to ingest and synthesize multi-format tokens (visual, layout, audio, code) without downstream parsing failures. |
| **Failure Tolerance** | The system's capacity to detect, bound, and recover from specific model failures (e.g., hallucinations, refusals, schema drifts). |
| **Model Portfolio** | An orchestrated network of diverse models (e.g., embedding, reranking, routing, processing, fallback) structured to execute a joint workflow. |
| **Routing Policy** | The algorithmic rule set that assigns incoming queries to specific models based on intent, difficulty, budget, or latency. |
| **Fallback Chain** | The recovery sequence that directs a query to alternative models or human review when primary execution fails or degrades. |
| **Benchmark Proxy** | A public leaderboard score used as a coarse signal for candidate filtering, separate from task-specific evaluation. |
| **Model/System Card** | Provider documentation detailing training context, alignment parameters, safety baselines, and operating envelopes. |
| **License Fit** | The compliance of a model's legal terms with the host organization's commercial operations and intellectual property protection. |
| **Cost Per Successful Outcome** | The total cost of execution—including prefill, generation, caching, retries, and human validation—divided by the rate of valid outputs. |
| **Model Decision Record** | A durable architectural document justifying the selection, rejection, and operational boundaries of models within a system. |

## Task Profile and Capability Fit

Selecting a model requires a formal, systematic description of the workflow. The system's task graph dictates which capability dimensions are critical. The evaluation process must model these demands through a structured requirements profile.

### Model Requirement Profile

Before identifying candidate models, architects must define the task properties using the following specification parameters:

| Dimension | Specification Parameters | Architectural Impact |
| :---- | :---- | :---- |
| **Task Class** | Classification, Extraction, Synthesis, Multi-File Refactoring, Planning, Visual Mapping. | Dictates model category and required fine-tuning baselines. |
| **User & Risk Profile** | Internal operations, end-customer interaction, autonomous action; low-risk ideation to high-risk financial/medical execution. | Establishes validation requirements and fail-closed boundaries. |
| **Output Form** | Raw string, flat JSON schema, nested JSON schema, tool argument dictionary, markdown. | Determines the necessary generation enforcement mechanism (native, FSM, PDA). |
| **Required Modalities** | Text-only, visual layout, tabular image, multi-page PDFs, audio waveforms. | Filters candidates by native multi-modal perceptual encoders. |
| **Reasoning Depth** | Single-step, multi-step math, programmatic refactoring, adversarial planning. | Determines the allocation of inference-time compute (high-effort vs. low-effort). |
| **Context Length Needs** | Under 4K tokens, 32K window, 128K document set, 1M+ active token session. | Impacts VRAM reservation and continuous batching parameters. |
| **Tool Use Complexity** | Static function arguments, dynamic database querying, browser-use tool sequencing. | Requires specific alignment for tool state tracking and error recovery. |
| **Latency SLA** | Time-To-First-Token (TTFT) < 150ms; total execution < 1.0s. | Excludes large parameter options or slow inference-time compute tiers. |
| **Throughput Target** | Peak requests/sec, concurrent users, background batch load. | Dictates hardware configuration (GPU counts) and serving framework optimizations. |
| **Cost Ceiling** | Maximum allowable budget per successful transaction ($/million tokens). | Constrains the model portfolio to optimized open-weight or economy API tiers. |
| **Privacy Constraints** | Zero-retention cloud hosting, private cloud VPC, on-premise hardware. | Limits selection to specific cloud partners or hostable open-weight parameters. |
| **Language Scope** | English-only, high-resource multilingual, low-resource regional dialects, domain jargon. | Excludes models lacking representation in target pre-training corpuses. |
| **Unacceptable Failures** | Silent extraction omissions, math calculation errors, malformed tool arguments, policy evasion. | Demands strict fail-closed configurations and evaluation guardrails. |

### Capability Fit Matrix

Representative 2026 production model families display highly differentiated capability profiles. The illustrative matrix below rates relative strengths as Exceptional (E), Adequate (A), or Deficient (D) across core task vectors (always re-verify exact snapshots on your own workload harness):

| Capability Vector | GPT-5.4 | Claude Opus 4.6 | Gemini 3 Pro | DeepSeek-V3.2 / R1 | Llama 4 Scout | Qwen 3.5 72B |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| **Instruction Following** | E | E | A | A | A | A |
| **Reasoning Depth** | E | E | A | E | A | A |
| **Long-Context Integrity** | A | E | E | A | E | A |
| **Grounded Synthesis** | A | E | E | A | A | A |
| **Citation Discipline** | A | E | E | A | A | A |
| **Schema Adherence** | E | E | E | A | A | E |
| **Tool-Use Reliability** | E | E | E | A | A | A |
| **Multi-Step Planning** | E | E | A | E | A | A |
| **Code Competence** | E | E | A | E | A | E |
| **Math Performance** | E | E | E | E | A | A |
| **Multimodal Perception** | E | A | E | D | D | A |
| **Multilingual Coverage** | A | A | A | E | A | E |
| **Uncertainty Calibration** | A | E | A | D | D | D |
| **Robustness to Injections** | E | E | A | D | A | D |

### Task-to-Model Fit Matrix

This matrix maps common high-dimensional workflows to model requirements, ideal model classes, primary evaluation criteria, structural failure risks, and typical routing patterns.

| Workflow Class | Structural Requirements | Ideal Model Class | Critical Evaluation Criteria | Core Failure Risk | Recommended Routing Pattern |
| :---- | :---- | :---- | :---- | :---- | :---- |
| **High-Precision Extraction** | Native schema enforcement, zero preamble, strict type adherence. | Medium, schema-enforced open-weight or cloud API. | First-attempt JSON schema validity rate, extraction recall. | Truncated payloads, hallucinated keys, type drift. | Direct route to dedicated extraction model with schema validation. |
| **Research Synthesis** | Long-context retention, strict citation fidelity, uncertainty calibration. | Premium, deep-context model. | Citation support accuracy, grounded synthesis score. | Lost-in-the-middle context decay, hallucinated facts. | Context compilation and retrieval-grounded generation. |
| **Tool-Use Agentic Loops** | Dynamic state tracking, resilient recovery, parameter discipline. | Premium model or specialized agentic model. | First-attempt tool-calling success rate, planning accuracy. | Tool misuse loops, malformed payloads, state fragmentation. | Pre-generation validation router with immediate retry loop. |
| **Mathematical Problem Solving** | Step-by-step cognitive search, self-correction, rigorous validation. | Specialized inference-time compute model. | Pass@k on specialized math datasets (e.g., AIME). | Brittle step execution, arithmetic errors, loop termination failure. | Pre-generation diagnostic routing to high-effort processing tier. |
| **Production Code Refactoring** | Multi-file context digestion, strict style adherence, contract preservation. | High-context developer model. | Build-and-test success rate, syntactic validity. | Over-engineered code, interface breakages, regression. | Routing to specialized coding model at medium effort. |
| **Visual Document Intelligence** | Direct spatial mapping, OCR parsing accuracy, tabular layout mapping. | Native multimodal model with layout awareness. | Visual grounding rate, structure mapping accuracy. | Erroneous cellular mapping, bounding box drift, OCR failures. | Native multimodal routing with structural parser validation. |

### Cognitive Computation and Reasoning-Depth Fit

System architects must align the cognitive depth of a model with both the risk profile of the task and the economics of the execution. Production evaluations in 2026 demonstrate that adjusting the reasoning-time compute parameters on modern architectures changes quality, latency, and cost in highly predictable, non-linear ways.

#### The Cost-Quality Crossover

Deploying a model with excessive reasoning-time compute for low-complexity classification is economically inefficient. Conversely, applying a shallow model to complex tasks results in systematic execution failures that require expensive retry routines or human remediation.
The relation between reasoning-time computational effort and output quality varies significantly across distinct task domains:

* **Mathematical Domains:** Math-heavy tasks (such as AIME benchmarks) show a steep, highly responsive quality curve. For instance, a frontier reasoning model's pass-rate can scale from roughly 69% at low reasoning effort to 79% at medium effort and above 90% at high effort. This behavior makes high-effort configurations economically viable for math tasks because output correctness is binary and highly critical.
* **Software Engineering Domains:** Multi-file refactoring tasks do not show linear benefits at high reasoning efforts. In multi-file software engineering benchmarks, frontier reasoning models frequently peak at medium effort (e.g., ~73% pass-rate) and can regress slightly at maximal effort (~71%) due to over-engineering that violates existing test contracts. Thus, medium configurations are the optimal default for software systems.
* **Analytical and Scientific Domains:** Graduate-level science tasks (such as GPQA Diamond) exhibit a steady upward curve. Performance increases by 12 to 15 percentage points when transitioning from Low to Medium effort, and continues to scale moderately (an additional 3 to 7 percentage points) at high configurations, making medium-to-high configurations the standard for complex analytical pipelines.

### Context-Fit and Retrieval Economics

A model's context window cannot be evaluated solely on its maximum advertised token capacity. System performance is heavily affected by how effectively the model processes information across that window.

#### Context Stuffing versus Retrieval-Augmented Generation (RAG)

Architects must mathematically determine when to stuff entire document sets into multi-million-token context windows (e.g., 1M–2M tokens on Gemini Pro or up to 10M tokens on Llama 4 Scout) versus when to build RAG pipelines.
The cost-benefit analysis of uncached context stuffing is governed by:

```text
Cost_stuffing = (C_corpus / 1000) * P_input
```

where `C_corpus` is the total corpus token size and `P_input` is the price per 1,000 input tokens. For a corpus of 400,000 tokens evaluated on a model costing `$0.005` per 1,000 input tokens (`$5.00` per 1M), the uncached input cost is `$2.00` per query.
The cost of a managed RAG query is formulated as:

```text
Cost_RAG = C_embed + C_search + C_generation
```

where `C_generation` is governed by the top-`k` retrieved chunks. If a RAG pipeline retrieves 5 chunks of 512 tokens each (2,560 tokens) at the same `$0.005` per 1,000 input tokens, the input generation cost drops to `$0.0128` per query—a **156x reduction** in input-token spend relative to `$2.00` context stuffing (and even larger when routed to a lower-cost retrieval-synthesis tier).
RAG pipelines are economically justified when the cost of corpus indexing and vector searching amortizes below the per-query expense of context stuffing. However, when tasks require synthesizing holistic relationships across an entire document set (e.g., legal contract consistency audits), high-context models with stable instruction-hierarchy preservation are technically required regardless of input cost.

### Structured-Output and Tool-Use Architecture

The interface between natural language models and deterministic software engines requires strict output formatting. Production systems suffer from failures at this boundary when models output unparsable JSON, omit required fields, or experience type drift.

#### Evolutionary Generations of Structured Output

* **Generation 1 (Prompting):** Treats format adherence as a soft instruction (e.g., "Respond only in valid JSON"). This approach exhibits a 5% to 20% failure rate under load due to preamble conversational text, hallucinated keys, or truncation.
* **Generation 2 (Function/Tool Calling):** Features provider-level fine-tuning where models generate arguments that align with a registered JSON schema. This approach is highly flexible but lacks formal mathematical guarantees.
* **Generation 3 (Native Schema-Enforced APIs):** Introduced as OpenAI strict mode or Gemini response schema. These APIs guarantee 100% schema compliance for accepted schemas by masking invalid tokens at each generation step. However, they support only a subset of JSON schema specifications (e.g., excluding minLength, maxLength, and complex regex patterns) and require setting additionalProperties: false.
* **Generation 4 (Engine-Level Constrained Decoding):** Implemented in self-hosted engines like vLLM. These frameworks modify token probability distributions at runtime using Finite State Machines (FSM) or Pushdown Automata (PDA) based on a compiled Context-Free Grammar (CFG).

#### Latency Overheads of Constrained Decoding

Architects must account for the latency profiles of engine-level structured output generation:

* **FSM Compilers (e.g., Outlines):** Compiling a complex JSON schema into an FSM is highly expensive. While token generation remains fast, schema compilation takes 8 to 60 seconds. Pathological schemas with large enum sets can exceed 10 minutes, making cold starts or dynamic schemas a major latency risk.
* **PDA Compilers (e.g., XGrammar, llguidance):** PDA-based stack tracking minimizes compilation overhead. XGrammar (the default backend in vLLM v0.6+) delivers near-zero compilation latency, while llguidance exhibits a low per-token overhead of only 6 to 9ms, compared to the 15 to 46ms seen in older FSM implementations.

## Deployment Fit and Operational Constraints

A model with strong capability metrics is unusable if it does not fit the system's operational constraints. Architects must evaluate the latency, throughput, scaling, security, and hardware burdens of different deployment configurations.

### Deployment Fit Matrix

The choice of deployment topology is a trade-off between control, infrastructure overhead, and runtime efficiency.

| Metric | Managed API | Hosted Open Model | Self-Hosted Instance | Local Workstation/Edge | Hybrid Portfolio |
| :---- | :---- | :---- | :---- | :---- | :---- |
| **P50 Latency** | Low (0.73s - 1.9s). | Low (0.5s - 1.2s). | Ultra-low (optimized vLLM scheduler). | Variable (5x - 30x slower if CPU offloaded). | Variable (governed by orchestrator overhead). |
| **Throughput Scaling** | Infinite (managed by provider rate limits). | High (auto-scaling node clusters). | Constrained by local GPU resource availability. | Single-concurrency bound (VRAM limited). | Dynamic (routes simple tasks to elastic tiers). |
| **Data Privacy** | Subject to provider data-use policies. | High (runs inside private cloud VPC). | Absolute (fully air-gapped deployments). | Absolute (local storage and computation). | Variable (requires strict regional routing rules). |
| **Hardware Burden** | Zero (fully outsourced). | Low (provisioned as SaaS container). | Very High (requires bare-metal GPU clusters). | Workstation hardware setup cost ($8.5k GPU cost). | High (requires managing API keys and GPU nodes). |
| **Observability** | Restricted to provider API telemetry. | Medium (limited to serving envelope). | Complete (direct access to logit distributions). | Complete (local diagnostic access). | Fragmented (demands unified routing traces). |
| **Total Cost of Ownership** | High at scale (linear per-token pricing). | Medium (provisioned infrastructure cost). | High CAPEX, highly efficient at high continuous load. | Low CAPEX (one-time workstation purchase). | Optimized (minimizes premium execution fees). |
| **Vendor Lock-in** | High (proprietary API models). | Low (migratable to any cloud host). | Zero (weights run on standard hardware). | Zero (runs on consumer or workstation silicon). | Low (modular integration of providers). |

### Physical GPU Arithmetic and Memory Profiling

Running open-weight or self-hosted models (e.g., Llama 3.3 70B, DeepSeek-V3.2 / R1) requires precise physical VRAM mapping to prevent out-of-memory (OOM) crashes or slow CPU offloading.

#### VRAM Allocation Formula

The total physical VRAM required to serve a model at inference is approximated as:

```text
V_total ≈ (P * B_param) * 1.18 + V_kv
```
where P is the parameter count in billions, B_param is the precision footprint in bytes per parameter (2 for FP16, 1 for FP8, 0.5 for INT4), 1.18 represents an 18% safety margin for activations and framework overhead, and V_kv is the memory allocated to the KV cache pool.

#### Mixture-of-Experts (MoE) VRAM Trap

In MoE architectures, the active parameter count (which dictates inference speed) is significantly smaller than the total parameter count. However, **all parameters must be loaded into VRAM** to execute inference. For example, DeepSeek R1 has 671B total parameters and activates 37B per token. At INT4 quantization (0.5 bytes/parameter), the weights plus 18% runtime overhead require:

```text
V_weights ≈ (671 * 0.5) * 1.18 = 395.89 GB of VRAM
```
This requirement pushes MoE models out of workstation reach and requires multi-GPU datacenter clusters, despite their fast active token generation.

#### KV Cache VRAM Overhead

The memory footprint of the KV cache increases linearly with context length and batch size:

```text
V_kv = 2 * N_layers * N_kv_heads * D_head * L_context * N_batch * B_element
```

For Llama 3.3 70B (`80` layers, `8` GQA KV heads, `128` head dimension) running in BF16 (`B_element = 2`):

```text
V_kv_per_1k = 2 * 80 * 8 * 128 * 1,024 * 1 * 2 = 335,544,320 bytes = 320.0 MiB (335.5 MB)
```

At `128K` context (`131,072` tokens) with `8` concurrent requests, the KV cache reaches `320.0 GiB` (`343.6 GB`), more than double the ~140 GB BF16 model weights. Architects using vLLM configure this via --gpu-memory-utilization (typically 0.90 to 0.95 on bare-metal instances) and adjust --max-model-len to prevent memory fragmentation and ensure scheduling stability.

### Legal Compliance and License Constraints

Model selection must be legally compliant. Open-weight models are governed by custom community licenses that restrict their usage.

#### Llama 3.3 Community License Agreement Analysis

Meta's Llama 3.3 community license allows commercial use but contains several strict conditions:

* **Litigation Trigger:** If an organization initiates intellectual property litigation against Meta, the license is immediately terminated.
* **Acceptable Use Policy (AUP):** The license prohibits using the model for unlicensed professional practices (such as financial, legal, or medical operations).
* **Monthly Active User (MAU) Scale Limit:** Organizations with more than 700 million active users must request a custom commercial license from Meta.
* **Non-OSI Compliance:** Because of these restrictive usage conditions, the Open Source Initiative (OSI) does not classify Llama licenses as true open source, categorizing them instead as "open-weight" commercial licenses.

### Governance and License Fit Matrix

| Model | License Type | Commercial Restrictions | Output Data Use Constraints | Audit Controls | Provider Data Retention |
| :---- | :---- | :---- | :---- | :---- | :---- |
| **Llama 3.3** | Custom Community | Permissive; limited at 700M MAU and prohibited in unlicensed professional practices. | None; permits downstream fine-tuning of competing models. | None. | Zero if locally hosted. |
| **DeepSeek-V3.2 / R1** | MIT | None; fully open commercial use. | None. | None. | Zero if locally hosted. |
| **Mistral Large** | Mistral Research / Commercial | Restrictive on free tier; requires commercial agreements for production serving. | Prohibits competitive model distillation. | None. | Zero if locally hosted. |
| **Qwen 2.5** | Apache 2.0 / Custom | Permissive commercial use. | None. | None. | Zero if locally hosted. |
| **GPT-5.4** | Proprietary API | Restrained by API terms of service. | Strictly prohibits using outputs to train competitive models. | High; provider logs transactions for policy compliance. | Typically 30 days unless Enterprise zero-retention is signed. |

## Failure Tolerance and Risk Fit

Every model will eventually fail. A robust architecture must proactively categorize failures, establish detection methods, and design recovery paths.

### Failure Tolerance Profile

This profile outlines common model failures, indexing them by severity, detection complexity, recovery, and mitigation.

| Failure Mode | Severity | Detectability | Recoverability | Acceptable Contexts | Unacceptable Contexts | Mitigation Path |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| **Preamble Contamination** | Low | Very High | Automated | Creative ideation, unstructured search. | Automated schema parsers. | Strip non-JSON prefixes with regex. |
| **Malformed JSON** | High | High | Automated | High-tolerance logging systems. | API-integrated applications. | PDA constrained decoding masks. |
| **Tool argument mismatch** | Critical | High | Semi-automated | Exploratory sandbox trials. | Production database write transactions. | Schema verification before execution. |
| **Refusal Error** | High | High | Manual | Highly aligned internal checks. | General customer support interfaces. | Prompt tuning and system message refinement. |
| **Silent Deduction Drift** | Critical | Low | Manual | Brainstorming sessions. | Medical diagnostics or financial audits. | Multi-model consensus loops. |
| **Citation Hallucination** | High | Medium | Manual | Generic text summarization. | Legal drafting or policy QA. | Character-span verification filters. |
| **Prompt Injection** | Critical | Medium | Manual | Single-tenant applications. | Multi-tenant customer-facing bots. | Dedicated input-output safety classifiers. |

### Fail-Open versus Fail-Closed Strategy

Architectures must define a fallback strategy for every failure boundary:

* **Fail-Open (Optimistic):** Applied in low-risk contexts (such as creative brainstorming or content translation) where fluent, continuous generation is preferred over strict accuracy. When a validation check fails, the system logs the error but continues executing, relying on the user to catch mistakes.
* **Fail-Closed (Pessimistic):** Applied in high-risk contexts (such as financial auditing, healthcare documentation, or legal analysis) where incorrect outputs are unacceptable. When the system detects a failure (e.g., a schema mismatch, low confidence score, or ungrounded claim), it halts execution, rejects the output, and escalates to a human review queue.

## Portfolio Architecture, Routing, and Economics

Highly optimized production systems rarely rely on a single model. Instead, they use coordinated portfolios of specialized models to optimize accuracy, latency, and cost.

### Model Portfolio and Routing Map

This architecture maps tasks across a distributed portfolio, routing queries dynamically based on difficulty, risk, and structural needs.

```
+----------------------------------------------------------------------------------------------------+
|                              MODEL PORTFOLIO AND ROUTING MAP                                       |
+----------------------------------------------------------------------------------------------------+
|
|  Goal: route each request to the cheapest model that can satisfy capability, latency,
|  governance, and failure-tolerance requirements without creating avoidable retries.
|
|  [ Incoming Request ]
|        |
|        v
|  +------------------------------------------------------------------------------------------+
|  |                              Task Profile Interpreter                                    |
|  |                                                                                          |
|  |  Identify: task class | risk level | modality | context length | schema needs            |
|  |            tool-use complexity | latency SLA | cost ceiling | privacy constraints        |
|  +---------------------------------------------+--------------------------------------------+
|                                                |
|                                                v
|  +------------------------------------------------------------------------------------------+
|  |                              Pre-Generation Diagnostic Router                            |
|  |                                                                                          |
|  |  Decide route before expensive generation whenever possible.                             |
|  |                                                                                          |
|  |  Signals: semantic difficulty | required capability | failure tolerance | budget fit     |
|  |           deployment fit | data-residency fit | workload class                           |
|  +----------------------+----------------------+----------------------+---------------------+
|                         |                      |                      |
|                         v                      v                      v
|          +-------------------------+  +-----------------------+  +-----------------------------+
|          | Economy Route           |  | Premium Route         |  | Specialist Route            |
|          |                         |  |                       |  |                             |
|          | low-risk classification |  | research synthesis    |  | code / math / multimodal    |
|          | extraction              |  | complex reasoning     |  | structured output / tools   |
|          | simple drafting         |  | high-risk generation  |  | embedding / reranking       |
|          +-----------+-------------+  +-----------+-----------+  +-------------+---------------+
|                      |                            |                            |
|                      +----------------------------+----------------------------+
|                                                   |
|                                                   v
|  +------------------------------------------------------------------------------------------+
|  |                              First-Pass Execution                                        |
|  |                                                                                          |
|  |  Execute selected route with its assigned model and effort tier.                         |
|  +---------------------------------------------+--------------------------------------------+
|                                                |
|                                                v
|  +------------------------------------------------------------------------------------------+
|  |                              Validation Gate                                             |
|  |                                                                                          |
|  |  Check: schema validity | tool arguments | citation grounding | confidence signals       |
|  |         refusal behavior | policy compliance | semantic adequacy                         |
|  +---------------------------------------------+--------------------------------------------+
|                                                |
|                                      [ Validation Pass? ]
|                                         /                 \
|                                  Yes   /                   \   No
|                                       v                     v
|  +-----------------------------------------+   +--------------------------------------------+
|  | Return Valid Response                   |   | Failure Classifier                         |
|  | with trace, route ID, and model ID      |   |                                            |
|  +--------------------+--------------------+   | schema failure | low confidence            |
|                       |                        | semantic failure | tool error              |
|                       |                        | policy issue     | unsupported modality    |
|                       |                        +------------------+-------------------------+
|                       |                                           |
|                       |                                           v
|                       |                        +--------------------------------------------+
|                       |                        | Recovery Policy                            |
|                       |                        |                                            |
|                       |                        | fail-open  -> log and continue if low-risk |
|                       |                        | fail-closed -> escalate if high-risk       |
|                       |                        +------------------+-------------------------+
|                       |                                           |
|                       |                              +------------+-------------+
|                       |                              |                          |
|                       |                              v                          v
|                       |                 [ Stronger Model Retry ]      [ Human Review Queue ]
|                       |                              |                          |
|                       |                              v                          v
|                       |                 [ Re-validate output ]      [ Fail-Closed Resolution ]
|                       |                              |                           |
|                       +------------------------------+---------------------------+
|                                                      |
|                                                      v
|  +------------------------------------------------------------------------------------------+
|  |                              Telemetry and Economics Loop                                |
|  |                                                                                          |
|  |  Track: route hit rate | escalation rate | cost per success | latency | failure mode     |
|  |         schema adherence | tool success | human escalation frequency                     |
|  |                                                                                          |
|  |  Feed results back into routing thresholds, portfolio design, and MDR updates.           |
|  +------------------------------------------------------------------------------------------+
|
+----------------------------------------------------------------------------------------------------+
| Doctrine: route before generation when possible, validate after generation always, and only        |
| cascade when the failure rate is low enough to beat premium-direct economics.                      |
+----------------------------------------------------------------------------------------------------+
```

### Cascade Optimization and Routing Economics

System economics in 2026 are defined by the total cost per successful outcome rather than sticker price per token. Architects must analyze routing policies using structured economic formulas.

#### Cascade Routing Math

A model cascade routes an incoming query first to a cheap, low-capacity model (L), evaluates the model's confidence s_L, and escalates to a premium model (H) only if s_L falls below a threshold tau.
The expected cost of a two-model cascade is formulated as:

```text
E[C] = C_L + P(s_L < tau) * C_H
```

where `C_L` is the cost of the cheap model, `C_H` is the cost of the premium model, and `P(s_L < tau)` is the probability of escalation.
The expected system quality is:

```text
E[Q] = P(s_L >= tau) * Q_L(s_L >= tau) + P(s_L < tau) * Q_H(s_L < tau)
```
Model cascades are limited primarily by **structural cost**: the system must pay the cheap model's prefill and generation costs before making any escalation decision. If the escalation rate is high, the total cost can exceed the price of routing directly to the premium model.

#### Pre-Generation Diagnostic Routing

To bypass the structural costs of cascades, architects deploy semantic routers (e.g., AMRO-S, which uses a supervised fine-tuned small language model). This router evaluates the query's intent *before* any model execution, routing complex questions directly to the premium model.

#### Speculative Decoding as a Latency Optimization

Speculative decoding is a latency optimization that accelerates inference without changing the target model's output distribution.

* **How it works:** A small draft model (e.g., Llama 3.2 1B) rapidly proposes k candidate tokens, which are verified in parallel by the target model (e.g., Llama 3.3 70B) in a single forward pass.
* **Drafter Training (LK Losses):** Rather than traditional KL divergence training (which covers multiple modes and degrades draft accuracy), modern draft models are trained using Total Variation (TV) minimization or LK losses. This approach directly maximizes the token acceptance rate alpha, where:

```text
alpha = 1 - TV(p, q)
```

* **The Concurrency Trap:** Speculative decoding is highly effective when the server is memory-bandwidth-bound (typically batch size < 4 to 8), reducing latency by up to 3x. However, as concurrent batch size scales to 16 or 32, the GPU becomes compute-bound. The verification overhead of evaluating candidate tokens then consumes the latency savings, resulting in a 5% to 10% performance regression in high-traffic production environments.

### Routing Economics Framework

This framework compares routing protocols across critical performance and economic dimensions.

| Routing Protocol | Cost | Latency | Quality | Risk | Cacheability | Retry Behavior | Cost per Success |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| **Direct Route (Premium)** | High | Low | Maximum | Low | High | Minimal | Predictable |
| **Model Cascade** | Variable | Multi-stage | Balanced | Low | Low | Structural | High if escalated. |
| **Diagnostic Router** | Low | Unified | High | Medium | High | Isolated | Highly optimized. |
| **Speculative Routing** | High | Ultra-low | High | Low | High | Normal | Low (bandwidth-bound). |
| **Human Escalation** | Extreme | High | Absolute | None | None | Manual | High CAPEX burden. |

## Evaluation-Driven Selection

Static leaderboards provide initial candidate signals, but the final model selection must be decided by empirical testing on the system's actual workload.

### Model Selection Evaluation Harness

Architects must build a comprehensive, automated evaluation harness that runs candidate models through a representative, decontaminated test suite.

| Harness Component | Test Type | Target Metric | Production Target |
| :---- | :---- | :---- | :---- |
| **Golden Sets** | Regression Testing | Absolute Accuracy | Match baseline within +/- 0.5%. |
| **Adversarial Set** | Robustness check | Refusal/Jailbreak Rate | Zero safety failures. |
| **Needle-in-a-Haystack** | Retrieval Validation | Context Recall | >99% recall across the active window. |
| **Schema Test** | Constraint check | Syntactic Validity | 100% validation compliance. |
| **Tool Simulation** | Multi-agent execution | Trace Integrity | First-attempt success >90%. |
| **Multilingual Sweep** | Dialect evaluation | Translation Quality | BLEU score maintenance. |
| **Shadow Telemetry** | Parallel processing | Traffic Distribution | Match offline latency predictions. |

### Benchmark Interpretation Guide

Public benchmarks provide initial signal but are subject to structural limitations. Architects must evaluate them using specific guidelines.

#### Contamination, Saturated Ceilings, and the Task ID Flaw

Static knowledge tests (such as MMLU or MMLU-Pro) have largely saturated, with leading models clustering in a narrow 88% to 94% band where differences are mostly statistical noise.
Furthermore, static benchmarks are highly susceptible to **training set contamination**, where models memorize answers rather than demonstrate deductive capabilities. For example, audits of SWE-bench Verified (a subset of GitHub software issues) revealed that models could reproduce the correct code patches verbatim using only the task ID, showing that the model was retrieving the answer from memory rather than debugging.
To counter this, architects must prioritize dynamic, continuously updated benchmarks (such as SWE-ReBench or LiveBench) that source problems post-dating the models' training cutoff dates.

#### Harness Multipliers and the Verification Gap

In agentic benchmarks, the scaffold or harness (the code allowing the model to run files and execute tests) can swing scores by **10 to 20 percentage points** on the exact same model weights. For example, Claude Opus 4.5 achieves an impressive 80.9% score on SWE-bench Verified but drops to 45.9% on SWE-bench Pro—a 35-point collapse on the same weights when evaluating multi-file edits and longer contexts.

#### Random Matrix Theory and Dimensional Redundancy

Applying Random Matrix Theory (RMT) to the evaluation landscape shows that public benchmarks are highly redundant. For example, the 43 sub-tasks of the Open LLM Leaderboard compress down to an Effective Dimensionality (ED) of just 4.5, meaning the benchmark measures only a few distinct axes of capability.
Furthermore, benchmarks can exhibit conditional negative correlations:

```text
rho(MATH, MuSR) = -0.635
rho(GPQA, MATH) = -0.340
```
This indicates that models optimized to maximize scores on one specific capability (like mathematical deduction) can show regressions in other areas (such as multi-step spatial reasoning), proving that there is no single "best" model for all workloads.

### Benchmark Performance Guide

| Benchmark | Target Capability | Saturated Ceiling | Production Gap | Harness Dependency |
| :---- | :---- | :---- | :---- | :---- |
| **MMLU / MMLU-Pro** | General knowledge | Saturated (>90%). | Low correlation to narrow domains. | Low; straightforward multi-choice. |
| **GPQA Diamond** | Scientific deduction | High (>94%). | Fails to measure layout comprehension. | Low; multiple-choice extraction. |
| **HLE (Humanity's Last Exam)** | Advanced deduction | Low (<55%). | Early stages; limited domain coverage. | Low; short-answer parsing. |
| **SWE-bench Verified** | Repository coding | Saturated (>85%). | High risk of task-ID contamination. | High; agent scaffolding swings score. |
| **SWE-bench Pro** | Multi-file development | Active (<65%). | Best simulation of software engineering. | Extreme; harness controls context. |
| **Terminal-Bench 2.0** | CLI command control | Active (<70%). | Excellent command execution proxy. | High; requires active terminal host. |

## Doctrinal Artifacts and Architecture Standards

System choices must be formally documented to ensure long-term traceability, compliance, and regression management.

### Model Decision Record (MDR) Template

Architects must complete this standardized record for every production model transition:

```markdown
# Model Decision Record (MDR)

## 1. Context and Problem Statement

* Describe the specific task graph node and its cognitive requirements.
* Detail the system constraints (latency SLAs, cost targets, privacy requirements).

## **2. Selected Model and Configuration**

* Selected Model Identifier:
* Deployment Topology:
* Core Parameters:
  * --gpu-memory-utilization: [e.g., 0.90]
  * --max-model-len: [e.g., 32768]
  * --enable-chunked-prefill: [e.g., true]

## **3. Evaluation Evidence**

* Golden Set Accuracy Score: [e.g., 84.2%]
* Structured-Output Validity Rate: [e.g., 100% via XGrammar]
* Target Latency P95: [e.g., 820ms]
* Benchmark References:

## **4. Rejected Alternatives and Rationale**

* Alternative A:
  * Rejection Reason: Exceeded cost boundaries and violated regional data residency rules.
* Alternative B:
  * Rejection Reason: Insufficient instruction following on nested schemas.

## **5. Failure Tolerance and Risk Mitigation**

* Anticipated Failure: Malformed JSON output.
  * Mitigation: Engine-level PDA constrained decoding mask.
* Anticipated Failure: Silent extraction omission.
  * Mitigation: Secondary evaluation schema parsing with fail-closed human escalation.

## **6. Execution Economics**

* Estimated Prefill Cost (per 1,000 queries): [e.g., $1.20]
* Estimated Generation Cost (per 1,000 queries): [e.g., $2.40]
* Estimated Total Cost Per Successful Outcome: [e.g., $0.0036]

## **7. Lifecycle and Rollout Plan**

* Rollout Strategy: Shadow route 1% of live traffic for 72 hours, scaling to 10% canary.
* Rollback Trigger: Error rate > 0.5%, P95 latency > 1.2s, or security injection detection.
* Reconsideration Conditions: Release of decontaminated open-weight models in the same size class.
```

### Selection Failure Modes and Anti-Patterns

* **Leaderboard Shopping:** Selecting a model based solely on headline scores on saturated, contaminated benchmarks (e.g., MMLU), ignoring task-specific performance and deployment constraints.
* **The Single Model Monolith:** Forcing one general-purpose model to execute every node in a complex task graph, leading to high latencies and excessive costs.
* **The Speculative Concurrency Trap:** Enabling speculative decoding in high-throughput production environments (batch size > 16) without verifying if the GPU has transitioned to a compute-bound state, resulting in performance regressions.
* **Unverified Long-Context Stuffing:** Assuming a model's long-context window maintains high retrieval accuracy near the middle of the window without running needle-in-a-haystack or citation tests.
* **FSM Cold-Start Latency:** Deploying Outlines-style FSM schemas in latency-sensitive APIs without pre-compiling and caching the target schema, causing latency spikes.
* **Unintentional Tokenizer Drift:** Swapping models without verifying if the new tokenizer maps the same input text to a larger number of tokens, which can increase nominal token costs by 10% to 35% under the same pricing tier.

### Evaluation and Observability Guidance

To maintain system margins and detect performance drift, production systems must continuously monitor these operational metrics:

* **Task Success Rate:** The percentage of model completions that successfully complete the downstream workflow without requiring retries or human intervention.
* **First-Attempt Schema Adherence:** The rate at which the raw model output matches the targeted JSON schema, verifying the efficiency of schema enforcement.
* **Cost Per Successful Outcome:** The total cost of execution—including prefill, generation, caching, retries, and human validation—divided by the rate of valid outputs.
* **TTFT (Time-to-First-Token) Distribution:** Latency tracking (P50, P90, P99) of the model's initial response time.
* **Inter-Token Latency:** The average generation time per token, tracking server load and scheduler efficiency.
* **Citation Grounding Score:** The percentage of output claims that are directly supported by verifiable character-spans in the source documents.
* **Refusal and Escalation Rate:** The frequency with which the model refuses requests or escalates queries to human review.
* **Tokenizer Compression Ratio:** The ratio of text characters to generated tokens, tracking tokenizer efficiency.

### Cross-Canon Handoff Map

Model selection does not exist in isolation. It serves as the bridge between model training, adaptation, serving, and system orchestration.

```
+------------------------------------------------------------------------------------------------+
|                                CROSS-CANON HANDOFF MAP                                         |
+------------------------------------------------------------------------------------------------+
|
|                     +------------------------------------------------------+
|                     | AI-ENG-G: MODEL SELECTION (THIS REPORT)              |
|                     | capability fit | deployment fit | failure tolerance  |
|                     | routing doctrine | portfolio design | MDR evidence   |
|                     +-------------------------------+----------------------+
|                                                     |
|          +------------------------------------------+---------------------------------------+
|          |                                          |                                       |
|          v                                          v                                       v
|  +-------------------------------+      +-------------------------------+      +-------------------------------+
|  | AI-ENG-H: MODEL ADAPTATION    |      | AI-ENG-I: LIFECYCLE CONTROL   |      | AI-ENG-J / K / L: RUNTIME     |
|  | fine-tuning | LoRA |          |      | registries | canaries |       |      | throughput | memory |         |
|  | distillation decisions        |      | rollback / promotion logic    |      | serving topology | routing    |
|  +---------------+---------------+      +---------------+---------------+      +---------------+---------------+
|                  |                                      |                                      |
|                  |                                      |                                      |
|                  v                                      v                                      v
|  +-------------------------------+      +-------------------------------+      +-------------------------------+
|  | AI-ENG-M: AGENTIC             |      | AI-ENG-N: TOOL CONTRACTS      |      | AI-ENG-W: FALLBACK CHAINS     |
|  | ORCHESTRATION                 |      | schemas | argument structure  |      | retries | recovery paths |    |
|  | task-model assignment         |      | tool-use reliability          |      | human escalation              |
|  +---------------+---------------+      +---------------+---------------+      +---------------+---------------+
|                  \                                      |                                      /
|                   \                                     |                                     /
|                    \                                    |                                    /
|                     \                                   |                                   /
|                      \                                  |                                  /
|                       +---------------------------------+---------------------------------+
|                                                         |
|                                                         v
|                                        +----------------------------------+
|                                        | AI-ENG-Z: TELEMETRY              |
|                                        | evals | observability | drift    |
|                                        | cost per success | routing traces|
|                                        +----------------------------------+
|
+------------------------------------------------------------------------------------------------+
| Handoff doctrine: model selection is the decision layer that exports deployment choices,       |
| routing policy, risk assumptions, MDR evidence, and operating targets to adaptation, lifecycle,|
| serving, tooling, fallback, and observability systems.                                         |
+------------------------------------------------------------------------------------------------+
```

| Downstream Canon Report | Ownership Intersection | Technical Input | Functional Dependency |
| :---- | :---- | :---- | :---- |
| **AI-ENG-H: Adaptation** | Capability alignment | Selected base model weights. | Defines if adaptation (fine-tuning, LoRA) is required to close gaps. |
| **AI-ENG-I: Lifecycle** | Transition management | Model Decision Record (MDR). | Establishes registry metadata, rollout speeds, and rollback triggers. |
| **AI-ENG-J/K/L: Runtime** | Inference execution | Serviced parameter configurations. | Controls KV cache size, continuous batching, and quantization. |
| **AI-ENG-M: Agentic** | Workflow orchestration | Task-to-Model Fit assignments. | Directs tool-use state loops and multi-agent coordination costs. |
| **AI-ENG-N: Tools** | Interface definition | Output schema configuration. | Governs function calling structures and argument parsing rules. |
| **AI-ENG-W: Fallbacks** | Resilience design | Failure Tolerance Profile. | Establishes the fallback path rules and human-in-the-loop triggers. |
| **AI-ENG-Z: Telemetry** | Observation monitoring | Selected performance targets. | Defines logging protocols, prompt caching ratios, and incident metrics. |

## Durable Principles of Model Selection

This report establishes five core, durable principles for model selection:

1. **Selection Over Ranking:** Never choose a model based on general leaderboard rankings. Always select models based on empirical validation against the system's specific task profile, latency SLAs, cost margins, and regulatory requirements.
2. **Physical Constraints Are Absolute:** Model capabilities are irrelevant if the model cannot run on target hardware. VRAM mapping, KV cache sizing, and serving concurrency limits must be mathematically verified before deployment.
3. **Active versus Total Memory Integrity:** In Mixture-of-Experts (MoE) architectures, active parameters dictate generation speed, but total parameters dictate the VRAM footprint. Architects must never confuse active token generation with actual physical memory requirements.
4. **Structure Before Inference:** Never rely on prompting alone to ensure structured output or tool compliance. Always implement native schema-enforced APIs or engine-level constrained decoding to guarantee format adherence.
5. **Design for Failure:** Every model will eventually fail. A robust architecture must define fail-open or fail-closed recovery paths and implement automated validation layers to catch errors before they propagate downstream.

## Primary Anchor Bibliography

- An, Z., Bai, H., Liu, Z., Li, D., & Barsoum, E. (2025). *PARD: Accelerating LLM Inference with Low-Cost Parallel Draft Model Adaptation*. arXiv:2504.18583. https://arxiv.org/abs/2504.18583
- Bouchard, D. (2026). *Is Escalation Worth It? A Decision-Theoretic Characterization of LLM Cascades*. arXiv:2605.06350. https://arxiv.org/abs/2605.06350
- Cruz, C. (2026). *ATLAS-RTC: Closing the Loop on LLM Agent Output with Token-Level Runtime Control*. arXiv:2603.27905. https://arxiv.org/abs/2603.27905
- Dong, Y., Ruan, C. F., Cai, Y., Lai, R., Xu, Z., Zhao, Y., & Chen, T. (2025). *XGrammar: Flexible and Efficient Structured Generation Engine for Large Language Models*. Proceedings of MLSys 2025, arXiv:2411.15100. https://arxiv.org/abs/2411.15100
- Geng, S., Cooper, H., Moskal, M., Jenkins, S., Berman, J., Ranchin, N., West, R., Horvitz, E., & Nori, H. (2025). *Generating Structured Outputs from Language Models: Benchmark and Studies (JSONSchemaBench)*. arXiv:2501.10868. https://arxiv.org/abs/2501.10868
- Kong, L., Flynn, M., Peng, M., Shavit, N., Kurtz, M., & Marques, A. (2026). *An Interpretable Latency Model for Speculative Decoding in LLM Serving*. arXiv:2605.15051. https://arxiv.org/abs/2605.15051
- Kwon, W., Li, Z., Zhuang, S., Sheng, Y., Zheng, L., Yu, C. H., Gonzalez, J. E., Zhang, H., & Stoica, I. (2023). *Efficient Memory Management for Large Language Model Serving with PagedAttention*. Proceedings of ACM SOSP 2023. https://arxiv.org/abs/2309.06180
- Leviathan, Y., Kalman, M., & Matias, Y. (2023). *Fast Inference from Transformers via Speculative Decoding*. Proceedings of ICML 2023. https://arxiv.org/abs/2211.17192
- Meta AI. (2024). *Llama 3.3 70B Instruct Model Card & Community License Agreement*. Hugging Face. https://huggingface.co/meta-llama/Llama-3.3-70B-Instruct
- Moslem, Y., & Kelleher, J. D. (2026). *Dynamic Model Routing and Cascading for Efficient LLM Inference: A Survey*. arXiv:2603.04445. https://arxiv.org/abs/2603.04445
- Sha, T., & Zhao, S. (2026). *BenchScope: How Many Independent Signals Does Your Benchmark Provide?* arXiv:2603.29357. https://arxiv.org/abs/2603.29357

---

## Attribution

Part of **Stunspot’s Guide to AI Systems** — *The AI Engineering Systems Canon*.

Created by **Sam “stunspot” Walker** / **Collaborative Dynamics**.

Repository: https://github.com/Stunspot/stunspots-guide-to-ai-systems  
Stunspot: https://stunspot.com  
Collaborative Dynamics: https://www.collaborative-dynamics.com  
Discord: https://discord.gg/stunspot  

Licensed under **CC BY 4.0** unless otherwise stated.  
Commercial use, resale, paid redistribution, inclusion in commercial training products, and incorporation into paid knowledge-base products are permitted under CC BY 4.0 with appropriate attribution; no separate permission is required.

[← Back to Canon Map](../canon-map.md)
