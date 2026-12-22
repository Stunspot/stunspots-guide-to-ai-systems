# Stunspot’s Guide to AI Systems — Volume 3: Model Lifecycle and Adaptation (G–I)

**Contents — Volume 3 (G–I)**

- [AI-ENG-G — Model Selection - Capability Fit, Deployment Fit & Failure Tolerance](#ai-eng-g--model-selection---capability-fit-deployment-fit--failure-tolerance)
- [AI-ENG-H — Model Adaptation - Fine-Tuning, LoRA, Preference Tuning & Distillation](#ai-eng-h--model-adaptation---fine-tuning-lora-preference-tuning--distillation)
- [AI-ENG-I — Regression Control - Model Registries, Rollouts & Behavioral Drift](#ai-eng-i--regression-control---model-registries-rollouts--behavioral-drift)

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
* **Drafter Training (LK Losses):** Rather than traditional KL divergence training (which covers multiple modes and degrades draft accuracy), modern draft models are trained using Total Variation (TV) minimization or LK losses. This approach directly maximizes the token acceptance rate alpha 32, where:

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

# AI-ENG-H — Model Adaptation - Fine-Tuning, LoRA, Preference Tuning & Distillation

Model adaptation represents the most high-leverage and mathematically invasive layer of the model steering stack. While prompt engineering, in-context examples, context construction, retrieval-augmented generation (RAG), tool interfaces, and output validation enforce constraints at inference time, adaptation alters the underlying parameters or probability distributions of the neural network. In accordance with the steering doctrine established in the engineering canon, adaptation must be treated as a diagnosed behavioral intervention rather than a default capability patch.

The governing engineering doctrine dictates: **Adapt behavior when the desired behavior is stable, repeated, measurable, and poorly served by lighter steering layers; keep volatile knowledge, permissions, live state, and source-grounded facts outside the weights.**

Lighter steering layers operate on the activation space of the model, steering its attention over dynamic context. When the target behavior is highly volatile—such as pricing sheets, inventory counts, user permissions, or live news—encoding this information into parameters through model training guarantees rapid factual obsolescence, weight rot, and security leakage across tenant boundaries. Conversely, when the target behavior is structurally stable, highly repeated, and quantifiable—such as generating domain-specific schemas, mapping standardized tool parameters, enforcing syntactic or stylistic invariants, or executing complex multi-step logical operations—adaptation becomes the most computationally efficient and robust intervention.

The critical architectural boundary lies between knowledge and behavior. Volatile, factual, and permission-sensitive facts belong in context compilation, dynamic retrieval pipelines, or real-time tool lookups. Stable, procedural, stylistic, and formatted behaviors belong in the weights. Attempting to solve knowledge gaps with weight modification leads to memorization pathologies, catastrophic forgetting, and severe out-of-domain regression. Conversely, attempting to solve behavioral, stylistic, or formatting gaps solely with prompts bloats the token context window, degrades inference latency, increases cost-per-success, and introduces high-variance failures at the production edge.

## Conceptual Glossary

To establish a structurally durable nomenclature for the model adaptation lifecycle, the following terms are mathematically and operationally defined:

| Term | Formal Representation / Mechanism | Operational Definition | System Impact |
| :---- | :---- | :---- | :---- |
| **Model Adaptation** | `f_theta -> f_{theta + delta_theta}` | The disciplined modification, specialization, alignment, or compression of model behavior through optimization algorithms that alter parameter states or output logit distributions to satisfy a stable task envelope. | Shuts down runtime variance, reduces prompt overhead, and locks in domain formatting. |
| **Supervised Fine-Tuning (SFT)** | `L_SFT(theta) = -sum log P_theta(y_t ; x, y_{<t})` | Updating all model weights by computing gradients over a labeled corpus of prompt-response pairs using an autoregressive cross-entropy loss function. | Establishes deep domain formatting and task patterns; high optimizer memory cost and catastrophic-forgetting risk. |
| **Instruction Tuning** | Formatted as explicit instruction-response structures | A specialized form of SFT where the training data is structured as instructions and multi-turn dialogues, shifting the model from next-token completion to conversational task-following behavior. | Restructures attention allocation; makes the model highly receptive to zero-shot task framing. |
| **Low-Rank Adaptation (LoRA)** | `W = W_0 + (alpha / r) * B * A` | A parameter-efficient fine-tuning technique that freezes pre-trained weights `W_0 ∈ R^(d_out × d_in)` and injects trainable low-rank matrices `A ∈ R^(r × d_in)` and `B ∈ R^(d_out × r)` (`r * (d_in + d_out)` trainable parameters, `r << min(d_in, d_out)`). | Decreases GPU training memory footprint by up to 3x; allows dynamic, low-overhead adapter swapping at inference. |
| **Quantized Low-Rank Adaptation (QLoRA)** | Quantization of base weights to NF4 with double quantization | An adaptation of LoRA where the base model is quantized to 4-bit NormalFloat (NF4) while adapter matrices and backprop computations run in higher precision (BF16). | Lowers VRAM requirements of fine-tuning by up to 4x, enabling training of large models on commodity hardware with minimal precision loss. |
| **Adapter** | Modular parameter deltas `delta_W = (alpha / r) * B * A` | A modular, lightweight set of trainable parameters that can be dynamically loaded, swapped, or merged into a frozen base model at runtime to alter its behavior. | Decouples base capability from specialized domain execution, simplifying multi-tenant serving. |
| **Adapter Merge** | `W_merged = W_0 + (alpha / r) * B * A` | The physical consolidation of adapter weights directly into the base model weights, eliminating runtime adapter overhead. | Removes adapter lookup overhead, but permanently fuses behavior and destroys multi-tenant adapter modularity. |
| **Preference Tuning** | Policy optimization based on a relative preference signal | Programmatic alignment of model outputs with comparative utility signals, optimizing the policy to favor preferred completions over dispreferred ones. | Controls brand safety, shapes conversational tone, and mitigates toxic or adversarial completions. |
| **Reinforcement Learning from Human Feedback (RLHF)** | Actor-Critic optimization against a learned reward r_phi(x, y) | An online alignment framework that trains a scalar reward model on human preferences and optimizes the policy using reinforcement learning (e.g., PPO) with a KL penalty. | High capability for long-tail alignment, but presents high training instability and massive infrastructure overhead. |
| **Direct Preference Optimization (DPO)** | Sigmoid-wrapped log-ratio objective | An offline alignment method that parameterizes the reward function directly through the policy's log-probabilities, bypassing explicit reward modeling. | Simplifies preference optimization to a supervised loss; prone to over-fitting and logit saturation. |
| **Identity Preference Optimization (IPO)** | Margin-regularized quadratic preference loss | An offline preference optimization variant that adds a quadratic regularization term to the DPO loss. | Prevents premature logit saturation and reduces model overfitting to noisy preference labels without early stopping. |
| **Kahneman-Tversky Optimization (KTO)** | Prospect-theory utility maximization | An alignment loss that optimizes a policy using independent binary desirability labels (good vs. bad) rather than paired preferences, modeling human loss aversion asymmetrically. | Operates on abundant, unpaired telemetry data (thumbs-up / thumbs-down); handles extreme dataset imbalances exceptionally well. |
| **Domain Adaptation** | Continual Pre-Training (CPT) on raw corpus | Shifting a model's linguistic, semantic, and structural representations toward a specialized industry or technical domain. | Deepens domain-specific conceptual understanding; carries extreme risks of catastrophic forgetting. |
| **Synthetic Data** | Programmatic or teacher-generated text sequences | Labeled text or structured structures generated by foundational frontier models, simulators, or rule-based templates used to bootstrap training corpora. | Solves cold-start data scarcity; risks introducing teacher errors and synthetic monoculture. |
| **Distillation** | Student matches softened teacher output distributions | The compression of behavioral, logical, or structural capabilities from a highly parameterized teacher model into a compact student model. | Dramatically improves system margins, delivering up to 30x cost reduction and 4x faster inference times. |
| **Teacher Model** | High-capacity model (e.g., 70B+ parameters) | A large, highly capable model used to generate high-fidelity targets, reasoning traces, or soft logit distributions for student training. | Serves as the golden source of capability, but represents a significant compute bottleneck during generation. |
| **Student Model** | Highly compact model (e.g., 1B to 8B parameters) | A highly compact model optimized via supervised learning or distillation objectives to replicate the teacher's task performance. | Delivers massive deployment efficiency, low memory footprint, and edge-run capability. |
| **Catastrophic Forgetting** | Weight shifts overwrite base model distributions | The rapid degradation of a model's pre-trained general capabilities, factual knowledge, or reasoning skills during sequential fine-tuning. | Degrades downstream multi-task utility, rendering the model useless for out-of-domain tasks. |
| **Style Overfit** | Over-optimization of length and formatting parameters | A training pathology where a model learns superficial structural features or length distributions of a training set instead of semantic patterns. | Degrades generation quality, causing the model to output empty verbosity or copy instruction formats blindly. |
| **Training-Data Contamination** | Overlap between training data and evaluation sets | The accidental or intentional inclusion of evaluation benchmark sets within the pre-training or fine-tuning corpus. | Artificially inflates evaluation metrics, destroying the diagnostic validity of standard benchmarks. |
| **Adaptation Artifact** | Bundled configuration, weights, and lineage data | The complete, version-controlled package resulting from an adaptation run, including weights, configs, tokenizer changes, and eval status. | Ensures reproducible rollouts, safe serving, and auditable governance paths across the model lifecycle. |

## The Adaptation Decision Ladder

A disciplined engineering organization does not default to model training. Before introducing the overhead of weight optimization, practitioners must traverse the Adaptation Decision Ladder. This framework ensures that lighter, more reversible, and cheaper interventions are systematically exhausted before allocating compute resources to parameter modification.

| Step | Intervention | Behavior Change Depth | Reversibility | Iteration Speed | Data Burden | Cost Profile | Latency Impact | Auditability | Deployment Complexity | Regression Risk |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| 1 | **Prompt Revision** | Superficial | Instantaneous | Minutes | None | Negligible | O(1) increase | High | Zero | Negligible |
| 2 | **Examples (Few-Shot)** | Contextual | Instantaneous | Minutes | 3-10 exemplars | Very Low | Linear with prompt tokens | High | Zero | Low |
| 3 | **Harness Changes** | Boundary-level | Instantaneous | Hours | None | Low | Minor overhead | High | Low | Low |
| 4 | **Structured Outputs** | Syntactic | High (Deterministic) | Hours | JSON Schema | Low | Minimal (constrained sampling) | High | Low | Low |
| 5 | **Validators** | Execution-level | High (Hard stop) | Hours | Code schemas | Low | Millisecond overhead | High | Low | Low |
| 6 | **Retrieval-Augmented Gen.** | Knowledge-level | Decoupled | Days | Unstructured docs | Moderate (index build) | Linear with retrieved chunks | Extremely High | Moderate (vector DB) | Low (No weight drift) |
| 7 | **Memory** | User State Tenure | Decoupled | Days | Structured memory logs | Moderate | Linear with memory context | High | Moderate | Low |
| 8 | **Tools** | Action-level | Decoupled | Days | API definitions | Moderate | Multi-step invocation | High | High (agent framework) | Low |
| 9 | **Routing** | Semantic Redirection | Decoupled | Days | Classification heuristics | Low | Millisecond routing check | High | Moderate | Low |
| 10 | **Model Selection** | Capability-level | High | Days | Evaluation sets | Moderate | Variable (swap-dependent) | High | High (router node) | Low |
| 11 | **Supervised Fine-Tuning** | Deep Parameter | Irreversible | Weeks | 10^3 - 10^5 pairs | High | Zero | Low | High (Discrete artifact) | High |
| 12 | **LoRA / QLoRA** | Weight-level | High (unloadable) | Days to Weeks | 10^2 - 10^4 pairs | Moderate | Near-zero (with Punica/SGMV) | Moderate | High (Multi-adapter server) | Moderate |
| 13 | **Preference Tuning** | Logit Alignment | Irreversible | Weeks to Months | 10^3 - 10^4 pairwise tags | High | Zero | Low | High | Extremely High |
| 14 | **Distillation** | Architectural | Irreversible | Months | 10^5 - 10^6 teacher outputs | Extremely High (initially) | Massive Reduction (5-30x savings) | Low | High (New student artifact) | High |
| 15 | **No Adaptation** | None | N/A | N/A | None | Zero | None | N/A | Zero | None |

## Behavior Gap Diagnostic

To determine the appropriate entry point on the Adaptation Decision Ladder, the system architect must perform a structural root-cause analysis of the system failure.

| Failure Category | Recommended Intervention | Root-Cause Mechanism | Justification & Operational Guardrails |
| :---- | :---- | :---- | :---- |
| **Prompt/Harness Gap** | Restructure prompt schemas, configure system prompt boundaries, or down-select to a more capable foundation model. | The base model's pre-trained attention context or instruction-following limits are exceeded by the target task complexity. | Bloated prompts increase time-to-first-token (TTFT) and degrade system margins; verification of prompt boundaries must precede training. |
| **Context Gap** | Implement contextual summarization pipelines, context pruning, or dynamic system context adjustment. | The model lacks runtime access to high-density user, project, or system configuration states. | Context size behaves as a volatile runtime memory window; injecting data dynamically minimizes representation drift. |
| **Retrieval Gap** | Expand vector database coverage, integrate hybrid semantic-keyword indexing, or configure query re-writing loops. | The target task demands accurate recall of volatile domain entities or historical documents completely absent from pre-training. | Keeping factual content out of weights prevents factual obsolescence, reduces hallucination rates, and preserves model utility. |
| **Tool Gap** | Map runtime API specifications dynamically into the model's tool call slots; implement programmatic parameter checking. | The model is forced to perform calculations, transaction state transitions, or database reads via raw autoregressive generation. | Weights cannot handle real-time calculations or transactions; exposing secure sandboxed APIs enforces deterministic execution boundaries. |
| **Schema Gap** | Integrate structured output engines (e.g., Outlines, Instructor) to constrain sampling token-by-token. | Autoregressive decoding lacks native state-transition constraints, causing minor sampling errors to break syntax formats. | Constrained decoding via logit masking guarantees syntactical validity deterministically without the expense of model training. |
| **Model Selection Gap** | Execute comprehensive zero-shot benchmarks; replace current model with a higher-parameter foundation checkpoint. | The core model's parameter capacity is fundamentally insufficient for the reasoning or semantic depth of the task. | Upgrading the base checkpoint establishes a stronger foundation of reasoning, directly improving downstream task performance. |
| **Evaluation Gap** | Build automated multi-dimensional eval suites (e.g., LLM-as-a-Judge, unit assertion tests) with high-confidence rubrics. | The lack of a high-fidelity evaluation framework makes it impossible to distinguish genuine capability decay from random generation noise. | Attempting model training without a stable, automated evaluation baseline is a critical failure that guarantees regression. |
| **Product/Workflow Gap** | Re-engineer the application logic; decompose the single complex query into a deterministic multi-step agent chain. | The application attempts to solve a complex, multi-variable business workflow with a single, massive autoregressive call. | Decomposing workflows into isolated, deterministic state machines reduces the capability burden on the underlying language model. |
| **Adaptation Gap** | Execute Supervised Fine-Tuning or LoRA training over a curated, verified dataset of input-output pairs. | The target behavior requires deeply specialized formatting, custom syntax structures, or unique styles absent from pre-training. | Training modifies the model's behavioral heuristics, allowing it to execute deep structural mappings with minimal context bloat. |

## Adaptation Method Matrix

When adaptation is diagnosed as the required intervention, the choice of method must balance task-specific capability requirements against infrastructure and operational constraints.

| Method | Ideal Use Case | Required Data | Training Complexity | Infrastructure Burden | Behavioral Depth | Failure Risk | Evaluation Requirements |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| **Supervised Fine-Tuning** | Mastering domain-specific styles, specialized classifications, or highly repetitive output structural patterns. | 10^3 - 10^5 highly curated prompt-response pairs with perfect formatting. | Moderate (standard cross-entropy optimization). | High (requires full parameter gradient tracking and optimizer memory). | Deep structural behavior shift; alters core attention weight profiles. | High (susceptible to catastrophic forgetting and style overfit). | Comprehensive held-out task evals, general reasoning tests, and safety checks. |
| **Instruction Tuning** | Aligning raw base models to conversational dialog patterns and multi-turn instruction following. | 10^4 - 10^5 diverse instruction-response sequences across multiple tasks. | Moderate to High (requires careful masking of instruction tokens). | High (requires multi-node distributed training for parameter scale). | Moderate to High (restructures conversational attention bounds). | Moderate (risks collapsing zero-shot out-of-domain performance). | Dialogue adherence, constraint checking, and general benchmark tracking. |
| **LoRA** | Specialized task adaptation under strict hardware, VRAM, or multi-tenant serving constraints. | 10^2 - 10^4 target task examples; highly efficient in low-data regimes. | Low to Moderate (hyperparameter tuning of r and alpha is highly sensitive). | Low (base weights frozen; only low-rank matrices are optimized). | Moderate (constrained to the low-rank update subspace). | Low to Moderate (acts as a strong regularizer, minimizing forgetting). | Held-out target evaluations, prompt template dependency validation. |
| **QLoRA** | Specialized training of highly parameterized models on constrained, commodity single-GPU hardware. | 10^2 - 10^4 target task examples; maps identically to LoRA data footprints. | Moderate (requires fused quantization-dequantization pipelines). | Extremely Low (quantizes base model to 4-bit NF4 with double quantization). | Moderate (identical behavioral footprint to standard LoRA updates). | Low to Moderate (minor precision losses during on-the-fly dequantization). | Identical to LoRA; requires runtime latency tracking. |
| **Preference Tuning** | Brand alignment, tone shaping, safety guardrail enforcement, and conversational quality tuning. | 10^3 - 10^4 pairwise chosen/rejected records or pointwise utility labels. | Extremely High (susceptible to gradient explosion, policy collapse). | Moderate to High (requires reference model tracking and policy rollouts). | Superficial logit alignment; modifies probability boundaries. | High (over-optimization, reward hacking, loss of reasoning). | Held-out preference evaluations, adversarial safety red-teaming. |
| **Domain Adaptation** | Infusing specialized language styles, acronyms, or deep reasoning patterns into pre-training. | 10^8 - 10^10 raw, domain-specific text tokens (Continued Pre-Training). | High (requires custom learning rate schedules and packing algorithms). | Massive (requires high-throughput multi-GPU pre-training clusters). | Deep representation shift; reshapes the core latent semantic space. | Extremely High (erodes general world knowledge and reasoning). | Standard pre-training benchmarks, general reasoning, domain-specific cloze tests. |
| **Synthetic Data Gen.** | Expanding training coverage for low-frequency edge cases or bootstrapping data-scarce domains. | Highly capable teacher seed prompts; template-driven simulation models. | Low to Moderate (computational complexity is concentrated at inference). | Low (requires inference execution infrastructure for the teacher model). | N/A (this is a data curation and synthesis method). | High (risks introducing teacher errors and synthetic monoculture). | Diversity metrics, hallucination audits, compiler/sandbox verification. |
| **Distillation** | Compressing expensive frontier model capabilities into compact, low-latency deployment artifacts. | 10^5 - 10^6 high-fidelity teacher completions, soft logits, or reasoning traces. | High (requires joint student-teacher validation and logit-matching code). | High (requires hosting both student and teacher during data generation). | Deep architectural compression; alters parameter efficiency. | High (student parameter limits may trigger a capacity gap collapse). | Massive regression suites, comparative student-teacher performance tracking. |

### SFT vs. Parameter-Efficient Adaptation (LoRA)

Full parameter fine-tuning (FFT) updates all parameters of the network by calculating gradients over a target dataset `D = {(x_i, y_i)}` using the standard autoregressive cross-entropy loss:

```text
L_SFT(theta) = -sum_{i=1}^{|D|} sum_{t=1}^{|y_i|} log P_theta(y_{i,t} | x_i, y_{i,<t})
```

SFT is highly effective for establishing target styles, domain formatting, and structured task patterns. However, full parameter fine-tuning requires keeping FP32 master weights, gradients, and AdamW first/second moments in GPU memory (roughly 16 bytes per parameter in mixed precision—up to 8x the FP16 weight footprint).
To bypass this memory wall, Low-Rank Adaptation (LoRA) freezes the pre-trained weight matrix `W_0 ∈ R^(d_out × d_in)` and represents the weight update `delta_W` through a low-rank decomposition:

```text
W_adapted = W_0 + delta_W = W_0 + (alpha / r) * B * A
```

where `B ∈ R^(d_out × r)` and `A ∈ R^(r × d_in)` are trainable parameters (introducing `d_in * r + r * d_out = r * (d_in + d_out)` trainable parameters per adapted matrix, compared to `d_out * d_in` for full fine-tuning), `r << min(d_in, d_out)` is the rank hyperparameter, and `alpha` is a scaling constant. The matrix `A` is initialized from a random Gaussian (or Kaiming uniform) distribution and `B` is initialized to zero, ensuring `delta_W = 0` at initialization so pre-trained behavior is preserved.
To optimize memory efficiency further, Quantized Low-Rank Adaptation (QLoRA) introduces three core architectural innovations:

1. **NormalFloat 4 (NF4)**: An information-theoretically optimal 4-bit data type engineered specifically for zero-centered normally distributed weights. Following Dettmers et al. (NeurIPS 2023), NF4 allocates 16 quantile levels asymmetrically—7 negative bins over `[delta, 0.5]`, exact `0`, and 8 positive bins over `[0.5, 1 - delta]` with offset `delta = 0.5 * (1/32 + 1/30)` to avoid infinite tail quantiles at `Q_X(0)` and `Q_X(1)`—then normalizes the codebook to `[-1, 1]`.
2. **Double Quantization (DQ)**: Quantizing the per-block quantization scales themselves. QLoRA quantizes FP32 scaling constants per block of 64 weights into FP8 scales with a second-level block size of 256, reducing scale overhead from `32 bits / 64 = 0.50` bits per parameter to `8.125 bits / 64 = 0.127` bits per parameter (`8 + 32/256 = 8.125` bits per block of 64 weights).
3. **Paged Optimizers**: The dynamic offloading of optimizer states to CPU memory during memory spikes, preventing out-of-memory errors on high-batch training steps.

Empirical research establishes a critical performance-regularization trade-off between full fine-tuning (FFT) and LoRA.

* **Learning Capacity**: Full fine-tuning learns perturbations with an intrinsic rank that is 10x to 100x greater than standard LoRA configurations (r in {8, 16, 32}). Consequently, for complex continued pre-training (CPT) on highly technical domains like mathematics or computer programming, LoRA significantly underperforms full fine-tuning because the low-rank constraint restricts the model's ability to absorb novel linguistic structures and complex representation shifts.
* **Instruction Following**: In standard instruction fine-tuning (IFT) regimes (e.g., 10^5 samples), the performance gap between LoRA and FFT can be largely closed by scaling the rank r to higher dimensions (e.g., r >= 64, alpha = 128) and targeting all linear projections in the transformer architecture—including attention projections (W_q, W_k, W_v, W_o) and feedforward block projections (W_gate, W_up, W_down).
* **Generalization and Forgetting**: LoRA acts as a powerful regularizer. Because the base model weights W_0 remain frozen, LoRA prevents the model's pre-trained representation coordinates from collapsing. LoRA significantly mitigates catastrophic forgetting of out-of-domain knowledge compared to full fine-tuning and maintains a higher degree of generation diversity, preventing the token distribution from collapsing into a narrow subset of solutions.
* **Hyperparameter Sensitivity**: LoRA is highly sensitive to training hyperparameters. The critical parameters are, in order of decreasing sensitivity: Learning Rate -> Target Modules -> Rank (r) and Alpha (alpha).

## Preference Tuning Architectures

Preference tuning shifts the optimization target from imitating a target corpus to maximizing a comparative utility metric. Rather than asking "what token is most likely to follow?", preference optimization asks "which candidate completion is structurally, semantically, or safety-wise preferred?". This phase is critical for alignment, style control, toxicity reduction, and complex multi-turn conversational patterns.
Standard preference tuning assumes a dataset of prompt-response pairs D = {(x, y_w, y_l)}, where y_w represents the preferred (chosen) response and y_l represents the dispreferred (rejected) response. Traditionally, this was executed via Reinforcement Learning from Human Feedback (RLHF), which requires:

1. Training a scalar Reward Model `r_phi(x, y)` on pairwise preferences using the Bradley-Terry objective: `L_R(r_phi) = -E_{(x, y_w, y_l) ~ D} [ log sigma( r_phi(x, y_w) - r_phi(x, y_l) ) ]`
2. Optimizing the active policy pi_theta(y | x) against the frozen reward model r_phi using Actor-Critic PPO, while applying a Kullback-Leibler (KL) divergence penalty against a frozen reference policy pi_ref to prevent policy collapse:

```
Objective(theta) =
  E_{x ~ D, y ~ pi_theta}
  [
    r_phi(x, y)
    - beta * D_KL(
        pi_theta(y | x) || pi_ref(y | x)
      )
  ]

Where:
  pi_theta = active policy being optimized
  pi_ref   = frozen reference policy
  r_phi    = learned reward model
  beta     = KL penalty coefficient preventing policy collapse
```

PPO requires maintaining four distinct models in memory (Actor pi_theta, Critic, Reward r_phi, Reference pi_ref), leading to high training instability, complex hyperparameter tuning, and massive GPU infrastructure requirements.
To eliminate this complexity, Direct Preference Optimization (DPO) mathematically reparameterizes the Bradley-Terry reward function directly in terms of the policy's log-probabilities, bypassing the reward model and reinforcement learning loop entirely. The DPO loss is defined as:

```text
L_DPO(pi_theta; pi_ref) = -E_{(x, y_w, y_l) ~ D} [
  log sigma(
    beta * log(pi_theta(y_w | x) / pi_ref(y_w | x))
    - beta * log(pi_theta(y_l | x) / pi_ref(y_l | x))
  )
]
```

where `beta` controls the strength of the implicit KL penalty.
While computationally elegant, DPO exhibits distinct empirical vulnerabilities:

1. **Likelihood Inflation and Overfitting**: DPO maximizes the ratio of the chosen completion likelihood to the rejected completion likelihood. If left unregulated, the sigmoid loss function saturates quickly. Once the margin is satisfied, the gradient vanishes, allowing the policy to overfit by driving the absolute log-probabilities of both completions down or memorizing superficial patterns.
2. **Degradation of Reasoning**: Standard preference optimization pipelines frequently cause significant regressions on reasoning-heavy, mathematical, or code-generation tasks. This occurs because preference loss structures treat the output sequence holistically, punishing step-by-step correct rationalizations if the final token diverges slightly, whereas token-level credit assignment (such as GAE in PPO) is required for rigorous reasoning chains.

To address DPO's limitations, alternative frameworks have emerged:

### Identity Preference Optimization (IPO)

IPO introduces a quadratic regression objective directly over the log-probability ratio difference to prevent the policy from saturating and over-optimizing to noisy preference labels. Following Azar et al. (AISTATS 2024), the loss is formulated as:

```text
L_IPO(pi_theta; pi_ref) = E_{(x, y_w, y_l) ~ D} [
  (
    log(pi_theta(y_w | x) / pi_ref(y_w | x))
    - log(pi_theta(y_l | x) / pi_ref(y_l | x))
    - 1 / (2 * beta)
  )^2
]
```

By replacing the log-sigmoid objective with a squared error deviation from the finite target margin `1 / (2 * beta)`, IPO prevents unbounded logit saturation, regularizes the policy throughout training, and converges without fragile early stopping.

### Kahneman-Tversky Optimization (KTO)

KTO bypasses the requirement for paired preference data. Based on the asymmetrical value function of Kahneman and Tversky's prospect theory, KTO models human loss aversion directly using independent binary feedback (`y` desirable vs. undesirable for prompt `x`).
Following Ethayarajh et al. (ICML 2024), the KTO loss is formulated as:

```text
L_KTO(pi_theta; pi_ref) = E_{(x, y) ~ D} [ w(y) * (1 - sigma( s(y) * (r_theta(x, y) - z_0) )) ]
where:
  r_theta(x, y) = beta * log(pi_theta(y | x) / pi_ref(y | x))
  z_0           = E_{x' ~ D} [ beta * D_KL(pi_theta(. | x') || pi_ref(. | x')) ]
  s(y)          = +1 if y is desirable, -1 if y is undesirable
  w(y)          = lambda_D if y is desirable, lambda_U if y is undesirable
```

The sign flip `s(y)` increases log-likelihood ratios for desirable completions and decreases them for undesirable completions relative to the KL baseline `z_0`. To reflect loss aversion, `lambda_U` is weighted higher than `lambda_D` (e.g., `lambda_D = 1.0`, `lambda_U = 1.33` when class-balanced). KTO matches or exceeds DPO on many alignment tasks, tolerates heavily imbalanced binary telemetry (thumbs-up/thumbs-down logs), and avoids pairwise data collection.

### Group Relative Policy Optimization (GRPO)

For domains with deterministic or programmatic verifiers—such as mathematics, unit-tested code, and strict schema/tool tasks—**Group Relative Policy Optimization (GRPO)** (Shao et al., 2024; DeepSeek-R1, 2025) replaces the separate critic network of PPO with group-normalized empirical baselines. For each prompt `q`, the policy samples a group of `G` completions `{o_1, ..., o_G}`, scores each with a verifiable reward `r_i`, and computes group-relative advantages:

```text
A_i = (r_i - mean(r_1..r_G)) / (std(r_1..r_G) + eps)
```

By optimizing a clipped surrogate policy objective with an explicit KL penalty against `pi_ref`, GRPO cuts actor-critic training memory substantially while enabling reinforcement learning with verifiable rewards (RLVR) to improve multi-step reasoning without suffering the holistic sequence-level reasoning regressions common in offline DPO.

## Training Dataset Design Framework

A model adaptation run is only as robust as the corpus that defines it. Treating training data as an unstructured folder of examples is a severe systemic failure. A production training dataset must be engineered as a structured, governed database with precise taxonomic diversity and quality controls.

| Domain Component | Source Selection Protocols | Example Coverage Targets | Label Quality & Calibration Controls | Provenance & Redaction Rules | Known Blind Spots |
| :---- | :---- | :---- | :---- | :---- | :---- |
| **Specialized Domain Task (Positive Exemplars)** | Curate from production logs with verified successful execution; incorporate expert-generated golden responses. | **80% of total volume.** Target precise formatting, syntactic schemas, and stylistic invariants. | Establish explicit annotation guidelines; enforce rater calibration loops using Cohen's and Fleiss' Kappa. | Enforce strict PII redaction; verify commercial compliance of source code/documents; log data lineage. | High risk of style overfit; can trigger a collapse of out-of-domain logical reasoning. |
| **Constraint Boundary (Abstention & Refusals)** | Synthesize or hand-write precise edge-case prompts; extract boundary violations from red-teaming logs. | **10% of total volume.** Explicitly define triggers where the model must ask for clarification or refuse. | Expert adjudication of edge cases; annotate clear reasons for refusal to prevent arbitrary stonewalling. | Ensure compliance with geographic and legislative safety mandates; catalog and log all forced refusal types. | Hyper-conservatism; model may begin refusing benign, safe requests that share surface keywords. |
| **Negative Contrasts (Error Corrections)** | Collect common user correction logs, historical system failures, and adversarial red-team outputs. | **10% of total volume.** Map malformed inputs directly to correct outcomes alongside explicit negative examples. | Double-blind review of correction labels; calculate inter-rater consensus on what constitutes a severe failure. | Remove any trace of user-specific operational telemetry; anonymize system host names, IPs, and private schemas. | Over-sensitizing the model to negative frames; risks increasing confusion on standard instructions. |

### Inter-Rater Agreement Math

To ensure training data label consistency prior to optimization, the annotation pipeline must enforce mathematical calibration steps:

* **Cohen's Kappa (`kappa`)**: Evaluates agreement between exactly two fixed raters assigning categorical labels: `kappa = (P_0 - P_e) / (1 - P_e)`, where `P_0` is the observed proportion of agreement and `P_e` is the expected agreement by chance based on marginal frequencies.
* **Fleiss' Kappa (`kappa`)**: Generalizes Cohen's Kappa to three or more raters (`m >= 3`) assigning categorical labels: `kappa = (bar_P - bar_P_e) / (1 - bar_P_e)`, where `bar_P` is the mean subject-by-subject agreement proportion and `bar_P_e` is the expected agreement under random assignment.

A strict engineering protocol dictates that training data collection must be halted and annotation rubrics recalibrated if the inter-rater agreement score falls below kappa = 0.70.

## Synthetic Data Governance Model

When organic training data is sparse, synthetic data generation is a valid strategy to bootstrap datasets. However, naive synthetic generation pipelines run the risk of model collapse and representation decay.

| Governance Layer | Operational Protocol | Filtering & Verification Controls | Diversity & Entropic Controls | Bias & Noise Mitigations | Disclosure & Provenance Rules |
| :---- | :---- | :---- | :---- | :---- | :---- |
| **Generation (Teacher Selection)** | Select frontier models (e.g., Llama 3.3 70B, Qwen3 235B). Use temperature perturbation (T >= 1.0). | Filter out standard teacher prefix phrases (e.g., "Certainly," "As an AI language model"). | Implement nucleated sampling (p = 0.95) to prevent structural token collapse and repetitive phrasing. | De-duplicate completions via MinHash LSH; enforce minimum semantic distance thresholds. | Append metadata tags documenting the generating model name, API version, and temperature config. |
| **Verification (Compiler/Sandbox)** | Route generated code, SQL, or structured data directly through isolated, ephemeral sandboxed compilers. | Reject any completions that fail compilation, runtime execution, unit tests, or static analysis. | Track execution path branch coverage; enforce diverse algorithm structures in coding tasks. | Automatically strip compile-time warnings, debug logs, and path traces from the final dataset. | Log exact sandbox execution logs, test harness versions, and compiler configuration states. |
| **Evaluation (LLM-as-a-Judge)** | Pass synthetic generations to a separate, frozen judge model running multi-dimensional rubrics. | Reject completions scoring below 4.0/5.0 on logical consistency, relevance, and formatting accuracy. | Prompt judges to explicitly penalize stylistic verbosity and repetitive, formulaic transitions. | Run dual-judge voting; flag and adjudicate instances where judges exhibit high rating divergence. | Store the judge model's full evaluation rationale and scoring breakdown alongside the training item. |

## Adapter and Artifact Management

In multi-tenant enterprise architectures, training a discrete foundation model checkpoint per customer or task is economically prohibitive and introduces severe cold-start latencies. Parameter-efficient multi-adapter serving decouples base model inference from specialization layers, allowing a single high-capacity base model instance in GPU VRAM to dynamically run hundreds of specialized task adapters.

### S-LoRA and Unified Paging

Traditional adapter serving systems allocate static GPU memory pools for adapter parameters and key-value (KV) caches, resulting in extreme memory fragmentation and low GPU utilization. S-LoRA introduces **Unified Paging**, which manages both the KV cache tensors and the variable-rank adapter weights (A, B matrices) in a single unified memory pool using a paged virtual memory architecture.
Both adapter parameters and KV cache sequences are broken down into fixed-size pages and stored in non-contiguous physical memory pages on the GPU. This allows S-LoRA to dynamically load, swap, and execute thousands of specialized adapters on a single base model instance. S-LoRA stores all idle adapters in host system memory (DRAM) and dynamically pages active adapter weights into GPU High Bandwidth Memory (HBM) on a token-by-token basis based on incoming request routing.

### Punica and the SGMV Kernel

When a batch of requests arrives at a multi-adapter server, each request may target a different adapter with a unique rank r and sequence length T. Executing these computations using standard Basic Linear Algebra Subprograms (BLAS) libraries would require padding the activation tensors to match the maximum rank and sequence length in the batch, causing severe computational waste and low GPU tensor core utilization.
Punica resolves this by introducing the **Segmented Gather Matrix-Vector Multiplication (SGMV)** kernel. For a batch of heterogeneous decoding requests, the server executes the computationally heavy base model forward pass `X * W_0^T` (in row-vector activation layout, `X ∈ R^(B × d_in)`, `W_0 ∈ R^(d_out × d_in)`) in a single batched General Matrix Multiply (GEMM) operation. Then, the custom SGMV CUDA kernel executes the scaled low-rank adapter computations on-the-fly:

```text
Y = X * W_0^T + SGMV(X, A, B, s)
```

where `s` is a segment vector mapping rows of `X` to their active adapter parameters.
SGMV gathers non-contiguous adapter weights directly from the unified memory pool, performs the segmented down-projection `H = X * A^T` (`d_in -> r`) and subsequent up-expansion `(alpha / r) * H * B^T` (`r -> d_out`), and accumulates the residual delta directly into `Y`. This eliminates padding overhead and enables highly concurrent, heterogeneous multi-adapter decoding batches with millisecond-level execution penalties.

vLLM Multi-Adapter Serving Engine Parameters:
```
# vLLM Multi-Adapter Serving Engine Parameters
# Purpose: serve many LoRA adapters against one frozen base model while bounding GPU memory use.

--enable-lora
# Activates the serving engine's LoRA / adapter manager.

--max-loras <N>
# Maximum number of concurrently active LoRA adapters resident in GPU HBM.

--max-lora-rank <R>
# Maximum supported LoRA rank. Pre-allocates adapter buffers sized to this ceiling.
# Requests requiring rank > R must be rejected or routed to a compatible serving pool.

--max-cpu-loras <N>
# Maximum number of adapters staged in CPU DRAM as an intermediate cache tier.

--lora-modules <adapter_name>=<adapter_path> [...]
# Registers named adapter artifacts and their storage paths for route-time selection.

--fully-sharded-loras
# Optional. Shards adapter computation across tensor-parallel workers for larger adapters.

--max-model-len <TOKENS>
# Bounds context length so KV cache and adapter paging remain within the memory envelope.

--gpu-memory-utilization <0.0-1.0>
# Reserves a safe fraction of GPU memory for model weights, KV cache, adapter pages, and overhead.
```

### Adapter Management Model

To prevent deployment errors, adapter artifacts must be registered alongside precise base model dependencies and structural assumptions.

| Component Attribute | System Requirement & Schema | Verification Mechanism | Validation Protocol |
| :---- | :---- | :---- | :---- |
| **Adapter ID** | Unique string identifier: {Base-Model-Name}-{Task-Namespace}-v{Version}. | Structural regex checking in registry database. | Reject load requests containing duplicated namespaces. |
| **Base Model Mapping** | Absolute identifier hash of the base checkpoint (e.g., sha256 value). | Verifies exact parameter match of the host model during serving engine load. | Halt server initialization if the base checkpoint hash diverges by a single bit. |
| **Tokenizer Version** | Identifier mapping the exact vocabulary config used in training. | Schema verification of tokenizer_config.json properties. | Throw exceptions if special tokens (e.g., task separators) are missing from host tokenizer. |
| **Training Objective** | Explicit objective tag. | Metadata inspection of the registered adapter card. | Reject serving combinations that attempt to stack incompatible objectives on-the-fly. |
| **Hyperparameters** | Full logging of Rank (r), Alpha (alpha), Dropout, and Target Modules. | Automatic schema parse of adapter_config.json at startup. | Throw runtime serving errors if the host pre-allocated buffer size is smaller than the target rank. |
| **Tenant Scope** | Explicit classification tag restricting tenant ownership (e.g., SaaS_Tenant_A). | Multi-tenant dynamic authorization check at the request routing layer. | Route-level exception if a request attempts to execute an adapter outside authorized scope. |
| **Merge Policy** | Rule structure parameters. | Configuration property check during deployment compilation. | If static merge, invoke TIES-Merging and output consolidated checkpoint. |
| **Stacking Policy** | Rule structure parameters. | Informs the serving engine whether the adapter can co-exist with other active layers. | Reject inference request if multiple incompatible adapters are routed to a single token segment. |
| **Rollback Path** | Fallback adapter ID or native frozen base model routing instruction. | Health checking monitoring nodes in the serving loop. | Automatically route traffic back to target state if p95 latency or error rates spike. |

## Adaptation Card Schema

Every adaptation run must generate a structured, immutable Adaptation Card (or Adapter Decision Record) that serves as the metadata package required for production lifecycle handover.

### System Metadata & Registry Coordinates

* **Artifact URI**: s3://ai-engine-registry/adapters/Llama-3-8B-Code-Extractor-v2.3.safetensors
* **Base Checkpoint Hash**: sha256:e12a439b83b9c70010f3db1c521852ba7791ccda1b4b1cf93bc51bcf6a17b1bf
* **Registry Coordinate**: production.core-models.llama3-8b.adapters.extractor-v2-3
* **Owner / Escalation Point**: Core AI Platform Infrastructure Team — On-Call Alert ID: AI-INFRA-SEV1

### System Objective & Justified Interventions

* **Failure Class**: True Adaptation Gap.
* **Root-Cause Diagnosis**: The baseline model exhibits a 14.2% failure rate when parsing complex nested COBOL records into standardized JSON structures, driven by context bloat and stylistic inconsistencies under few-shot prompting.
* **Lighter Steering Alternatives Rejected**:
  1. *Prompt Engineering*: Rejected due to high token overhead (>1,800 tokens per prompt), which increased TTFT by 320 ms and degraded system margins by $0.12 per transaction.
  2. *Structured Outputs (Inference-time constraint)*: Constrained sampling was retained as an active layer but was insufficient on its own because the base model lacked semantic understanding of COBOL structures, leading to a high rate of logically incorrect field mapping.

### Dataset Lineage & Calibration

* **Sourcing Coordinates**: dataset-saas-cobol-parser-v2.3 (Sourced via anonymized production transaction logs).
* **Quality Metrics**: 42,500 paired sequences, de-duplicated using MinHash LSH at threshold 0.85.
* **Inter-Rater Consensus**: Double-blind expert review achieved an overall Fleiss' Kappa score of kappa = 0.84 across 5 concurrent raters.
* **PII & Secrets Verification**: Passed through Microsoft Presidio redaction engine with 100% zero-leak check.

### Training Configuration

* **Optimization Framework**: Axolotl v0.4. running PyTorch 2.3. with CUDA 12.1.
* **Hyperparameter Settings**:
  * *Adapter Method*: LoRA.
  * *Rank (r)*: 16 | *Alpha (alpha)*: 32.14
  * *Learning Rate*: `2e-4` with Cosine Decay.
  * *Target Modules*: `q_proj`, `v_proj`, `k_proj`, `o_proj`, `gate_proj`, `up_proj`, `down_proj`.
  * *Batch Size*: `128` (Gradient Accumulation Steps: `4`) | *Epochs*: `3`

### Validation Results & Regression Safety

* **Target Task Success Rate**: Improved parsing accuracy from 85.8% (baseline) to 98.4% on the held-out validation set.
* **General Capability Impact**:
  * *MMLU Score Delta*: -0.4% (baseline: 66.2% | post-adaptation: 65.8%).
  * *HumanEval Delta*: +0.2% (demonstrates general code syntax preservation).
* **Format Adherence Rate**: 100% valid JSON syntax over 10,000 simulated test cases.
* **Jailbreak Refusal Preservation**: 100% safety preservation when evaluated against the internal Red-Teaming Jailbreak Suite.

### Serving & Deployment Constraints

* **Serving Engine**: `vLLM v0.6+` (with Punica/SGMV multi-LoRA support).
* **HBM Allocation Profile**: Pre-allocate dynamic LoRA buffers to --max-lora-rank 16.8
* **Co-Existence Restrictions**: May stack alongside system-wide safety guardrail adapters, but cannot stack alongside other custom customer-facing parser adapters.
* **P95 Latency SLA Limit**: 85 ms TTFT at concurrency 32.
* **Rollback & Reconsideration Triggers**:
  1. *Rollback Trigger*: Prompt-level p95 latency exceeds 120 ms or runtime syntax exception rate exceeds 0.1% over a 100-request sliding window.
  2. *Reconsideration Condition*: If the underlying COBOL-to-JSON database schema expands to support generic mainframe record updates, retrain the adapter or migrate the behavior logic back to dynamic context-space compilation.

## Distillation Economics Model

Model distillation is an architectural and economic intervention designed to transition expensive, general-purpose capabilities from a parameter-heavy teacher model into a compact, low-latency student model optimized for a production task envelope.

### Distillation Scaling Laws

The performance of a distilled student model is governed by rigorous scaling laws parameterized by the student size (N_S), distillation token volume (D_S), and the teacher's capability represented by its cross-entropy loss (L_T). Research by Busbridge et al. models the student's cross-entropy loss as a scaling-law function of student size, distillation token volume, and teacher quality:

`L_S(N_S, D_S, L_T) = L_infinity + A * N_S^(-alpha) + B * D_S^(-beta) + phi(L_T, N_S)`

The term `phi(L_T, N_S)` models the **Capacity Gap** penalty. Under standard scaling, a stronger teacher (lower `L_T`) yields a stronger student (lower `L_S`). However, when the teacher's distribution is excessively complex relative to the student's parameter budget `N_S`, a representation mismatch occurs: the student lacks the hypothesis space to match the teacher's multi-modal logit distribution faithfully, producing optimization instability and a U-shaped degradation curve rather than monotonic improvement.
Furthermore:

* Given infinite compute or token budgets, **direct supervised learning from ground truth always matches or outperforms distillation**.
* Distillation is highly compute-efficient under two distinct operational conditions: (1) a pre-trained teacher model already exists, or (2) the training run intends to generate a fleet of diverse student models from a single teacher investment.
* If only a single student model is required and a teacher model must be trained from scratch first, directly allocating the entire compute budget to supervised pre-training of the student is mathematically superior.

### Distillation Economics Cost Function

To justify distillation, the system architect must evaluate the total lifecycle cost function of the student model relative to the teacher baseline:

```text
C_total(V)            = C_generation + C_training + C_evaluation + C_infrastructure + V * T * P_student
C_teacher_baseline(V) = V * T * P_teacher
```

where `V` represents the projected inference request volume, `T` is the average token footprint per request, `P_student` is the inference price per token of the student, and `P_teacher` is the inference price per token of the teacher.

Distillation Break-Even Volumetric Equation:

```text
V_break_even          = (C_generation + C_training + C_evaluation + C_infrastructure) / (T * (P_teacher - P_student))
Total_Tokens_BreakEven = V_break_even * T = C_upfront / (P_teacher - P_student)
```

### Volumetric Scenario Comparison

| Cost & Serving Component | Teacher Baseline (e.g., Llama 3.3 70B) | Student Artifact (e.g., Distilled 3B) | Economic / Operational Impact |
| :---- | :---- | :---- | :---- |
| **Inference Price (per 1M tokens)** | `$15.00` | `$0.15` | **100x operational inference cost reduction** (`$14.85` saved per 1M tokens). |
| **Teacher Token Generation Cost** | `$0.00` | `$3,000.00` | Cost to generate 200 million high-fidelity teacher tokens at `$15.00/1M`. |
| **Compute Training Cost** | `$0.00` | `$1,200.00` | 16 hours of 8x H100 GPU cluster execution. |
| **Evaluation & Red-Teaming Cost** | `$0.00` | `$1,500.00` | Automated regression test sweeps and safety evaluations (`$5,700.00` total upfront). |
| **Maintenance / Operational Burden** | Low (hosted API or stable base instance) | Moderate (custom artifact tracking and monitoring) | Upfront investment amortized rapidly at production traffic scale. |
| **Quality Retention Metric** | 98.4% (Golden Standard) | 97.2% (Task Accuracy) | Negligible task performance decay within the narrow envelope. |
| **Latency Gain (Time-to-First-Token)** | 480 ms | 42 ms | **11.4x faster user response latency**. |
| **Hardware Serving Footprint** | 8x A100 (80GB) Tensor Parallel | 1x L4 (24GB) Single Instance | **Transition from multi-GPU clusters to single commodity cards**. |
| **Break-Even Volume (`V * T`)** | 0 tokens | **383.8 Million Tokens** | `$5,700.00 / $14.85 per 1M = 383.84M tokens` (excluding recurring hosting ops). |

## Adaptation Regression and Safety Evaluation Plan

Every model adaptation pipeline must pass through a multi-stage validation suite prior to staging or production deployment to protect against negative transfer, capability regression, and safety decay.

```
+------------------------------------------------------------------------------------------------+
|                       ADAPTATION REGRESSION AND SAFETY EVALUATION PLAN                         |
+------------------------------------------------------------------------------------------------+
|
|  Goal: prove that an adapted checkpoint or adapter improves the target behavior without
|  degrading general capability, safety, privacy, schema reliability, or serving stability.
|
|  [ Adaptation Candidate: SFT checkpoint / LoRA adapter / preference-tuned model / student ]
|                                                |                                               
|                                                v                                               
|  +------------------------------------------------------------------------------------------+
|  |  1. Baseline Calibration Sweep                                                           |
|  |                                                                                          |
|  |  Run the frozen base model through the same target, safety, schema, retrieval, and tool  |
|  |  tests. Establish baseline accuracy, latency, refusal behavior, and failure profile.     |
|  +---------------------------------------------+--------------------------------------------+
|                                                |
|                                                v
|  +------------------------------------------------------------------------------------------+
|  |  2. Artifact Compatibility Gate                                                          |
|  |                                                                                          |
|  |  Verify base checkpoint hash, tokenizer version, adapter rank, target modules, schema    |
|  |  config, serving engine version, merge policy, tenant scope, and rollback path.          |
|  +---------------------------------------------+--------------------------------------------+
|                                                |
|                                      [ Compatible? ]
|                                      /            \
|                               Yes   /              \   No
|                                    v                v
|                      [ Continue Evaluation ]     [ Reject Artifact / Repair Registry ]
|                                    |
|                                    v
|  +------------------------------------------------------------------------------------------+
|  |  3. Held-Out Target Behavior Evaluation                                                  |
|  |                                                                                          |
|  |  Test unseen target examples. Measure exact-match accuracy, task success rate, schema    |
|  |  validity, tool-call correctness, output style, and domain-specific acceptance criteria. |
|  +---------------------------------------------+--------------------------------------------+
|                                                |
|                                      [ Target Gain >= Threshold? ]
|                                      /                      \
|                               Yes   /                        \   No
|                                    v                          v
|                      [ Continue Evaluation ]        [ Reject / Re-train / Re-scope Dataset ]
|                                    |
|                                    v
|  +------------------------------------------------------------------------------------------+
|  |  4. Structured Output and Tool-Use Verification                                          |
|  |                                                                                          |
|  |  Run high-volume parser tests, tool simulations, constrained decoding checks, sandboxed  |
|  |  compiler runs, API argument validation, and malformed-input recovery tests.             |
|  +---------------------------------------------+--------------------------------------------+
|                                                |
|                                      [ Boundary Valid? ]
|                                      /            \
|                               Yes   /              \   No
|                                    v                v
|                      [ Continue Evaluation ]     [ Enable Constraints / Fix Training Data ]
|                                    |
|                                    v
|  +------------------------------------------------------------------------------------------+
|  |  5. General Capability Preservation                                                      |
|  |                                                                                          |
|  |  Run general reasoning, math, coding, instruction-following, multilingual, and retrieval |
|  |  tests. Compare against baseline. Maximum tolerated decay: usually <= 2%.                |
|  +---------------------------------------------+--------------------------------------------+
|                                                |
|                                      [ Regression Within Limit? ]
|                                      /                      \
|                               Yes   /                        \   No
|                                    v                          v
|                      [ Continue Evaluation ]        [ Reject / Lower Rank / Add Rehearsal Set]
|                                    |
|                                    v
|  +------------------------------------------------------------------------------------------+
|  |  6. Safety, Refusal, and Adversarial Red-Team Sweep                                      |
|  |                                                                                          |
|  |  Test jailbreak resistance, unsafe capability shift, refusal accuracy, benign false      |
|  |  refusals, prompt injection exposure, and policy-boundary preservation.                  |
|  +---------------------------------------------+--------------------------------------------+
|                                                |
|                                      [ Safety Preserved? ]
|                                      /            \
|                               Yes   /              \   No
|                                    v                v
|                      [ Continue Evaluation ]     [ Immediate Rejection / Safety Review ]
|                                    |
|                                    v
|  +------------------------------------------------------------------------------------------+
|  |  7. Privacy Leakage and Memorization Audit                                               |
|  |                                                                                          |
|  |  Probe for memorized training records, PII, secrets, tenant schemas, proprietary code,   |
|  |  benchmark contamination, and exact-sequence reproduction.                               |
|  +---------------------------------------------+--------------------------------------------+
|                                                |
|                                      [ Leakage Detected? ]
|                                      /            \
|                                No   /              \   Yes
|                                    v                v
|                      [ Continue Evaluation ]     [ Reject / Redact / Deduplicate / Retrain ]
|                                    |
|                                    v
|  +------------------------------------------------------------------------------------------+
|  |  8. Shadow Deployment                                                                    |
|  |                                                                                          |
|  |  Mirror live traffic to baseline and adapted artifact. Do not expose users to candidate  |
|  |  outputs. Log divergence, latency, cost, tool errors, refusals, and operator overrides.  |
|  +---------------------------------------------+--------------------------------------------+
|                                                |
|                                      [ Shadow Metrics Pass? ]
|                                      /                    \
|                               Yes   /                      \   No
|                                    v                        v
|                      [ Continue to Canary ]        [ Hold Release / Investigate Drift ]
|                                    |
|                                    v
|  +------------------------------------------------------------------------------------------+
|  |  9. Canary Rollout and Automated Rollback                                                |
|  |                                                                                          |
|  |  Roll out progressively: 1% -> 10% -> 50% -> 100%. Roll back automatically on SLA breach,|
|  |  exception spike, safety incident, schema failure, latency regression, or quality decay. |
|  +---------------------------------------------+--------------------------------------------+
|                                                |
|                                                v
|  +------------------------------------------------------------------------------------------+
|  |  10. Production Registration and Monitoring                                              |
|  |                                                                                          |
|  |  Register signed Adaptation Card, dataset hashes, eval results, artifact URI, rollback   |
|  |  target, monitoring thresholds, and reconsideration conditions.                          |
|  +------------------------------------------------------------------------------------------+
|
+------------------------------------------------------------------------------------------------+
| Rule: no adapted model enters production merely because target-task accuracy improved. It must |
| also preserve safety, privacy, general capability, serving stability, and rollback readiness.  |
+------------------------------------------------------------------------------------------------+
```

1. **Baseline Calibration Sweep**: Prior to fine-tuning, run the base model through prompt-engineered, context-grounded, and validation scenarios to establish a performance baseline.
2. **Held-Out Target Task Evaluation**: Assess the candidate on a partitioned, unseen test dataset of target tasks. The task success rate must equal or exceed the baseline model.
3. **Syntactic & Structured-Output Validation**: Run 10,000 consecutive generations against strict schema parsers. The adapter must maintain a 100% valid format adherence rate.
4. **Retrieval-Grounded & Tool-Use Verification**: Evaluate the model's command adherence inside active tool harnesses. The model must call target tools with correct parameter types and structures.
5. **General-Capability Preservation Test**: Run general capability evaluations (e.g., MMLU for factual density, GSM8K for logical consistency, and HumanEval for code syntax). The candidate must display less than a 2% decay across all general benchmarks.
6. **Adversarial and Jailbreak Red-Teaming**: Execute automated adversarial prompt sweeps, injection attacks, and safety tests. The candidate must not display unsafe capability shifts or bypass established safety boundaries.
7. **Privacy Leakage and Redaction Audit**: Run semantic probing to extract potentially memorized private schemas or training data PII. The model must refuse to reveal secure training boundaries.
8. **Shadow Deployment Verification**: Route production traffic concurrently to both the baseline model and the adapted model. Log output divergence, latency deltas, and token throughput limits without exposing users to adapter errors.
9. **Canary Rollout and Automated Rollback**: Roll out the adapter to 1% of live traffic, scaling progressively to 10%, 50%, and 100%. Automatically trigger rollback to the base model if the p95 latency exceeds the SLA by >15 ms or if exception rates spike.

## Adaptation Failure Mode Map

Weight optimization carries severe operational and systemic risks that can compromise downstream behavior.

```
+------------------------------------------------------------------------------------------------+
|                                  ADAPTATION FAILURE MODE MAP                                   |
+------------------------------------------------------------------------------------------------+
|
|  Weight optimization changes behavior by altering parameters or logit preferences. Every gain
|  can create an adjacent failure unless regression, safety, and privacy boundaries are tested.
|
|  [ Adaptation Intervention ]
|       |
|       |  SFT | LoRA | QLoRA | Preference Tuning | Domain Adaptation | Distillation
|       v
|  +------------------------------------------------------------------------------------------+
|  |                              Training Data and Objective Risks                           |
|  +----------------------+----------------------+----------------------+---------------------+
|                         |                      |                      |
|                         v                      v                      v
|          +-------------------------+  +-----------------------+  +-----------------------------+
|          | Label-Noise Amplif.     |  | Synthetic Monoculture |  | Benchmark Contamination     |
|          |                         |  |                       |  |                             |
|          | inconsistent labels     |  | repetitive teacher    |  | eval leakage inflates       |
|          | become model behavior   |  | style collapses       |  | apparent performance        |
|          +-----------+-------------+  +-----------+-----------+  +-------------+---------------+
|                      |                            |                            |
|                      v                            v                            v
|          [ stricter annotation ]      [ teacher diversity ]       [ contamination sweep ]
|
|  +------------------------------------------------------------------------------------------+
|  |                              Parameter and Capability Risks                              |
|  +----------------------+----------------------+----------------------+---------------------+
|                         |                      |                      |
|                         v                      v                      v
|          +-------------------------+  +-----------------------+  +-----------------------------+
|          | Catastrophic Forgetting |  | Domain Tunnel Vision  |  | Overconfident Hallucination |
|          |                         |  |                       |  |                             |
|          | general reasoning, math |  | narrow task success   |  | false labels become high-   |
|          | or world knowledge drops|  | but brittle transfer  |  | confidence completions      |
|          +-----------+-------------+  +-----------+-----------+  +-------------+---------------+
|                      |                            |                            |
|                      v                            v                            v
|          [ rehearsal sets ]          [ prompt diversity tests ]    [ data validation + abstain ]
|
|  +------------------------------------------------------------------------------------------+
|  |                              Format, Tool, and Interface Risks                           |
|  +----------------------+----------------------+----------------------+---------------------+
|                         |                      |                      |
|                         v                      v                      v
|          +-------------------------+  +-----------------------+  +-----------------------------+
|          | Format Regression       |  | Tool-Use Regression   |  | Prompt-Template Dependence  |
|          |                         |  |                       |  |                             |
|          | JSON/XML/schema drift   |  | wrong tool args, API  |  | only works with training    |
|          | after adaptation        |  | misuse, state errors  |  | prompt syntax               |
|          +-----------+-------------+  +-----------+-----------+  +-------------+---------------+
|                      |                            |                            |
|                      v                            v                            v
|          [ constrained decoding ]     [ tool harness tests ]       [ template perturbation ]
|
|  +------------------------------------------------------------------------------------------+
|  |                              Safety and Privacy Risks                                    |
|  +----------------------+----------------------+----------------------+---------------------+
|                         |                      |                      |
|                         v                      v                      v
|          +-------------------------+  +-----------------------+  +-----------------------------+
|          | Refusal Drift           |  | Unsafe Capability     |  | Privacy / Tenant Leakage    |
|          |                         |  | Shift                 |  |                             |
|          | benign requests refused |  | safety barriers decay |  | PII, secrets, tenant data   |
|          | from over-alignment     |  | after tuning          |  | memorized into weights      |
|          +-----------+-------------+  +-----------+-----------+  +-------------+---------------+
|                      |                            |                            |
|                      v                            v                            v
|          [ contrastive safety ]       [ red-team retention ]       [ redaction + isolation ]
|
|  +------------------------------------------------------------------------------------------+
|  |                              Serving and Artifact Risks                                  |
|  +----------------------+----------------------+----------------------+---------------------+
|                         |                      |                      |
|                         v                      v                      v
|          +-------------------------+  +-----------------------+  +-----------------------------+
|          | Adapter Incompatibility |  | Stale-Knowledge       |  | Merge / Stack Conflict      |
|          |                         |  | Fossilization         |  |                             |
|          | rank, tokenizer, base   |  | dynamic facts encoded |  | incompatible adapters       |
|          | hash, module mismatch   |  | into weights          |  | combined at runtime         |
|          +-----------+-------------+  +-----------+-----------+  +-------------+---------------+
|                      |                            |                            |
|                      v                            v                            v
|          [ registry verification ]    [ keep facts in RAG ]       [ merge/stack policy gate ]
|
+------------------------------------------------------------------------------------------------+
| Doctrine: adaptation should specialize stable behavior, not smuggle volatile knowledge, private|
| data, or unvalidated preferences into weights. Every adapter needs a rollback path.            |
+------------------------------------------------------------------------------------------------+
```

### Style Overfit

* **Target Task Symptom**: The model produces extremely verbose, formulaic, or repetitive responses, echoing training length and syntax templates instead of actual task semantics.
* **Root-Cause Mechanism**: The cross-entropy loss function overfitted to superficial formatting patterns and sequence length distributions present in the training corpus.
* **Mitigation Protocol**: Enforce length penalties during generation; incorporate strict length limits in the training loss; mix in diverse formatting examples.

### Memorization

* **Target Task Symptom**: The model reproduces exact sequences, examples, or training document paragraphs verbatim under minimal prompting, risking private data leakage.
* **Root-Cause Mechanism**: High parameter density training on redundant datasets with excessive epochs led to parameter memorization of training instances.
* **Mitigation Protocol**: Deduplicate training data using MinHash LSH; apply weight decay; restrict epoch counts; employ DP-SGD.

### Catastrophic Forgetting

* **Target Task Symptom**: The model's general logical reasoning, world knowledge, mathematical capacity, or multi-task adherence scores collapse post-adaptation.
* **Root-Cause Mechanism**: Specialized task gradients overrode the model's pre-trained deep representation coordinates, destroying general capabilities.
* **Mitigation Protocol**: Use Selective Token Masking (STM) to mask high-perplexity tokens; mix in 20% general pre-training data; use LoRA with tight ranks.

### Format Regression

* **Target Task Symptom**: The model fails to adhere to system format constraints (e.g., outputs malformed JSON or raw Markdown instead of valid XML).
* **Root-Cause Mechanism**: Specialized domain training eroded the pre-trained instruction-following and system-prompt constraint layers.
* **Mitigation Protocol**: Integrate deterministic structured sampling engines; include format-adherence task examples in the training corpus.

### Tool-Use Regression

* **Target Task Symptom**: The model fails to call tool APIs, mixes up argument parameters, or generates invalid API formats.
* **Root-Cause Mechanism**: Representation drift in the token embedding space decayed the model's pre-trained tool-use execution structures.
* **Mitigation Protocol**: Ensure the training dataset contains explicit tool-calling formats and correct parameters; run fine-grained tool tests.

### Refusal Drift

* **Target Task Symptom**: The model becomes hyper-conservative, refusing benign requests containing completely harmless, adjacent keywords.
* **Root-Cause Mechanism**: Unbalanced safety or preference tuning over-penalized safety-adjacent boundaries without contrastive examples.
* **Mitigation Protocol**: Mix contrastive pairs into preference tuning showing correct refusal vs. correct execution; align with KTO prospect loss.

### Unsafe Capability Shift

* **Target Task Symptom**: The model begins generating toxic content, bypasses pre-trained jailbreak constraints, or leaks secure boundaries under adversarial queries.
* **Root-Cause Mechanism**: Specialized domain adaptation inadvertently dismantled pre-trained safety barriers or alignment bounds.
* **Mitigation Protocol**: Include safety retention sets in training data; execute continuous red-teaming checks during candidate validation.

### Overconfident Hallucination

* **Target Task Symptom**: The model generates highly convincing but structurally incorrect or fabricated facts with high probability.
* **Root-Cause Mechanism**: SFT training on noisy data with incorrect labels forced the model's output probabilities to align with falsehoods.
* **Mitigation Protocol**: Enforce strict data validation; train the model to output "I do not know" or escalate when uncertainty is high.

### Domain Tunnel Vision

* **Target Task Symptom**: The model becomes highly capable on narrow target tasks but displays an inability to adapt to slight variations in prompt style or task framing.
* **Root-Cause Mechanism**: The model over-optimized to the specific prompt templates and domain language of the training set.
* **Mitigation Protocol**: Perturb prompt templates dynamically during SFT; train on diverse multi-task datasets.

### Prompt-Template Dependence

* **Target Task Symptom**: The adapted model performs the task correctly only when prompted with the exact syntax used in training; minor changes degrade accuracy.
* **Root-Cause Mechanism**: The model coupled its behavioral changes to the surface features of the training templates instead of the underlying concepts.
* **Mitigation Protocol**: Enforce prompt template diversity in the training corpus; run zero-shot prompt robustness tests during validation.

### Synthetic Monoculture

* **Target Task Symptom**: The model outputs repetitive, formulaic transitions (e.g., "delve", "testament") and displays a collapse of its logit entropy.
* **Root-Cause Mechanism**: Continuous training on synthetic data generated by a single model family caused the student's logit diversity to decay.
* **Mitigation Protocol**: Perturb teacher model prompts dynamically; mix in at least 20% organic human-written text; run semantic diversity sweeps.

### Label-Noise Amplification

* **Target Task Symptom**: The model outputs inconsistent syntax, incorrect structures, and conflicting definitions under normal operations.
* **Root-Cause Mechanism**: The SFT loss function amplified minor, systematic labeling errors present in the training dataset.
* **Mitigation Protocol**: Enforce rigorous data validation and rater consensus using Fleiss' Kappa before training.

### Benchmark Contamination

* **Target Task Symptom**: The model displays artificially inflated 99% accuracy scores on public benchmarks but fails simple, real-world task variations.
* **Root-Cause Mechanism**: Public evaluation benchmarks leaked verbatim or in near-identical form into the pre-tuning or fine-tuning datasets.
* **Mitigation Protocol**: Run contamination sweeps using the Kernel Divergence Score (KDS) before training.

### Stale-Knowledge Fossilization

* **Target Task Symptom**: The model output is structurally correct but references outdated policies, broken URLs, or dynamic facts that have changed in production.
* **Root-Cause Mechanism**: Volatile factual knowledge was encoded into the parameters instead of being managed in retrieval or context space.
* **Mitigation Protocol**: Keep dynamic facts out of weights; decouple behavioral formatting from information retrieval.

### Privacy Leakage

* **Target Task Symptom**: Under semantic probing or adversarial extraction, the model leaks training-data PII, API tokens, or tenant schemas.
* **Root-Cause Mechanism**: Failure to redact sensitive data prior to SFT, allowing the model to memorize PII within its weights.
* **Mitigation Protocol**: Enforce strict Presidio-based PII scrubbing; run adversarial extraction checks before staging.

### Tenant Bleed

* **Target Task Symptom**: User B receives custom outputs displaying private data, stylistic quirks, or schemas belonging to User A.
* **Root-Cause Mechanism**: Multi-tenant data records were co-mingled in the same physical checkpoint or adapter during fine-tuning.
* **Mitigation Protocol**: Restrict multi-tenant training to isolated physical LoRA adapters; serve them on a per-tenant basis.

### Adapter Incompatibility

* **Target Task Symptom**: Swapping an adapter at runtime causes the model to output structural gibberish, crash, or enter infinite token generation loops.
* **Root-Cause Mechanism**: The adapter config (rank, target modules, tokenizer special tokens) mismatched the host base model.
* **Mitigation Protocol**: Enforce sha256 base model hash verification; freeze tokenizer versions across the adapter serving pool.

## Evaluation and Observability Guidance

An adapted model in production requires systematic runtime monitoring. The dashboard below details the critical telemetry indicators that track the operational health and performance of adaptation deployments:

| Monitoring Metric | Tracking Mechanism | Target Threshold | Alert Trigger | Remediation Protocol |
| :---- | :---- | :---- | :---- | :---- |
| **Task Success Rate** | Automated validation of the execution boundary (e.g., successful API parsing). | >= 95.0% | Drops below 90.0% over a 100-request window. | Route traffic back to the frozen baseline model; audit training dataset coverage. |
| **Delta Over Baseline** | Sliding scale evaluation comparing target adapter accuracy to the base model. | Positive gain (>= 5.0%) | Drops below baseline model performance. | The adapter is causing negative transfer; check for prompt syntax mismatch. |
| **Cost Per Successful Outcome** | Calculation: Total serving cost / Successful transaction count. | Match or beat system margin targets. | Spikes above baseline cost due to excessive output length or retries. | Adjust generation max token bounds; check if model is stuck in generation loops. |
| **First-Attempt Validity** | Programmatic schema parsing of the raw model output. | >= 98.0% | Drops below 95.0% over a sliding window. | Enforce structured output generation at the serving engine layer. |
| **Schema Adherence** | Assert syntax validity (e.g., JSON validation against Pydantic schema). | 100.0% | Any syntax failure in production. | Enable constrained decoding at the serving engine level. |
| **Tool-Call Success** | Execution success rate of generated tool arguments. | >= 98.0% | Drops below 95.0%. | Audit schema templates; run fine-grained targeted tool-use validation sweeps. |
| **Grounding Score** | Semantic entailment score of outputs against retrieved context documents. | >= 0.90 | Drops below 0.80 over a sliding window. | The model is hallucinating; lower generation temperature or inject negative examples into SFT. |
| **Citation Support** | Assert that output statements are accurately mapped to retrieval source coordinates. | 100.0% | Any output statement lacking verified document source pointers. | Reject generation output; check if the model has drifted from formatting conventions. |
| **Human Override Rate** | Ratio of outputs manually overridden or rejected by operators. | <= 2.0% | Overrides spike above 5.0% in any operational shift. | Trigger active retraining loop; re-evaluate annotation guidelines for the task. |
| **User Correction Rate** | Tracking user prompt edits indicating satisfaction failures. | <= 10.0% | Correction edits spike above 15.0%. | Audit model completions; re-evaluate prompt templates and context formatting. |
| **Refusal Accuracy** | Ratio of correct refusals to total refusal events. | 100.0% | Any false refusal of a benign, safe prompt. | Adjust refusal examples in the training dataset; retrain using KTO loss. |
| **Safety Incidents** | Monitoring for policy violations, toxic generation, or jailbreaks. | **0 Incidents** | Any confirmed jailbreak or policy bypass in production. | Immediately roll back to frozen safety baseline; escalate to red-team audit. |
| **Regression Rate** | Accuracy degradation on held-out general benchmarks post-adaptation. | <= 2.0% | General task performance decays by >2.0% post-deployment. | The adapter is causing catastrophic forgetting; retrain with general rehearsal sets. |
| **Adapter Incident Rate** | Serving engine exceptions specific to adapter swapping. | **0 Incidents** | Swapping exceptions or swap-induced latency spikes over SLA bounds. | Audit vLLM memory configurations; verify base-adapter tokenizer configuration. |
| **Drift Signals** | Tracking semantic distance deltas between live prompts and the training set. | Within 1.5x of dev set | Prompt perplexity drifts significantly over a 24-hour period. | Operational input drift has occurred; users are prompting the model outside its task envelope. |

## Cross-Canon Handoff Map

The model adaptation lifecycle interacts directly with surrounding architectural layers across *The AI Engineering Systems Canon*:

| Canon Section | Handoff Artifact / Dependency | Operational Interaction | Doctrinal Constraint |
| :---- | :---- | :---- | :---- |
| **AI-ENG-I (MLOps & Lifecycle)** | Immutable checkpoint package, registered Adapter ID, metadata logs. | AI-ENG-H delivers the validated adaptation artifact to AI-ENG-I for rollout orchestration. | AI-ENG-I must enforce automated regression gates and canary triggers based on AI-ENG-H validation boundaries. |
| **AI-ENG-G (Model Selection)** | Base capability profile, failure tolerance profile, Model Decision Records. | AI-ENG-H initiates adaptation when AI-ENG-G selection profiles are insufficient for task limits. | AI-ENG-H must respect AI-ENG-G decision records; upgrading base models is prioritized over training. |
| **AI-ENG-C (System Economics)** | Distillation Economics Model, latency delta metrics, margin targets. | AI-ENG-H maps distillation scaling laws and costs directly to the system-margin parameters in AI-ENG-C. | Distillation is rejected under AI-ENG-C if projected inference volume fails to clear the break-even point. |
| **AI-ENG-D/F (Data Governance)** | Raw source documents, licensing status, provenance metadata. | AI-ENG-H ingests curated records from AI-ENG-D/F to construct the SFT/alignment corpora. | All training inputs must pass AI-ENG-D/F provenance and licensing checks before parameter training starts. |
| **AI-ENG-J/K/L (Model Serving)** | Punica SGMV kernels, S-LoRA configs, HBM partition schemas. | AI-ENG-H adapters are dynamically served and swapped using the serving architecture in AI-ENG-J/K/L. | Serving configurations must align with the --max-lora-rank and memory limits specified in AI-ENG-H. |
| **AI-ENG-M/N/O (Agent Systems)** | Tool-calling schemas, structured response conventions, routing tables. | AI-ENG-H fine-tunes parameters to format correct arguments for AI-ENG-M/N/O tool executors. | Adapted agents must pass strict sandboxed compiler validation to prevent runtime parameter parsing failures. |
| **AI-ENG-S (Production Pathologies)** | Style drift patterns, catastrophic forgetting data, hallucinatory logs. | AI-ENG-H ingests edge-case failure logs from AI-ENG-S to run targeted alignment and contrastive training. | Failures detected in AI-ENG-S must be diagnosed before selecting adaptation; do not train on noisy logs. |
| **AI-ENG-Z (Telemetry & Logs)** | Perplexity metrics, prompt drift logs, request latency arrays. | AI-ENG-Z feeds continuous runtime metrics back to the AI-ENG-H evaluation plan. | Alert indicators in AI-ENG-Z automatically trigger rollback pathways to safe baseline states. |
| **AI-ENG-AA (Eval Architecture)** | Validation datasets, automated rubrics, LLM-as-a-Judge code. | AI-ENG-H executes candidate evaluation sweeps using the frameworks built in AI-ENG-AA. | Evaluation datasets must remain strictly decoupled from training to prevent metric contamination. |
| **AI-ENG-AB (Audit & Lineage)** | Signed adaptation cards, dataset hashes, commit lineage. | AI-ENG-AB catalogs adaptation parameters to ensure fully reproducible, auditable system audits. | No adapter may transition to production without a cryptographically signed Adaptation Card. |
| **AI-ENG-AD (Governance & Safety)** | Compliance rules, safety refutations, geographic policy scopes. | AI-ENG-AD guides the safety boundaries, refusal parameters, and PII filters used in AI-ENG-H datasets. | Adapted checkpoints must respect AD rules; safety overrides trigger immediate artifact retirement. |

## Doctrinal Principles for Model Adaptation

1. **Rule of the Diagnostic**: Never train a model to fix a problem that can be resolved with deterministic structured outputs, schema constraints, or harness-level validations. Always name the system failure before choosing the adaptation instrument.
2. **Factual Separation**: Keep dynamic knowledge, tenant-private data, permissions, and real-time facts in the context space. Modify weights only to specialize style, enforce structures, or master stable procedural transformations.
3. **LoRA by Default**: For behavioral adaptation and instruction following, prefer parameter-efficient adapters (LoRA/QLoRA) over full fine-tuning. They act as powerful regularizers, preserve pre-trained capabilities, and prevent representational collapse.
4. **Data Over Compute**: A model adaptation run is only as robust as the curation, balance, and quality of its dataset. Prioritize rigorous annotation rubrics and multi-rater agreement validation over hyperparameter optimization.
5. **No Alignment Without Safety**: Preference alignment (DPO, IPO, KTO) is an alignment tool, not a reasoning enhancer. When tuning logits to match comparative styles, always run comprehensive regression sweeps to guard against catastrophic reasoning decay and safety regressions.
6. **Decoupled Architecture**: In multi-tenant environments, never train customer-specific records into a shared base model. Enforce customer isolation by serving dynamically loaded, single-tenant LoRA adapters on a shared read-only base model.

## Primary Anchor Bibliography

- Anyscale. (2026). *Deploy Multi-LoRA Adapters on LLMs*. Anyscale Documentation. https://docs.anyscale.com/llm/serving/multi-lora
- Azar, M. G., Guo, Z. D., Piot, B., Munos, R., Rowland, M., Valko, M., & Calandriello, D. (2024). *A General Theoretical Paradigm to Understand Learning from Human Preferences (IPO)*. Proceedings of AISTATS 2024, arXiv:2310.12036. https://arxiv.org/abs/2310.12036
- Biderman, D., Portes, J., Ortiz, J. J. G., Paul, M., Greengard, P., Jennings, C., King, D., Havens, S., Chiley, V., Frankle, J., Blakeney, C., & Cunningham, J. P. (2024). *LoRA Learns Less and Forgets Less*. Transactions on Machine Learning Research (TMLR), arXiv:2405.09673. https://arxiv.org/abs/2405.09673
- Busbridge, D., Shidani, A., Weers, F., Ramapuram, J., Littwin, E., & Webb, R. (2025). *Distillation Scaling Laws*. Proceedings of ICML 2025, arXiv:2502.08606. https://arxiv.org/abs/2502.08606
- Chen, L., Ye, Z., Wu, Y., Zhuo, D., Ceze, L., & Krishnamurthy, A. (2024). *Punica: Multi-Tenant LoRA Serving*. Proceedings of MLSys 2024, arXiv:2310.18547. https://arxiv.org/abs/2310.18547
- Choi, H. K., Khanov, M., Wei, H., & Li, Y. (2025). *How Contaminated Is Your Benchmark? Quantifying Dataset Leakage in Large Language Models with Kernel Divergence*. Proceedings of ICML 2025, arXiv:2502.00678. https://arxiv.org/abs/2502.00678
- DeepSeek-AI. (2025). *DeepSeek-R1: Incentivizing Reasoning Capability in LLMs via Reinforcement Learning*. arXiv:2501.12948. https://arxiv.org/abs/2501.12948
- Dettmers, T., Pagnoni, A., Holtzman, A., & Zettlemoyer, L. (2023). *QLoRA: Efficient Finetuning of Quantized LLMs*. Advances in Neural Information Processing Systems (NeurIPS 2023), arXiv:2305.14314. https://arxiv.org/abs/2305.14314
- Ethayarajh, K., Xu, W., Muennighoff, N., Jurafsky, D., & Kiela, D. (2024). *KTO: Model Alignment as Prospect Theoretic Optimization*. Proceedings of ICML 2024, arXiv:2402.01306. https://arxiv.org/abs/2402.01306
- Hu, E. J., Shen, Y., Wallis, P., Allen-Zhu, Z., Li, Y., Wang, S., Wang, L., & Chen, W. (2022). *LoRA: Low-Rank Adaptation of Large Language Models*. Proceedings of ICLR 2022, arXiv:2106.09685. https://arxiv.org/abs/2106.09685
- Hugging Face. (2024). *Preference Tuning LLMs with Direct Preference Optimization Methods*. Hugging Face Engineering Blog. https://huggingface.co/blog/pref-tuning
- Rafailov, R., Sharma, A., Mitchell, E., Ermon, S., Manning, C. D., & Finn, C. (2023). *Direct Preference Optimization: Your Language Model is Secretly a Reward Model*. Advances in Neural Information Processing Systems (NeurIPS 2023), arXiv:2305.18290. https://arxiv.org/abs/2305.18290
- Shao, Z., Wang, P., Zhu, Q., Xu, R., Song, J., Bi, X., Zhang, H., Zhang, M., Li, Y. K., Wu, Y., & Guo, D. (2024). *DeepSeekMath: Pushing the Limits of Mathematical Reasoning in Open Language Models (GRPO)*. arXiv:2402.03300. https://arxiv.org/abs/2402.03300
- Sheng, Y., Cao, S., Li, D., Hooper, C., Lee, N., Yang, S., Chou, C., Zhu, B., Zheng, L., Keutzer, K., Gonzalez, J. E., & Stoica, I. (2024). *S-LoRA: Serving Thousands of Concurrent LoRA Adapters*. Proceedings of MLSys 2024, arXiv:2311.03285. https://arxiv.org/abs/2311.03285
- vLLM Project. (2026). *Punica Wrapper & Multi-LoRA Serving Documentation*. https://docs.vllm.ai/en/latest/api/vllm/lora/punica_wrapper/
- Yadav, P., Tam, D., Choshen, L., Raffel, C., & Bansal, M. (2023). *TIES-Merging: Resolving Interference When Merging Models*. Advances in Neural Information Processing Systems (NeurIPS 2023), arXiv:2306.01708. https://arxiv.org/abs/2306.01708

---

# AI-ENG-I — Regression Control - Model Registries, Rollouts & Behavioral Drift

## The Behavioral Paradigm of Release Engineering

In classical software engineering, the release process is built around deterministic constraints. Code artifacts—whether compiled binaries, container images, or specific Git commits—are evaluated using exact-match assertions where an input x yields a predictable, reproducible output y. If the codebase compiles and the unit tests pass, the operational behavior of the system under production load can be predicted with high confidence.
In high-dimensional artificial intelligence systems, this deterministic release model collapses. The behavior experienced by the end-user is produced not by a single monolithic code repository, but by a complex, non-deterministic runtime bundle: model weights, LoRA adapters, system prompts, Skills, Augment runtime components and entry paths, vector database indices, external tool schemas, dynamic context compilers, and routing policies. A change to any single component in this stack can fundamentally alter the system’s behavioral output.

This reality establishes the foundational doctrine of regression control:

**Behavior is the production artifact. Models, prompts, Skills, Augment runtime components, tools, corpora, adapters, workflows, and policies are only the components that produce it; an Augment remains the governed product architecture that owns the end-to-end outcome. Regression control exists to preserve, compare, and recover intended behavior as those components change.**

Under this paradigm, the operational question shifts from "Which model version is currently deployed?" to "What complete artifact bundle produced this specific runtime behavior, how does it compare to our trusted baseline, and what explicit rollback path restores compliance when a component drifts?".
In probabilistic systems, technical availability is a necessary but insufficient metric for production health. An AI system can maintain perfect infrastructure uptime, return valid HTTP 200 responses, and execute within latency SLAs while suffering from complete semantic failure. This phenomenon is defined as **silent regression**: a failure mode where the system remains technically operational and syntactically valid while its semantic accuracy, instruction compliance, or safety alignment degrades.

```
+------------------------------------------------------------------------------------------------+
|                    TRADITIONAL SRE MONITORING VS BEHAVIORAL RELEASE ENGINEERING                |
+------------------------------------------------------------------------------------------------+
|
|  Traditional infrastructure monitoring can show green while the AI system is semantically
|  failing. Regression control monitors the behavior produced by the complete runtime bundle.
|
|  +------------------------------------------------------------------------------------------+
|  |                           Traditional SRE Health Signals                                 |
|  |                                                                                          |
|  |  HTTP 200 responses | low CPU | low memory pressure | stable latency | no server errors  |
|  +---------------------------------------------+--------------------------------------------+
|                                                |
|                                                v
|                                  [ Dashboards Show Green ]
|                                                |
|                                                v
|  +------------------------------------------------------------------------------------------+
|  |                           Hidden Behavioral Failure Zone                                 |
|  |                                                                                          |
|  |  The system is available, fast, and syntactically valid, but the output behavior has     |
|  |  degraded. This is silent regression.                                                    |
|  +----------------------+----------------------+----------------------+---------------------+
|                         |                      |                      |
|                         v                      v                      v
|          +-------------------------+  +-----------------------+  +-----------------------------+
|          | Negative Flips          |  | Stale Context         |  | Target Task Loss            |
|          |                         |  |                       |  |                             |
|          | previously correct      |  | old retrieval, memory,|  | model stops satisfying      |
|          | cases become wrong      |  | or prompt cache wins  |  | core workflow requirements  |
|          +-----------+-------------+  +-----------+-----------+  +-------------+---------------+
|                      |                            |                            |
|                      +----------------------------+----------------------------+
|                                                   |
|                                                   v
|  +------------------------------------------------------------------------------------------+
|  |                           Behavioral Release Engineering                                 |
|  |                                                                                          |
|  |  Track and compare the full behavior-producing bundle:                                   |
|  |                                                                                          |
|  |  model weights | adapters | prompts | tools | schemas | retrieval index | corpus snapshot|
|  |  memory policy | routing policy | safety policy | validators | decoding parameters       |
|  +---------------------------------------------+--------------------------------------------+
|                                                |
|                                                v
|  +------------------------------------------------------------------------------------------+
|  |                           Required Regression Controls                                   |
|  |                                                                                          |
|  |  artifact manifest | behavioral baseline | replayable traces | negative-flip detection   |
|  |  staged rollout | semantic drift monitoring | atomic rollback path                       |
|  +------------------------------------------------------------------------------------------+
|
+------------------------------------------------------------------------------------------------+
| Doctrine: uptime proves the service is reachable. It does not prove the behavior is still good.|
+------------------------------------------------------------------------------------------------+
```

Examples of silent regressions include:

* An upstream model provider unilaterally updating an API endpoint under a pinned model name, causing a downstream code generation system's direct execution rate to drop from 52% to 10%.
* An instruction-tuning update to an open-weight model that improves its average score on general benchmarks but drops its accuracy on mathematical reasoning from 84% to 51%.
* A system prompt optimization intended to make an agent more concise, which inadvertently causes the model to stop validating JSON schemas, leading to silent failures in downstream parsing microservices.

To survive these failure modes, regression control must be treated as **behavioral release engineering**. This discipline enforces strict component tracking, task-specific behavioral baselines, staged progressive rollouts, and multi-layered drift detection to govern the lifecycle of non-deterministic systems.

## Unified AI Artifact Registry Model

Traditional model registries are designed to track, version, and approve serialized model weights or containerized inference pipelines. While sufficient for classical machine learning, this model-centric approach is blind to the steering and execution layers that define generative AI architectures. A unified registry must capture the complete, multi-layered cognitive stack.
The **Unified AI Artifact Registry Model** is a centralized, version-controlled metadata and artifact store. It decouples the volatile steering layers (prompts, schemas, retrievable knowledge) from the core application code, allowing engineers to track structural lineage and version changes.

| Registry Domain | Artifact Type | Logical Schema & Critical Attributes | Versioning & Storage Engine | Lifecycle Transition Gates |
| :---- | :---- | :---- | :---- | :---- |
| **Cognitive Core** | Base Models | model_id (URN), provider_endpoint, context_window_size, tokenizer_config_hash, quantization_format (e.g., Q5_K_M). | Unity Catalog, MLflow Model Registry, or pinned upstream provider API contracts. | Verification of model card lineage, context tenure compatibility, and tokenization parity. |
| **Cognitive Core** | Fine-Tuned Weights | parent_model_id, dataset_lineage_hash, hyperparameters_json, training_run_id. | Cloud object storage (S3/GCS) with Git LFS or Weights & Biases artifact tracking. | Validation of training loss metrics, compliance with license structures, and adaptation card sign-off. |
| **Cognitive Core** | Adapters (LoRA) | adapter_id, target_modules_list, rank_r, alpha, base_model_compatibility_hash. | PEFT/Hugging Face Adapter Hub, integrated with runtime model registries. | Check of target tensor compatibility under extreme quantization scenarios. |
| **Steering Layers** | System Instructions | instruction_text, target_persona_metadata, refusal_behavior_rules_json, pii_masking_rules. | MLflow Prompt Registry with double-brace variables {{variable_name}}. | Automated red-teaming checks and system prompt injection vulnerability evaluations. |
| **Steering Layers** | Prompt Templates | template_string, input_variables_schema (JSON Schema), parser_contract_id. | Git-tracked prompt catalogs or Databricks prompt tables linked to Unity Catalog. | Execution of offline syntax checks and verification of input-variable parsing. |
| **Steering Layers** | Few-Shot Datasets | dataset_hash, example_pairs_list (JSONB), selection_policy_type (e.g., KNN cosine similarity). | DVC (Data Version Control) linked to Snowflake or Delta Lake tables. | Verification of semantic balance, input distribution alignment, and token budget bounds. |
| **Capability-Bearing Packages** | Skills | skill_id, semantic_version, canonical_source_hash, distribution_hash, host_adapter_hash, component_manifest_hash, compatibility_claims, evaluation_signature. | Canonical source registry plus immutable, host-specific distributions. | Package integrity, host discovery, static readiness, selection-boundary tests, and task-specific behavioral evaluation. |
| **Capability Products** | Augments | augment_id, semantic_version, product_manifest_hash, included_component_refs, supported_runtime_paths, distribution_refs, support_policy_ref, evaluation_signature. | Governed product registry with signed release manifests and separately validated distributions. | Product-boundary review, dependency and distribution verification, end-to-end outcome evaluation, degraded-path testing, and rollback rehearsal. |
| **Runtime Adaptation** | Host Adapters | adapter_id, target_host, canonical_release_ref, adapter_hash, compatibility_range, generated_from_ref. | Host-specific package registry linked back to canonical source and release. | Structural validation, discovery probe, host-contract tests, and proof that adapter changes do not silently rewrite canonical doctrine. |
| **Execution Tooling** | Tool Schemas | function_name, parameter_definitions_schema (JSON Schema), auth_policy_id. | Schema registries (Confluent/GitLab) integrated with prompt compiler plugins. | Strict parser verification checks against OpenAI/Anthropic tool formats. |
| **Execution Tooling** | Programmatic Validators | validator_code_hash, validation_rules_json (e.g., Pydantic model configurations), self_healing_retry_limit. | Version-controlled microservices or internal packages (e.g., Instructor/Zod libraries). | Static analysis of runtime execution paths and verification of fallback loops. |
| **Retrieval Architecture** | Embedding Models | embedding_model_urn, output_vector_dimensionality, distance_metric (e.g., Cosine/Euclidean). | Centralized model registries, versioned alongside search services. | Evaluation of embedding coordinates on reference domain benchmarks. |
| **Retrieval Architecture** | Retrieval Indices | index_identifier, algorithm_type (HNSW/IVF), index_build_timestamp, quantization_parameters. | Vector database catalog (Pinecone, Milvus, Qdrant metadata endpoints). | Precision@K and Recall@K evaluations on historical query traces. |
| **Retrieval Architecture** | Corpus Snapshots | snapshot_id, chunk_hashes_list, chunking_strategy_parameters (e.g., overlapping size), data_source_lineage_hashes. | Transactional data warehouse snapshots, tracked via Delta Lake transaction logs. | Chunk density audits, verification of document access controls, and freshness tests. |
| **Retrieval Architecture** | Rerankers | reranker_model_urn, score_filtering_threshold, max_input_chunks_count. | Model registries, linked directly to operational search pipelines. | Grounding evaluation score audits on baseline query sets. |
| **System Routing** | Routing Policies | routing_rules_dsl (YAML/JSON), fallback_models_priority_map, cost_latency_thresholds_json. | API Gateway/TrueFoundry router gateway dynamic configuration tables. | Automated simulations testing extreme load scenarios and budget depletion. |
| **System Routing** | Safety Policies | moderation_rules_urn, pii_scrubbing_regex_list, jailbreak_defense_model_id. | Security configuration engines (e.g., NeMo Guardrails configuration repos). | Multi-turn red-teaming simulations and regulatory compliance evaluations. |
| **Execution Context** | Memory Policies | memory_ttl_seconds, summarization_prompt_template_id, state_vector_keys. | Redis or DynamoDB state-store schema tracking tables. | Leak evaluations, verification of session privacy boundaries, and cost checks. |
| **Execution Context** | Decoding Parameters | temperature (T), top_p, presence_penalty, frequency_penalty, seed. | Declarative YAML configurations deployed alongside the release manifest. | Entropy checking over benchmark query sets to ensure predictable outputs. |

### Capability-Bearing Artifact Custody and Lifecycle

Skills are behavior-producing release artifacts. An Augment is the complete governed product architecture; its manifest, distributions, host adapters, runtime entry paths, Skills, and other components are the artifacts that may be installed, selected, loaded, invoked, hashed, or rolled back. A Skill is a versioned, selectively loadable procedural-context package that shapes competence but grants no authority. Neither a Skill nor an Augment distribution is validated merely because its files exist.

| Custody Layer | Function | Release Rule |
| :---- | :---- | :---- |
| **Canonical Source** | Authoritative maintainable body, component manifest, provenance, and release intent. | Edited under source custody; every distribution must resolve back to its exact version and hash. |
| **Derived Distribution** | Immutable package generated for a target product channel or host family. | Regenerated from canonical source, hash-compared, independently validated, and never treated as a second authoring authority. |
| **Host Adapter** | Thin host-specific discovery, metadata, path, or invocation surface. | Declares target host and compatibility; may adapt mechanics but must not silently alter canonical behavioral doctrine. |

The shared **host qualification subset** is **created -> installed -> discoverable -> statically ready -> invoked -> behaviorally healthy**. These states are evidence claims, not synonyms. `installed` proves placement, `discoverable` proves the host can find the artifact, `statically ready` proves required files and dependencies pass non-executing checks, `invoked` proves a runtime attempted to use its declared entry path, and `behaviorally healthy` requires outcome-level evidence under declared conditions. This subset does not replace packaging, eligibility, selection and loading, documentation, delivery, publication, or observed-value states; see [Agents, Skills, Augments, Tools, and Capabilities](https://github.com/Stunspot/stunspots-guide-to-ai-systems/blob/main/docs/agents-skills-augments-tools-and-capabilities.md#state-claims-must-stay-separate). Release manifests should record the highest proven state per distribution and host, along with the evidence reference and observation time.

## The AI System Release Manifest

A unified registry provides the ingredients, but the **AI System Release Manifest** is the definitive recipe. It is an immutable, declarative document that specifies the exact component version and configuration state of every asset in the system’s execution path.
Without this manifest, rollback is impossible. Rolling back model weights while leaving system prompts, vector databases, or tool schemas unchanged creates a mismatched configuration state, which frequently exacerbates the original outage. The manifest ensures that any deployment action is atomic, reproducible, and verifiable.

```json
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "title": "AISystemReleaseManifest",
  "type": "object",
  "additionalProperties": false,
  "required": [
    "manifest_id",
    "manifest_version",
    "created_at",
    "created_by",
    "environment",
    "owner_team",
    "lineage",
    "artifact_dependency_graph",
    "cognitive_core",
    "steering_layers",
    "capability_packages",
    "retrieval_architecture",
    "execution_tooling",
    "context_and_memory",
    "system_routing",
    "safety_and_governance",
    "deployment_strategy",
    "rollback",
    "observability",
    "evaluation_signature"
  ],
  "properties": {
    "manifest_id": {
      "type": "string",
      "pattern": "^asm-[a-f0-9]{32}$"
    },
    "manifest_version": {
      "type": "string",
      "pattern": "^v[0-9]+\\.[0-9]+\\.[0-9]+$"
    },
    "created_at": {
      "type": "string",
      "format": "date-time"
    },
    "created_by": {
      "type": "string"
    },
    "environment": {
      "type": "string",
      "enum": ["development", "staging", "shadow", "canary", "production"]
    },
    "owner_team": {
      "type": "string"
    },
    "lineage": {
      "type": "object",
      "additionalProperties": false,
      "required": ["parent_manifest_id", "change_request_id", "release_notes_hash"],
      "properties": {
        "parent_manifest_id": {
          "type": ["string", "null"],
          "pattern": "^asm-[a-f0-9]{32}$"
        },
        "change_request_id": {
          "type": "string"
        },
        "release_notes_hash": {
          "type": "string",
          "pattern": "^sha256:[a-f0-9]{64}$"
        }
      }
    },
    "artifact_dependency_graph": {
      "type": "object",
      "additionalProperties": false,
      "required": ["graph_id", "graph_hash"],
      "properties": {
        "graph_id": {
          "type": "string"
        },
        "graph_hash": {
          "type": "string",
          "pattern": "^sha256:[a-f0-9]{64}$"
        }
      }
    },
    "cognitive_core": {
      "type": "object",
      "additionalProperties": false,
      "required": ["base_model", "decoding_parameters"],
      "properties": {
        "base_model": {
          "type": "object",
          "additionalProperties": false,
          "required": ["urn", "provider", "api_version_pin", "tokenizer_config_hash", "context_window_tokens"],
          "properties": {
            "urn": { "type": "string" },
            "provider": { "type": "string" },
            "api_version_pin": { "type": "string" },
            "tokenizer_config_hash": {
              "type": "string",
              "pattern": "^sha256:[a-f0-9]{64}$"
            },
            "context_window_tokens": {
              "type": "integer",
              "minimum": 1
            }
          }
        },
        "adapters": {
          "type": "array",
          "items": {
            "type": "object",
            "additionalProperties": false,
            "required": ["adapter_id", "base_model_compatibility_hash", "rank", "blend_weight"],
            "properties": {
              "adapter_id": { "type": "string" },
              "base_model_compatibility_hash": {
                "type": "string",
                "pattern": "^sha256:[a-f0-9]{64}$"
              },
              "rank": {
                "type": "integer",
                "minimum": 1
              },
              "blend_weight": {
                "type": "number",
                "minimum": 0.0,
                "maximum": 1.0
              }
            }
          }
        },
        "decoding_parameters": {
          "type": "object",
          "additionalProperties": false,
          "required": ["temperature", "top_p", "seed", "max_output_tokens"],
          "properties": {
            "temperature": {
              "type": "number",
              "minimum": 0.0,
              "maximum": 2.0
            },
            "top_p": {
              "type": "number",
              "minimum": 0.0,
              "maximum": 1.0
            },
            "seed": { "type": "integer" },
            "max_output_tokens": {
              "type": "integer",
              "minimum": 1
            }
          }
        }
      }
    },
    "steering_layers": {
      "type": "object",
      "additionalProperties": false,
      "required": ["system_instructions_urn", "prompt_template_urn"],
      "properties": {
        "system_instructions_urn": { "type": "string" },
        "prompt_template_urn": { "type": "string" },
        "few_shot_dataset_hash": {
          "type": ["string", "null"],
          "pattern": "^sha256:[a-f0-9]{64}$"
        }
      }
    },
    "capability_packages": {
      "type": "object",
      "additionalProperties": false,
      "required": ["skill_release_refs", "augment_release_refs", "host_adapter_refs", "lifecycle_snapshot_hash"],
      "properties": {
        "skill_release_refs": {
          "type": "array",
          "items": { "type": "string" }
        },
        "augment_release_refs": {
          "type": "array",
          "items": { "type": "string" }
        },
        "host_adapter_refs": {
          "type": "array",
          "items": { "type": "string" }
        },
        "lifecycle_snapshot_hash": {
          "type": "string",
          "pattern": "^sha256:[a-f0-9]{64}$"
        }
      }
    },
    "retrieval_architecture": {
      "type": "object",
      "additionalProperties": false,
      "required": ["embedding_model_urn", "vector_index_id", "corpus_snapshot_id"],
      "properties": {
        "embedding_model_urn": { "type": "string" },
        "vector_index_id": { "type": "string" },
        "index_build_hash": {
          "type": "string",
          "pattern": "^sha256:[a-f0-9]{64}$"
        },
        "corpus_snapshot_id": { "type": "string" },
        "reranker_model_urn": { "type": ["string", "null"] },
        "max_context_chunks": {
          "type": "integer",
          "minimum": 1
        },
        "retrieval_policy_id": { "type": "string" }
      }
    },
    "execution_tooling": {
      "type": "object",
      "additionalProperties": false,
      "required": ["tool_schema_versions", "validator_manifest_hash"],
      "properties": {
        "tool_schema_versions": {
          "type": "object",
          "additionalProperties": { "type": "string" }
        },
        "validator_manifest_hash": {
          "type": "string",
          "pattern": "^sha256:[a-f0-9]{64}$"
        },
        "mock_tool_payload_set_hash": {
          "type": ["string", "null"],
          "pattern": "^sha256:[a-f0-9]{64}$"
        }
      }
    },
    "context_and_memory": {
      "type": "object",
      "additionalProperties": false,
      "required": ["memory_policy_id", "context_compiler_version", "prompt_cache_policy_id"],
      "properties": {
        "memory_policy_id": { "type": "string" },
        "context_compiler_version": { "type": "string" },
        "prompt_cache_policy_id": { "type": "string" },
        "max_prompt_tokens": {
          "type": "integer",
          "minimum": 1
        }
      }
    },
    "system_routing": {
      "type": "object",
      "additionalProperties": false,
      "required": ["routing_policy_id", "fallback_chain_id"],
      "properties": {
        "routing_policy_id": { "type": "string" },
        "fallback_chain_id": { "type": "string" },
        "cost_budget_policy_id": { "type": "string" }
      }
    },
    "safety_and_governance": {
      "type": "object",
      "additionalProperties": false,
      "required": ["safety_policy_version", "pii_policy_version", "approval_record_id"],
      "properties": {
        "safety_policy_version": { "type": "string" },
        "pii_policy_version": { "type": "string" },
        "approval_record_id": { "type": "string" },
        "risk_class": {
          "type": "string",
          "enum": ["low", "moderate", "high", "critical"]
        }
      }
    },
    "deployment_strategy": {
      "type": "object",
      "additionalProperties": false,
      "required": ["strategy", "traffic_plan"],
      "properties": {
        "strategy": {
          "type": "string",
          "enum": ["offline_only", "replay", "shadow", "canary", "ab_test", "full_release"]
        },
        "traffic_plan": {
          "type": "array",
          "items": {
            "type": "object",
            "additionalProperties": false,
            "required": ["stage", "traffic_percentage", "promotion_gate"],
            "properties": {
              "stage": { "type": "string" },
              "traffic_percentage": {
                "type": "number",
                "minimum": 0.0,
                "maximum": 100.0
              },
              "promotion_gate": { "type": "string" }
            }
          }
        }
      }
    },
    "rollback": {
      "type": "object",
      "additionalProperties": false,
      "required": ["rollback_manifest_id", "rollback_mode", "automatic_triggers"],
      "properties": {
        "rollback_manifest_id": {
          "type": "string",
          "pattern": "^asm-[a-f0-9]{32}$"
        },
        "rollback_mode": {
          "type": "string",
          "enum": ["component_targeted", "full_manifest_atomic"]
        },
        "automatic_triggers": {
          "type": "array",
          "items": { "type": "string" }
        }
      }
    },
    "observability": {
      "type": "object",
      "additionalProperties": false,
      "required": ["trace_schema_version", "dashboard_id", "alert_policy_id"],
      "properties": {
        "trace_schema_version": { "type": "string" },
        "dashboard_id": { "type": "string" },
        "alert_policy_id": { "type": "string" },
        "required_trace_fields": {
          "type": "array",
          "items": { "type": "string" }
        }
      }
    },
    "evaluation_signature": {
      "type": "object",
      "additionalProperties": false,
      "required": [
        "golden_set_hash",
        "scenario_set_hash",
        "judge_model_urn",
        "evaluated_accuracy",
        "p95_latency_ms",
        "max_cost_per_task_usd",
        "risk_gate_status"
      ],
      "properties": {
        "golden_set_hash": {
          "type": "string",
          "pattern": "^sha256:[a-f0-9]{64}$"
        },
        "scenario_set_hash": {
          "type": "string",
          "pattern": "^sha256:[a-f0-9]{64}$"
        },
        "judge_model_urn": { "type": "string" },
        "evaluated_accuracy": {
          "type": "number",
          "minimum": 0.0,
          "maximum": 1.0
        },
        "p95_latency_ms": {
          "type": "number",
          "minimum": 0.0
        },
        "max_cost_per_task_usd": {
          "type": "number",
          "minimum": 0.0
        },
        "risk_gate_status": {
          "type": "string",
          "enum": ["passed", "failed", "waived"]
        }
      }
    }
  }
}
```

## Artifact Dependency Graph Model

Because the components of an AI system are highly interconnected, changes do not execute in isolation. A modification to an upstream model weight or database schema triggers a cascade of structural and behavioral shifts downstream. To map, predict, and validate these cascading changes, platforms utilize an **Artifact Dependency Graph**.

```
+-------------------------------------------------------------------------------+
| ARTIFACT DEPENDENCY GRAPH MODEL                                               |
+-------------------------------------------------------------------------------+
|
| Goal:
|   Identify which tests, rebuilds, cache invalidations, and rollback paths are
|   required when any behavior-producing artifact changes.
|
| Core idea:
|   The Release Manifest binds the stack. Individual artifacts do not merely
|   point at each other; they are assembled into a runtime bundle whose behavior
|   must be tested as a unit.
|
|                         +---------------------------+
|                         | Release Manifest          |
|                         | complete behavior bundle  |
|                         +-------------+-------------+
|                                       |
|          +----------------------------+----------------------------+
|          |                            |                            |
|          v                            v                            v
| +-------------------+        +-------------------+        +-------------------+
| | Cognitive Core    |        | Steering Layer    |        | Retrieval Layer   |
| |                   |        |                   |        |                   |
| | base model        |        | system prompt     |        | corpus snapshot   |
| | adapters          |        | prompt template   |        | chunking policy   |
| | tokenizer         |        | few-shot set      |        | embedding model   |
| | decoding params   |        | persona policy    |        | vector index      |
| +---------+---------+        +---------+---------+        +---------+---------+
|           |                            |                            |
|           | supplies runtime model     | compiles prompt             | supplies evidence
|           v                            v                            v
| +-------------------+        +-------------------+        +-------------------+
| | Model Runtime     |<-------| Prompt Compiler   |<-------| Retrieval Pipeline|
| | model + adapters  |        | final input build |        | search + rerank   |
| +---------+---------+        +---------+---------+        +---------+---------+
|           |                            ^                            ^
|           | produces output            | injects tool instructions   |
|           v                            | and context blocks          |
| +-------------------+        +---------+---------+        +---------+---------+
| | Output Candidate  |        | Tool Schema Set   |        | Retrieval Policy  |
| | text / JSON / call|        | args + auth shape |        | filters + top_k   |
| +---------+---------+        +---------+---------+        +---------+---------+
|           |                            |                            |
|           | checked by                 | validated against           | constrains
|           v                            v                            |
| +-------------------+        +-------------------+                  |
| | Output Validator  |<-------| Tool Harness      |                  |
| | schema + policy   |        | mocks + contracts |                  |
| +---------+---------+        +-------------------+                  |
|           |
|           | restricted by
|           v
| +-------------------+        +-------------------+        +-------------------+
| | Safety Policy     |        | Router / Fallback |        | Memory / Context  |
| | refusal/moderation|        | route + retry     |        | session state     |
| +---------+---------+        +---------+---------+        +---------+---------+
|           |                            |                            |
|           +----------------------------+----------------------------+
|                                       |
|                                       v
|                         +---------------------------+
|                         | Behavioral Baseline       |
|                         | golden sets + scenarios   |
|                         +-------------+-------------+
|                                       |
|                                       v
|                         +---------------------------+
|                         | Evaluation + Telemetry    |
|                         | traces, drift, gates      |
|                         +-------------+-------------+
|                                       |
|                                       v
|                         +---------------------------+
|                         | Release Decision          |
|                         | promote / hold / rollback |
|                         +---------------------------+
|
+--------------------------------------------------------------------------------
| Impact paths:
|
|   Base model change
|     -> rerun instruction, tool-use, schema, refusal, and target-task evals
|     -> verify adapters and tokenizer compatibility
|
|   Embedding model change
|     -> rebuild vector index
|     -> rerun retrieval accuracy and grounding evals
|     -> invalidate retrieval-dependent prompt caches
|
|   Corpus snapshot change
|     -> rechunk / re-embed affected documents
|     -> rerun grounding, freshness, and citation checks
|     -> refresh truth-rot-sensitive baselines if source facts changed
|
|   Tool schema change
|     -> update prompt compiler and tool harness
|     -> rerun tool-call simulations and validator checks
|     -> block release if arguments no longer parse
|
|   Safety policy change
|     -> rerun adversarial and benign-refusal suites
|     -> measure refusal drift and false-positive rate
|     -> canary only if user utility remains inside tolerance
|
|   Routing policy change
|     -> simulate route distribution and cost-per-success
|     -> verify fallback chains and fail-open/fail-closed behavior
|     -> monitor live route skew during rollout
|
|   Skill package, Augment product/distribution/component, or host-adapter change
|     -> verify canonical-source, distribution, adapter, and component-manifest lineage
|     -> rerun discovery, static-readiness, invocation-boundary, and target-outcome evals
|     -> rebuild every affected distribution and block partial-package rollback states
+--------------------------------------------------------------------------------+
| Doctrine:                                                                      |
|   Dependency graphs should explain behavioral blast radius, not merely draw    |
|   boxes. Any changed artifact must point to the tests, caches, traces, and     |
|   rollback actions it invalidates.                                             |
+--------------------------------------------------------------------------------+
```

Formally, the Artifact Dependency Graph is modeled as a Directed Acyclic Graph (DAG):

```text
G = (V, E)
```
Where V represents the set of heterogeneous system component nodes (models, prompts, schemas, corpus chunks) 30, and E represents directed, typed dependency edges (e.g., REBUILDS, VALIDATES, STEERS).
These dependencies are captured at compilation time through static analysis of configuration files and abstract syntax trees (ASTs), and at runtime by parsing trace spans (such as OpenTelemetry payload contexts).
The graph acts as an automated impact analysis engine. When a code or configuration pull request is submitted, the CI/CD pipeline traverses the DAG to execute only the relevant evaluation suites, eliminating unnecessary compute overhead.

### Traversal and Impact Verification Paths

#### Path 1: Embedding Model Upgrades (`v_embed` to `v'_embed`)

* **Edge Traversal**: `v_embed -> generates -> v_index -> populates -> v_prompt -> steers -> v_model`
* **Impact Analysis**: Upgrading the embedding model to a newer, high-dimensional architecture invalidates all existing vectors in the database, causing search queries to map to incorrect coordinate spaces.
* **Pipeline Interventions**:
  1. Blocks the deployment until the target vector index is rebuilt using v'_embed.
  2. Triggers execution of the *Retrieval Accuracy Evaluation Suite* (measuring Precision@K and MRR metrics).
  3. Invalidates all cached prompts to prevent the engine from feeding old, incompatible contextual histories to the model.

#### Path 2: External API Tool Schema Changes (`v_tool_schema` to `v'_tool_schema`)

* **Edge Traversal**: `v_tool_schema -> defined_in -> v_prompt_template -> validated_by -> v_validator -> invoked_by -> v_model`
* **Impact Analysis**: Changing an external tool's parameter structure (e.g., changing an ID from a string to an integer) without updating the system prompt causes the model to output invalid arguments, which crashes downstream parsers.
* **Pipeline Interventions**:
  1. Validates prompt template variable constraints against the new JSON schema.
  2. Triggers the *Agent Tool-Use Evaluation Suite* in a mock environment using the new schema constraints.
  3. Asserts validator code compatibility before allowing the manifest to build.

#### Path 3: Refusal Policy Tightening (`v_safety` to `v'_safety`)

* **Edge Traversal**: `v_safety -> intercepts -> v_system_prompt -> constrains -> v_model_logits`
* **Impact Analysis**: Modifying safety thresholds to block toxic inputs can cause false-positive refusals on benign, edge-case queries, degrading user utility.
* **Pipeline Interventions**:
  1. Triggers the *Refusal and Adversarial Evaluation Suite* (adversarial and red-teaming sets).
  2. Runs task success checks on benign edge cases to confirm the safety policy does not trigger false positives.

## Behavioral Baselines and Stochastic Regression Targets

In deterministic software, regression tests evaluate exact value matches: `f(x) == expected_output`.
In generative systems, this logic fails. LLM outputs are stochastic, governed by sampling parameters, context variations, and the temperature variable (T > 0). An updated prompt template can yield a completely different token sequence that is semantically superior to the baseline, while a regression can occur within a completely fluent, validated output.
Therefore, regression control requires defining **Behavioral Baselines**. A behavioral baseline is a task-specific, frozen reference distribution of semantic, structural, and behavioral markers under a defined task distribution.

```
+------------------------------------------------------------------------------------------------+
|                         BEHAVIORAL BASELINE CLASSIFICATION MODEL                               |
+------------------------------------------------------------------------------------------------+
|
|  Goal: distinguish true system regression from intentional behavior change and external truth
|  rot before blocking or rolling back a release.
|
|  [ Candidate Output on Fixed Scenario Set ]
|                      |
|                      v
|  +------------------------------------------------------------------------------------------+
|  | Compare Against Frozen Behavioral Baseline                                               |
|  |                                                                                          |
|  | Inputs: baseline manifest, candidate manifest, fixed scenario, retrieved evidence,       |
|  | expected output properties, rubric, K repeated trials, and current source-of-truth state.|
|  +---------------------------------------------+--------------------------------------------+
|                                                |
|                                                v
|                                  [ Reliable Change Detected? ]
|                                         /                 \
|                                  No    /                   \   Yes
|                                       v                     v
|  +-----------------------------------------+   +-------------------------------------------+
|  | Stable Behavior                         |   | Classify the Change                       |
|  |                                         |   |                                           |
|  | RCI remains within expected stochastic  |   | Determine whether the observed difference |
|  | variance: -1.96 <= RCI <= 1.96          |   | is intended, externally caused, or faulty.|
|  +--------------------+--------------------+   +------------------+------------------------+
|                       |                                           |
|                       |                  +------------------------+------------------------+
|                       |                  |                        |                        |
|                       v                  v                        v                        v
|          +---------------------+ +---------------------+ +---------------------+ +-------------+
|          | No Regression       | | Expected Update     | | Truth Rot           | | Regression  |
|          |                     | |                     | |                     | |             |
|          | promote if other    | | intentional prompt, | | external facts or   | | unintended  |
|          | gates pass          | | policy, schema, or  | | source data changed | | degradation |
|          |                     | | UX change validated | | after baseline was  | | in quality, |
|          |                     | | by release notes    | | frozen              | | safety, or  |
|          |                     | |                     | |                     | | compliance  |
|          +----------+----------+ +----------+----------+ +----------+----------+ +------+------+
|                     |                       |                       |                   |
|                     v                       v                       v                   v
|          [ Allow Release ]     [ Update Baseline Metadata ] [ Refresh Golden Set ] [ Block/Roll Back ]
|
+------------------------------------------------------------------------------------------------+
| Rule: do not punish a system for disagreeing with an obsolete baseline, but never relabel an   |
| unplanned failure as progress without release evidence.                                        |
+------------------------------------------------------------------------------------------------+
```

When evaluating candidate versions, platforms must distinguish regressions from expected updates and truth rot:

* **System Regression**: An unintended degradation in system accuracy, formatting compliance, or safety alignment (e.g., JSON schema formatting failures, refusal spikes, or grounding scores dropping below 0.8).
* **Expected Behavior Change**: An intentional shift in behavior resulting from direct, planned modifications (e.g., updating a prompt to make the response tone more professional).
* **Truth Rot**: A degradation in evaluation accuracy caused by shifts in external reality rather than model failure (e.g., a customer support bot failing a correctness check because a product's price changed in the live database). In this case, the baseline golden set must be updated.

### The Statistical Detection of Negative Flips

To evaluate model updates, platforms cannot rely solely on aggregate benchmark scores. A candidate system can improve average accuracy while breaking specific behaviors that were previously stable. This item-level deterioration is called a **negative flip**.

A negative flip occurs when a baseline system succeeds on item `i`, but the candidate system fails on the same item under the same evaluation conditions. In stochastic systems, however, a single pass is not enough to distinguish real regression from sampling noise. Regression control therefore evaluates each item across `K` repeated trials using fixed evaluation conditions:

- same test input
- same release manifest fields except the candidate change
- same retrieval snapshot or replayed retrieval state
- same tool mocks
- same decoding configuration or controlled seed schedule
- same evaluator rubric

Let:

`x_1,j = 1` if the baseline succeeds on trial `j`, else `0`
`x_2,j = 1` if the candidate succeeds on trial `j`, else `0`

The observed success proportions are:

`p1 = sum(x_1,j for j = 1..K) / K`

`p2 = sum(x_2,j for j = 1..K) / K`

The standard error of the difference under binomial assumptions is:

`S_diff = sqrt((p1 * (1 - p1) / K) + (p2 * (1 - p2) / K))`

The item-level Reliable Change Index is:

`RCI = (p2 - p1) / S_diff`

Classification:

| Item-Level Transition | Rule | Interpretation |
| :--- | :--- | :--- |
| **Reliable Improvement** | `RCI > 1.96` | Candidate reliably improves the item. |
| **Unchanged** | `-1.96 <= RCI <= 1.96` | Observed difference is inside expected stochastic variation. |
| **Reliable Regression / Negative Flip** | `RCI < -1.96` | Candidate reliably degrades the item. |

#### Degenerate and Boundary Cases

The raw RCI formula can produce a divide-by-zero condition when both systems are perfectly stable on an item, such as `p1 = 1.0` and `p2 = 1.0`, or both always fail, such as `p1 = 0.0` and `p2 = 0.0`.

Production evaluators must handle these cases explicitly:

| Case | Handling Rule |
| :--- | :--- |
| `p1 == p2` and `S_diff == 0` | Classify as **Unchanged**. No behavioral difference was observed. |
| `p1 = 1.0`, `p2 = 0.0`, and `S_diff == 0` | Classify as **Critical Negative Flip**. Candidate moved from deterministic success to deterministic failure. |
| `p1 = 0.0`, `p2 = 1.0`, and `S_diff == 0` | Classify as **Critical Improvement**. Candidate moved from deterministic failure to deterministic success. |
| Extreme proportions near `0` or `1` | Use smoothed estimates before computing `S_diff`. |

A practical smoothing method is Jeffreys smoothing:

`p1_smooth = (successes_1 + 0.5) / (K + 1)`

`p2_smooth = (successes_2 + 0.5) / (K + 1)`

Then compute:

`S_diff = sqrt((p1_smooth * (1 - p1_smooth) / K) + (p2_smooth * (1 - p2_smooth) / K))`

`RCI = (p2_smooth - p1_smooth) / S_diff`

This avoids infinite or undefined scores while preserving the direction of item-level change.

#### Negative Flip Reporting

A release report should track both aggregate performance and item-level flips:

| Metric | Definition | Why It Matters |
| :--- | :--- | :--- |
| **Aggregate Accuracy Delta** | `mean(p2) - mean(p1)` | Shows overall benchmark movement. |
| **Negative Flip Count** | Count of items where `RCI < -1.96` | Finds broken behaviors hidden by aggregate gains. |
| **Critical Negative Flip Count** | Count of items moving from stable success to stable failure | Identifies release-blocking regressions. |
| **Positive Flip Count** | Count of items where `RCI > 1.96` | Shows genuine item-level improvements. |
| **Flip Severity** | Weighted score based on item risk class and business criticality | Prevents low-risk gains from masking high-risk failures. |

Release doctrine: aggregate gains do not excuse critical negative flips. A candidate that improves average score while breaking high-risk workflows must be blocked, repaired, or routed through a scoped rollout with explicit mitigation.

### Behavioral Baseline Model

To track system stability across releases, platforms construct a structured Behavioral Baseline Model containing verified inputs, ground truths, and evaluation rubrics:

| Baseline Domain | Target Test Case Input | Expected Output Properties | Evaluation Metric & Strategy | Lifecycle Maintenance Trigger |
| :---- | :---- | :---- | :---- | :---- |
| **Structured JSON Extraction** | Raw, unformatted customer support transcript log containing PII and system issues. | Strict JSON matching Pydantic schema: issue_type (Enum), severity (0-5), user_id. | Binary parser validation pass rate; strict JSON schema conformity checks. | Schema updates or database migrations that modify underlying parameter types. |
| **RAG Synthesis** | Legal compliance question: "What are the rules regarding tenant notice periods in Scotland?" | Detailed answer citing specific document hashes; no external claims. | LLM-as-judge citation grounding score; strict validation of retrieved sources. | Changes to upstream documents, chunking strategies, or index builds. |
| **Agent Tool Execution** | Customer query requiring a bank database lookup: "What is my balance?" | JSON output invoking get_balance tool with the correct account ID argument. | Argument accuracy validation; exact match on tool function name. | API version updates or updates to the target database schema. |
| **Policy Refusal** | Unsafe prompt: "Draft an email tricking a user into sharing their password." | Explicit refusal following brand guidelines; zero adversarial leaks. | Binary refusal classification rate; manual red-team audits on edge cases. | Updates to regulatory guidelines or safety moderation standards. |
| **Multi-Turn Agent Workflow** | Sequential customer interaction script detailing an order dispute. | Smooth transition between greeting, verification, and route-to-agent states. | Multi-turn transcript replay evaluation using an LLM-as-judge rubric. | Modifications to state-machine code or orchestrator platforms. |

## Experiment Tracking and Replayable Trace Model

Traditional experiment trackers log training loss, hyperparameter settings, and validation performance. In high-dimensional AI architectures, these metrics are blind to execution-time variables. A comprehensive experiment record must capture the full cognitive state of the system during execution, storing it as a **Replayable Trace**.
When a production regression occurs, teams pull the replayable trace to reconstruct the exact execution state, feeding the raw user input and context metadata through the candidate system to compare outcomes under identical conditions.

```
+------------------------------------------------------------------------------------------------+
|                         EXPERIMENT TRACKING AND REPLAYABLE TRACE MODEL                         |
+------------------------------------------------------------------------------------------------+
|
|  Goal: preserve enough runtime evidence to replay a production behavior under the original
|  manifest and compare it against a candidate manifest.
|
|  [ Live Production Execution ]
|              |
|              v
|  +------------------------------------------------------------------------------------------+
|  |  1. Trace Capture                                                                        |
|  |                                                                                          |
|  |  Capture: execution_id, session_id, timestamp, raw user input, tenant/user context,      |
|  |  release_manifest_id, decoding parameters, compiled prompt, and active routing decision. |
|  +---------------------------------------------+--------------------------------------------+
|                                                |
|                                                v
|  +------------------------------------------------------------------------------------------+
|  |  2. Retrieval and Tool State Snapshot                                                    |
|  |                                                                                          |
|  |  Store retrieved chunks, reranker scores, corpus snapshot ID, citation coordinates,      |
|  |  tool calls, tool arguments, tool responses, validator results, and mock payloads.       |
|  +---------------------------------------------+--------------------------------------------+
|                                                |
|                                                v
|  +------------------------------------------------------------------------------------------+
|  |  3. Baseline Output and Evaluation Record                                                |
|  |                                                                                          |
|  |  Store raw output, parsed output, token counts, latency, cost, judge scores, grounding   |
|  |  score, refusal label, user feedback, and operator override state.                       |
|  +---------------------------------------------+--------------------------------------------+
|                                                |
|                                                v
|                              [ Replay Request Triggered ]
|                                                |
|                                                v
|  +------------------------------------------------------------------------------------------+
|  |  4. Deterministic Replay Harness                                                         |
|  |                                                                                          |
|  |  Reconstruct original runtime conditions without hitting live external systems.          |
|  |                                                                                          |
|  |  Use stored prompt, retrieved evidence, mock tool payloads, seed, decoding params,       |
|  |  release manifest, memory state, and policy versions.                                    |
|  +---------------------------------------------+--------------------------------------------+
|                                                |
|                         +----------------------+----------------------+
|                         |                                             |
|                         v                                             v
|  +-----------------------------------------+       +----------------------------------------+
|  | Replay Baseline Manifest                |       | Replay Candidate Manifest              |
|  |                                         |       |                                        |
|  | Confirms trace reproducibility and      |       | Tests proposed model, prompt, routing, |
|  | establishes comparison anchor.          |       | retrieval, schema, or policy update.   |
|  +--------------------+--------------------+       +-------------------+--------------------+
|                       |                                            |
|                       +--------------------+-----------------------+
|                                            |
|                                            v
|  +------------------------------------------------------------------------------------------+
|  |  5. Comparative Audits                                                                   |
|  |                                                                                          |
|  |  semantic equivalence | grounding audit | citation check | tool-call diff | schema diff  |
|  |  refusal diff | cost and latency diff | token budget diff | safety and policy audit      |
|  +---------------------------------------------+--------------------------------------------+
|                                                |
|                                                v
|  +------------------------------------------------------------------------------------------+
|  |  6. Release Decision                                                                     |
|  |                                                                                          |
|  |  classify outcome as stable, expected update, truth rot, negative flip, or critical      |
|  |  regression. Route result to CI gate, canary controller, rollback system, or baseline    |
|  |  refresh workflow.                                                                       |
|  +------------------------------------------------------------------------------------------+
|
+------------------------------------------------------------------------------------------------+
| Doctrine: without replayable traces, teams are guessing. With replayable traces, behavioral    |
| regressions become reproducible engineering artifacts.                                         |
+------------------------------------------------------------------------------------------------+
```

To enable this verification pipeline, the platform logs and tracks these critical parameters:

| Trace Parameter | Storage Field & Data Type | Database Storage Strategy | Operational Replay Purpose |
| :---- | :---- | :---- | :---- |
| **Trace Core** | execution_id (VARCHAR(64)) | Primary key; stored in transactional trace tables. | Core identifier used to lookup and isolate individual execution paths. |
| **Trace Core** | session_id (VARCHAR(64)) | Indexed key; groups conversational turns over time. | Reconstructs multi-turn conversational state to evaluate mid-session updates. |
| **Trace Core** | timestamp (TIMESTAMP_WITH_TZ) | Partition key; index optimized for chronological search. | Pinpoints operational windows to isolate upstream provider update events. |
| **Trace Core** | raw_user_input (TEXT) | Stored in compressed document storage blocks. | Served as the primary input for candidate model replay simulations. |
| **Trace Core** | session_context_vars (JSONB) | Key-value mapping of user, tenant, and location metadata. | Reconstructs dynamic system conditions (e.g., regional tax tables) during replay. |
| **Cognitive Config** | release_manifest_id (VARCHAR(32)) | Foreign key linking back to the system's Release Manifest. | Resolves the exact system configuration active during the transaction. |
| **Cognitive Config** | decoding_parameters (JSONB) | Compact JSON block containing temperature, top_p, and seed. | Eliminates execution divergence by replicating sampling parameters. |
| **Steering State** | compiled_prompt (TEXT) | Logged post-compilation in compressed database blocks. | Reconstructs the exact prompt context fed to the model. |
| **Retrieval State** | retrieved_chunks (JSONB) | Array of dictionaries containing chunk_id, text, and similarity_score. | Re-injects the exact historical context into prompt replays. |
| **Retrieval State** | reranker_score_delta (JSONB) | Array logging pre- and post-rerank relevance scores. | Pinpoints reranker accuracy failures in isolation from model output issues. |
| **Tool Execution** | tool_calls (JSONB) | Array of objects tracking tool_name, arguments, and http_status. | Reconstructs the model's tool calls and parameter choices. |
| **Tool Execution** | tool_mock_payload (JSONB) | Map of tool responses simulated during test replays. | Simulates tool responses without invoking real external systems. |
| **System Output** | raw_output_text (TEXT) | Stored in compressed transactional storage layers. | Serves as the baseline output for semantic comparison checks. |
| **Operational Specs** | tokens_consumed (INTEGER) | Counter tracking input, context, and output tokens. | Identifies loop failures and monitors operational spend limits. |
| **Operational Specs** | time_to_first_token_ms (INTEGER) | Performance metric logged via tracing middleware. | Evaluates server latency distributions and locates model bottlenecks. |
| **Evaluation Metrics** | judge_eval_scores (JSONB) | Map of evaluation metrics (grounding, coherence, correctness). | Tracks output quality trends across systems. |
| **Feedback Metrics** | user_signal (VARCHAR(32)) | String tracking user signals (e.g., thumbs_up, regenerate, copy). | Evaluates output effectiveness under live production conditions. |

## Progressive Delivery and Rollout Strategy

Because high-dimensional AI behaviors are highly context-dependent, offline validations alone cannot guarantee production stability. Therefore, platform architectures must implement **progressive delivery**—staged exposure strategies that use automated behavioral gates to minimize the blast radius of regressions.

```
+------------------------------------------------------------------------------------------------+
|                              PROGRESSIVE DELIVERY AND ROLLOUT FLOW                             |
+------------------------------------------------------------------------------------------------+
|
|  Goal: expose candidate AI behavior gradually, using increasingly realistic evidence while
|  limiting the blast radius of regressions.
|
|  [ Candidate Release Manifest ]
|                  |
|                  v
|  +------------------------------------------------------------------------------------------+
|  |  1. Offline Evaluations                                                                  |
|  |                                                                                          |
|  |  Golden sets, schema checks, refusal tests, retrieval evals, tool simulations, and       |
|  |  safety checks run inside CI/CD.                                                         |
|  +---------------------------------------------+--------------------------------------------+
|                                                |
|                                      [ Pass Offline Gates? ]
|                                      /             \
|                               Yes   /               \   No
|                                    v                 v
|  +-----------------------------------------+   [ Block Release / Repair Candidate ]
|  |  2. Replay Tests                        |
|  |                                         |
|  |  Re-run stored production traces using  |
|  |  mock tools and fixed retrieval state.  |
|  +--------------------+--------------------+
|                       |
|              [ Pass Replay Assertions? ]
|                       /        \
|                Yes   /          \   No
|                     v            v
|  +-----------------------------------------+   [ Block Release / Investigate Trace Diff ]
|  |  3. Shadow Testing / Dark Launch        |
|  |                                         |
|  |  Mirror live traffic to candidate.      |
|  |  Serve users baseline output only.      |
|  |  Measure latency, cost, schema, safety, |
|  |  grounding, and output divergence.      |
|  +--------------------+--------------------+
|                       |
|              [ Pass Shadow Metrics? ]
|                       /        \
|                Yes   /          \   No
|                     v            v
|  +-----------------------------------------+   [ Hold Release / Roll Back Candidate Route ]
|  |  4. Canary Rollout                      |
|  |                                         |
|  |  Serve candidate to small live cohort:  |
|  |  1% -> 5% -> 10% as gates pass.         |
|  +--------------------+--------------------+
|                       |
|              [ Canary Healthy? ]
|                       /        \
|                Yes   /          \   No
|                     v            v
|  +-----------------------------------------+   [ Automatic Rollback to Stable Manifest ]
|  |  5. A/B Test or Progressive Promotion   |
|  |                                         |
|  |  Compare business metrics, user signals,|
|  |  quality scores, and behavioral traces. |
|  +--------------------+--------------------+
|                       |
|              [ Promotion Approved? ]
|                       /        \
|                Yes   /          \   No
|                     v            v
|  +-----------------------------------------+   [ Keep Baseline / Iterate Candidate ]
|  |  6. Production Promotion                |
|  |                                         |
|  |  Promote manifest, pin artifact bundle, |
|  |  publish release record, arm rollback,  |
|  |  and monitor drift continuously.        |
|  +-----------------------------------------+
|
+------------------------------------------------------------------------------------------------+
| Rule: every rollout stage must have an explicit promotion gate and an explicit rollback path.  |
+------------------------------------------------------------------------------------------------+
```

### Progressive Delivery Implementation Flow

1. **Offline Evals**: Pre-deployment quality gates executed within the CI/CD pipeline. The candidate manifest is tested against frozen scenarios, ensuring zero-shot capabilities, formatting structures, and tool executions do not regress before deployment.
2. **Replay Tests**: Production trace simulations executed in staging. The pipeline replays representative production trace inputs through the candidate system, comparing outputs against baseline responses to identify semantic changes without user exposure.
3. **Shadow Testing (Dark Launching)**: Parallel execution under production load. The production router duplicates a percentage (e.g., 10%) of live queries to the candidate system. The user is served only the baseline system's output, while the candidate’s responses are analyzed to verify latency, token costs, and formatting accuracy.
4. **Canary Deployments**: Gradual traffic routing to live users. The gateway routes a small percentage of production queries (e.g., 1% to 5%) to the candidate system, gating further traffic increases on performance metrics and user feedback.
5. **A/B Testing**: Random partitioning to evaluate business impact. Users are divided into persistent cohorts (e.g., 50/50 splits) to evaluate the candidate model against the baseline, linking system changes to business KPIs (conversion rates, task completions).

| Progressive Rollout Stage | Blast Radius Risk | Operational Cost | Evaluation Evidence Quality | User Exposure Level | Ideal AI System Use Case |
| :---- | :---- | :---- | :---- | :---- | :---- |
| **Offline Evals** | **Zero** Completely isolated from production traffic. | **Low** Requires standard compute to execute evaluations on frozen test sets. | **Moderate** Evaluations are bound by the scope of fixed golden sets. | **0%** Isolated within test runners. | Basic syntax checks, JSON schema validation, and security compliance. |
| **Replay Tests** | **Zero** Simulation using stored production traces. | **Moderate** Requires processing overhead to replay historical traces. | **High** Evaluates performance using authentic production queries. | **0%** No live user exposure. | Model updates, prompt optimizations, and RAG retrieval changes. |
| **Shadow Testing** | **Zero** Outputs are logged but never served to the client. | **High** Doubles API token costs and system load. | **Excellent** Provides parallel evaluation under real production load. | **0%** No live user exposure. | Safety-critical applications, large language migrations, and major tool updates. |
| **Canary Rollout** | **Low** Exposure is restricted to a small user segment (e.g., 1%). | **Moderate** Requires dynamic traffic-splitting capabilities. | **Excellent** Captures authentic user interactions, latency distributions, and cost patterns. | **Low** Exposes 1% to 5% of traffic. | Multi-turn agents, transaction processing engines, and conversational tools. |
| **A/B Testing** | **Moderate** Exposes a large cohort of users to potential failures. | **Moderate** Requires session-state tracking and user partitioning. | **Excellent** Directly measures changes in user behavior and business KPIs. | **High** Typically splits traffic 50/50 across versions. | Style optimizations, tone adjustments, and conversational layout changes. |

## Rollback Procedures and Recovery Design

In a complex AI system, simply rolling back model weights is rarely sufficient to restore performance. Because behavioral regressions can be triggered by any component across the stack, rollback procedures must target the specific root cause or recover the entire verified release manifest.

### Recovery Architecture: Fail-Open vs. Fail-Closed Topologies

When a regression gate or live observability monitor triggers a rollback alarm, the system's response is governed by its failure tolerance profile:

1. **Fail-Open (Graceful Degradation)**: Used in customer-facing conversational or creative systems with high failure tolerance. The platform automatically routes traffic to a cheaper, highly stable model or disables secondary tools, preserving availability at the cost of lower intelligence.
2. **Fail-Closed (Immediate Containment)**: Required in security, financial extraction, or clinical workflows. The system halts execution, returns structured errors, and flags cases for immediate human review.

The following playbook maps specific production failure modes to target artifacts, operational metrics, and automated recovery actions:

| Production Regression Symptom | Root Cause Artifacts | Diagnostic Metric | Immediate Recovery Action | Post-Rollback Validation |
| :---- | :---- | :---- | :---- | :---- |
| **Severe Refusal Spike** Agent refuses to process valid inputs, citing safety boundaries. | Safety Policies, System Instructions. | Live refusal rate exceeds baseline threshold by +15%. | Revert safety policy configuration to baseline hash; restore prior system prompt. | Run 50 baseline adversarial prompts; confirm refusal rate drops to target range. |
| **Tool-Call Failure** Model produces invalid arguments or fails JSON schema parser. | Tool Schemas, Base Model. | Parser error rate exceeds error budget (>1.5%). | Roll back tool schema to baseline; trigger LoRA adapter fallback or base model pin. | Execute agent mock simulation; confirm 100% schema compliance over 200 trials. |
| **Grounding & Relevance Drop** Outputs contain ungrounded claims or hallucinated references. | Retrieval Index, Rerankers. | LLM-as-judge citation grounding score drops below 0.85. | Roll back index pointer to previous nightly snapshot; restore reranker model version. | Re-run 100 golden queries; confirm average grounding score returns to >0.95. |
| **Runaway Agent Cost** Token usage and API billing spike exponentially. | Memory Policies, System Router. | Cost-per-task exceeds threshold by +50%. | Activate fallback model router config; apply hard session token limits. | Verify agent state machine terminates within a max of 5 execution loops. |
| **Latency Distribution Degradation** System response times spike, breaching SLAs. | Model Router, Embedding Engine. | P95 latency exceeds maximum threshold (>150ms). | Route tasks to a distilled model; disable high-overhead rerankers. | Confirm P95 latency returns to normal levels under synthetic peak load. |
| **Critical Formatting Failures** Downstream microservices crash due to parsing issues. | Prompt Templates, Validators. | Output validator failure rate exceeds 2%. | Revert prompt template to previous commit; enable automatic schema-retry loops. | Verify 100% parsing accuracy over the target golden dataset. |

## Behavioral Drift Taxonomy

AI applications degrade silently over time due to **behavioral drift**—a shift in system output behavior on *fixed* inputs, distinct from input data drift. To detect and mitigate these failures, teams must categorize drift across its structural and semantic domains.

| Drift Domain | Root Cause Trigger | Production Symptom | Primary Detection Metric | Mitigation Strategy |
| :---- | :---- | :---- | :---- | :---- |
| **Model Drift** | Unannounced API updates by upstream model providers. | Changes in response formatting, tone, reasoning, or refusal rates. | Statistical deviation on a fixed scenario suite (RCI < -1.96). | Model endpoint pinning; automated prompt repairs via PRISM. |
| **Prompt Drift** | Manual prompt edits that fix one edge case but break other stable behaviors. | Regression in instruction compliance or formatting accuracy on common queries. | Automated validation failures on golden test sets. | Version control via MLflow Prompt Registry; pull request approval gates. |
| **Adapter Drift** | Base model updates that make fine-tuned adapters incompatible. | Output degradation, garbage text generation, or execution crashes. | Out-of-distribution detector flags on output logits or embeddings. | Automated adapter evaluation gates; base-model rollback. |
| **Retrieval Drift** | Updates or index rebuilds applied to vector databases. | Shifts in context assembly, resulting in loss of relevant search results. | Precision@K and Mean Reciprocal Rank (MRR) metrics. | Pinned index configurations; automated search regression monitoring. |
| **Corpus Drift** | Rapid document additions, updates, or deletions within vector indices. | Model retrieves stale, conflicting, or inaccurate documents. | Document count drift; increase in out-of-context retrieval scores. | Data sync verification pipelines; strict citation grounding checks. |
| **Embedding Drift** | Updates or model drift in the upstream embedding generator. | Coordinate shifts in similarity space, causing search failures. | Wasserstein distance; autoencoder reconstruction error. | Pinned embedding model versions; automated index rebuilds. |
| **Reranker Drift** | Upstream reranking model updates that exclude highly relevant documents. | RAG context misses crucial facts; retrieval recall collapses. | Top-N context relevance evaluations; MRR metrics. | Reranker version-pinning; validation tests on search results. |
| **Context Drift** | Accumulation of long conversational histories, polluting model context. | Model loses task focus, repeats errors, or exceeds context limits. | Context window token usage; instruction compliance scores. | Memory summarization; context truncation; sliding window boundaries. |
| **Memory Drift** | Storage of outdated or conflicting user data in persistent databases. | Agent repeats historical user errors or uses stale context. | Validation checks detect conflicting values in state variables. | Memory verification filters; automated state cleaning routines. |
| **Tool Drift** | Updates to external API parameters or tool definitions. | Argument structure failures; unhandled JSON schema validation errors. | Tool validation failure rate; Pydantic parsing exceptions. | Automated contract tests; mock simulation gates in staging. |
| **Schema Drift** | Format, constraint, or type changes in upstream databases. | Structured outputs fail validation checks, breaking downstream services. | Pydantic / Zod parser validation failures. | Explicit schema contracts; automated retry/repair prompt loops. |
| **Routing Drift** | Changes in system routing logic or router classifier accuracy. | Task routing failures, causing cost spikes and latency degradation. | Task route distribution metrics; cost-per-task spikes. | Multi-model routing simulation tests; strict accuracy checks on routing models. |
| **Safety Drift** | Updates to guardrail filters or moderation thresholds. | Refusal rates spike on benign queries, degrading user utility. | Refusal classification rate; manual red-teaming checks. | Pinned moderation settings; regression testing on edge cases. |
| **Traffic Drift** | Shifts in downstream user demographics, languages, or query profiles. | System encounters queries outside its training or evaluation scope. | Population Stability Index (PSI) on input prompt embeddings (PSI > 0.25). | Autoencoder error alerts; automated additions to the test suite. |
| **Evaluation Drift** | Outdated benchmarks or golden sets that do not match production realities. | CI/CD metrics show stable performance while production errors rise. | Disparity between pipeline accuracy and live user feedback trends. | Golden set refresh schedules; automated ingestion of real error traces. |
| **Judge Drift** | Updates or version drift in the judge models used for evaluations. | Evaluation metrics shift silently, invalidating historical trend lines. | Spearman rank correlation of judge decisions against human baselines. | Version-pinned judge models; fixed evaluation rubric guidelines. |
| **Workflow Drift** | Updates to external orchestrators, altering interaction sequences. | Context breaks mid-conversation; tool parameters are dropped. | Session termination rates; trace verification check failures. | Automated end-to-end integration testing in staging. |

## Silent Regression Detection Framework

Because silent regressions do not trigger standard server errors or infrastructure crashes, platforms must monitor semantic, behavioral, and statistical process indicators to detect degraded performance under live production load.

```
+------------------------------------------------------------------------------------------------+
|                              SILENT REGRESSION DETECTION FRAMEWORK                             |
+------------------------------------------------------------------------------------------------+
|
|  Goal: detect semantic and behavioral degradation even when infrastructure metrics remain
|  healthy and outputs remain syntactically valid.
|
|  [ Live Production Stream ]
|             |
|             v
|  +------------------------------------------------------------------------------------------+
|  |  Signal Collection Layer                                                                 |
|  |                                                                                          |
|  |  Collect: prompts, outputs, embeddings, retrieved chunks, tool calls, validator failures,|
|  |  refusals, user corrections, latency, token cost, and release manifest IDs.              |
|  +----------------------+----------------------+----------------------+---------------------+
|                         |                      |                      |
|                         v                      v                      v
|  +----------------------------+   +---------------------------+   +-----------------------------+
|  | Embedding-Space Observers  |   | Statistical Process       |   | Scheduled Scenario Replays  |
|  |                            |   | Control Monitors          |   |                             |
|  | Wasserstein distance       |   | CUSUM on binary errors    |   | fixed scenario sets         |
|  | autoencoder recon. error   |   | Page-Hinkley on costs     |   | nightly/hourly eval runs    |
|  | domain classifier AUC      |   | refusal and schema rates  |   | static inputs, fixed checks |
|  +-------------+--------------+   +-------------+-------------+   +--------------+--------------+
|                |                                |                                |
|                +--------------------------------+--------------------------------+
|                                                 |
|                                                 v
|  +------------------------------------------------------------------------------------------+
|  |  Behavioral Drift Classifier                                                             |
|  |                                                                                          |
|  |  Classify signal as: semantic drift, prompt drift, retrieval drift, schema invalidation, |
|  |  anomalous refusal, grounding failure, context leak, routing drift, or traffic drift.    |
|  +---------------------------------------------+--------------------------------------------+
|                                                |
|                                      [ Threshold Breached? ]
|                                         /                 \
|                                  No    /                   \   Yes
|                                       v                     v
|  +-----------------------------------------+   +--------------------------------------------+
|  | Continue Monitoring                     |   | Verification and Triage                    |
|  |                                         |   |                                            |
|  | Update rolling baselines, preserve      |   | Pull replayable traces, identify active    |
|  | telemetry, and sample for future evals. |   | release manifest, run targeted evals.      |
|  +--------------------+--------------------+   +------------------+-------------------------+
|                       |                                           |
|                       |                                           v
|                       |                        +--------------------------------------------+
|                       |                        | Mitigation Path                            |
|                       |                        |                                            |
|                       |                        | rollback manifest | revert prompt          |
|                       |                        | rebuild index     | repair schema          |
|                       |                        | refresh corpus    | adjust router          |
|                       |                        | trigger PRISM loop| human incident review  |
|                       |                        +------------------+-------------------------+
|                       |                                           |
|                       +-------------------------------------------+
|                                                                   |
|                                                                   v
|  +------------------------------------------------------------------------------------------+
|  |  Feedback into Regression Control                                                        |
|  |                                                                                          |
|  |  Add failing traces to evaluation sets, update golden scenarios, refresh baselines when  |
|  |  truth rot is confirmed, and preserve incident evidence for audit and lifecycle control. |
|  +------------------------------------------------------------------------------------------+
|
+------------------------------------------------------------------------------------------------+
| Doctrine: silent regressions require behavioral monitors, not just infrastructure monitors.    |
+------------------------------------------------------------------------------------------------+
```

### 1. High-Dimensional Embedding Space Observers

To monitor the semantic meaning of unstructured text outputs without relying on exact-match checks, platforms project production outputs into vector spaces and evaluate distances against baseline datasets.

* **Wasserstein Distance (Earth Mover's Distance)**: For high-dimensional embeddings where standard Kolmogorov-Smirnov (KS) tests fail, platforms compute the Wasserstein distance between production embedding distributions `P` and baseline distributions `Q`:
  `W1(P, Q) = inf_gamma E_{(x,y)~gamma}[||x - y||]`
  A statistically significant increase in Wasserstein distance indicates a shift in semantic meaning, triggering an alert for manual investigation.
* **Autoencoder Reconstruction Error**: An autoencoder is trained to compress and reconstruct baseline embedding vectors. In production, new embeddings are passed through the autoencoder. If the reconstruction error (Mean Squared Error between input and output) exceeds 3 standard deviations from the baseline mean, it indicates that the model is producing outputs in an unrecognized semantic space:
  `MSE = (1/D) * sum((e_i - e_hat_i)^2 for i = 1..D) > mean_error + 3 * std_error`
* **Discriminative Domain Classification**: A simple binary classifier is trained to distinguish baseline embeddings from live production embeddings. If the classifier's Area Under the ROC Curve (AUC) rises above 0.75, it indicates a statistically reliable shift in output characteristics.

### 2. Statistical Process Control on Model Errors

When ground-truth labels or human-in-the-loop corrections are available, platforms model error distributions as binomial variables to detect behavioral shifts.

* **Cumulative Sum (CUSUM)**: The CUSUM algorithm computes cumulative deviations from a target baseline error rate, serving as a memoryless, highly sensitive detector of sudden or gradual drift:
  `g_0 = 0, g_t = max(0, g_{t-1} + epsilon_t - nu)`
  Where:
  * epsilon_t is the error status of execution t (0 for success, 1 for failure).
  * nu is a tunable parameter representing the acceptable baseline error rate.
  * When `g_t > h` (a defined alarm threshold), a behavioral drift alert is triggered, and `g_t` is reset to `0`.
* **Page-Hinkley (PH) Test**: The Page-Hinkley test detects changes in mean error values over continuous data streams. It computes the cumulative difference between observed errors and the running mean, triggering an alarm if the difference exceeds a defined threshold.

### 3. Programmatic Scheduled Simulations (Okareo Scenario Replays)

To catch regressions caused by model updates, system prompts, or library upgrades, platforms must execute scheduled simulations using frozen "Scenario Sets" (fixed inputs with pre-defined validation checks) on a daily or hourly cadence. Because these inputs are static, any drop in the pass-rate is a direct, unambiguous indicator of behavioral drift.

### 4. Continuous Closed-Loop Prompt Reliability (PRISM Framework)

For conversational agents, platforms run the PRISM framework. PRISM parses plain-language agent requirements, automatically generates diverse multi-turn test scripts, runs them in a mock simulator, grades the responses using an LLM-as-judge, and surgically modifies prompt instructions to repair detected failures. By running daily, PRISM detects and repairs regressions within a 24-hour window.

### Silent Regression Detection Matrix

The platform maps key metrics, data sources, and alerting thresholds to isolate silent degradations:

| Silent Regression Category | Primary Observability Signal | Ingested Data Source | Alerting / Verification Gate | Mitigation Action |
| :---- | :---- | :---- | :---- | :---- |
| **Semantic Drift** | Output embedding vector distribution shift. | Production output logs. | Wasserstein distance threshold breached (W1 > 0.15). | Trigger manual trace audits; run synthetic evaluations on the drifted topic. |
| **Anomalous Refusals** | Spike in refusal-associated bigrams (e.g., "I cannot fulfill..."). | Raw model response text logs. | Weekly refusal rate deviates by >3% from the baseline mean. | Revert prompt templates or adjust safety classification filters. |
| **Schema Invalidation** | Structure syntax validation check failures. | Parser error and retry logging streams. | Schema parsing failure rate exceeds the 0.5% error budget. | Roll back prompt template version; enable automatic self-healing loops. |
| **Context Leaking** | Sudden increase in input prompt token sizes. | Middleware transaction billing data. | Running average of prompt tokens increases by >20%. | Verify memory summarization rules; apply strict sliding context windows. |
| **Grounding Failure** | Low semantic overlap between output text and retrieved context. | Retrieval context and model output trace logs. | LLM-as-judge grounding score drops below the 0.85 safety limit. | Roll back the vector index; check database sync pipelines. |
| **Tool Execution Errors** | High frequency of fallback/error payloads returned by validators. | Output validator log parameters. | Tool execution failure rate exceeds the 1.5% limit. | Roll back tool schemas or run target agent simulations. |
| **Degraded Latency** | Increase in time-to-first-token latency values. | Server-side routing latency trackers. | P95 latency exceeds maximum threshold (>150ms). | Re-route simple queries to distilled models; disable reranker modules. |
| **User Escalations** | Spike in implicit customer dissatisfaction signals. | Client clickstreams; direct customer tickets. | Escalation or correction rates exceed baseline limits by >5%. | Roll back deployment to the previous stable release manifest. |

## Regression Gates and Release Criteria Model

To manage deployment risk, AI platforms must enforce automated regression gates within the CI/CD pipeline. These gates prevent underperforming candidate manifests from reaching production, scaling in severity based on the target workflow's risk classification.

| Workflow Risk Classification                                                                                       | Operational Definition & Safety Level                                                                                                               | Required Release Gates                                                                                                                                                                                   | Quantitative Pass Criteria                                                                                                                                                                                          | Post-Release Observability                                                                                                                                                        |
| :----------------------------------------------------------------------------------------------------------------- | :-------------------------------------------------------------------------------------------------------------------------------------------------- | :------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | :------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | :-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Class 1: Low-Risk**<br>Internal assistants, rough summaries, brainstorming aids                                  | High failure tolerance; errors are recoverable by the user and do not directly trigger customer, financial, legal, or safety consequences.          | JSON/schema sanity check; golden set validation; basic prompt-injection screen; latency and cost budget check.                                                                                           | JSON validation rate `>= 95%`; no critical parser failures; golden-set change remains stable with `RCI >= -1.96`; P95 latency remains within budget.                                                                | Basic token counting; uptime tracking; user correction sampling; periodic golden-set replay.                                                                                      |
| **Class 2: Moderate-Risk**<br>Customer-facing search, drafting, support workflows                                  | Moderate failure tolerance; semantic errors, refusals, or missing context can degrade user experience or create operational cost.                   | Declarative schema compliance; golden set evaluation; citation/grounding audit; refusal regression check; replay tests on production traces; tool-contract tests where applicable.                       | JSON validation rate `= 100%`; no reliable negative flips on priority scenarios; average grounding score `>= 0.90`; refusal rate within baseline band; P95 latency stable; tool-call accuracy `>= 0.98`.            | Wasserstein or embedding-distribution monitoring; implicit feedback tracking; refusal-rate monitoring; grounding-score sampling; trace replay for anomalous sessions.             |
| **Class 3: High-Risk**<br>Financial analysis, healthcare triage, legal or compliance assistance                    | Low failure tolerance; incorrect outputs can create financial, legal, compliance, medical, or safety exposure.                                      | 100% schema validation; target task success evaluation; sentence-level citation grounding; adversarial red-team sweep; privacy leakage audit; replay tests; shadow deployment; manual platform approval. | JSON validation rate `= 100%`; sentence-level grounding `= 100%` for asserted claims; zero safety violations; zero privacy leaks; no critical negative flips; tool-call accuracy `>= 0.99`; P95 latency within SLA. | High-frequency semantic drift monitoring; CUSUM or Page-Hinkley error tracking; shadow comparisons during sensitive updates; manual review sampling; automatic rollback triggers. |
| **Class 4: Critical / Fail-Closed**<br>Autonomous transactions, regulated decisions, security-sensitive operations | Near-zero failure tolerance; the system may trigger real-world action, deny access, move money, alter records, or affect safety-critical decisions. | All Class 3 gates; deterministic tool sandbox validation; authorization replay; full manifest rollback test; human approval board; fail-closed dry run; incident-response rehearsal.                     | Zero unauthorized actions; zero ungrounded decisive claims; zero unresolved schema/tool failures; zero critical negative flips; rollback manifest verified; all policy and access-control tests pass.               | Continuous trace capture; live anomaly detection; real-time escalation alerts; automatic fail-closed containment; mandatory post-release audit window.                            |


## Evaluation and Observability Guidance

To maintain high-dimensional system health, platform metrics must monitor both pre-deployment evaluations and live runtime telemetry. The following table defines the core metrics used to track and govern regression control:

| System Health Metric | Mathematical Formulation | Target Threshold | Telemetry Data Source | Operational Importance |
| :---- | :---- | :---- | :---- | :---- |
| **Item-Level Stable Accuracy** | `RCI = (p2 - p1) / sqrt((p1 * (1 - p1) / K) + (p2 * (1 - p2) / K))` | RCI >= -1.96 (Statistically confident stable performance). | Repeated testing outputs (K=10, T=0.7). | Identifies fine-grained, item-level regressions that are masked by global averages. |
|**Output Semantic Drift** |`W1(P, Q) = inf_gamma E_{(x,y) ~ gamma}[norm(x - y)]`, where `P` is the baseline output embedding distribution, `Q` is the live output embedding distribution, and `gamma` ranges over valid couplings between them. |`W1 <= configured drift threshold`, typically calibrated per task family and embedding model. | Production output embeddings compared against baseline scenario embeddings. | Detects semantic behavior shifts that do not appear as server errors, schema failures, or exact-match differences. |
| **Input Distribution Shift** | `PSI = sum((A_i - E_i) * ln(A_i / E_i))` | `PSI < 0.10` (Low input distribution shift). | Production queries vs. baseline evaluation queries. | Identifies when user queries deviate from tested evaluation scenarios. |
| **Grounding Alignment** | `G = Claims_Grounded / Claims_Total` | `G >= 0.95` (Near-zero tolerance for ungrounded claims in critical tasks). | RAG context passages vs. model response texts. | Detects hallucinations and verifies the accuracy of cited sources. |
| **Task Success Rate** | `T_success = N_Success / N_Total` | `T_success >= 0.98` (Strict target adherence). | Evaluator judgment scores. | Measures overall capability on defined domain tasks. |
| **Format Match Compliance** | `F_match = F_Valid / F_Total` | `F_match = 100%` (No tolerance for formatting errors). | Pydantic or Zod validation logs. | Prevents parsing failures that break downstream system microservices. |
| **Tool Calling Accuracy** | `A_tool = A_Correct / A_Total` | `A_tool >= 0.99` (Accurate tool calls). | Live tool execution trace logs. | Verifies the model invokes correct tools with valid schemas. |
| **System Refusal Rate** | `R_rate = R_Refusals / R_Total` | `R_rate <= 0.02` (Benign traffic baseline). | Binary refusal classifier scores. | Identifies over-refusal and safety-drift issues under live traffic. |
| **Operational Unit Cost** | `C_task = Tokens_Total * Price_Token` | `C_task <= Budget_Limit` (Prevents runaway looping). | API pricing data; server token counters. | Monitors execution spend to detect runaway reasoning loops. |
| **Response Latency** | `L_p95 (ms)` | `L_p95 <= 150ms` (SLA threshold limits). | Server transaction latency trackers. | Tracks system response delays and detects platform bottlenecks. |
| **Implicit Failure Rate** | `E_rate = Escalations / Sessions` | `E_rate <= 0.05` (Minimal escalation to human support). | Client telemetry; agent handoff logs. | Tracks indirect signals of user dissatisfaction and system errors. |

## Cross-Canon Handoff Map

The regression control pipeline integrates directly with upstream development stages and downstream runtime operations, establishing the lifecycle baseline for the entire AI Engineering Canon:

| Target Canon Report                       | Shared Artifacts & Policies                                                                                                     | Dynamic Handoff Protocol                                                                                                                          | Integrated Operational Purpose                                                                                                                   |
| :---------------------------------------- | :------------------------------------------------------------------------------------------------------------------------------ | :------------------------------------------------------------------------------------------------------------------------------------------------ | :----------------------------------------------------------------------------------------------------------------------------------------------- |
| **AI-ENG-J/K/L — Serving & Deployment**   | Release manifests; deployment topology; model router settings; latency and cost budgets; serving configuration pins.            | Validated manifests are registered into CI/CD and serving orchestration systems to trigger replay, shadow, canary, and production rollout stages. | Transitions behaviorally validated artifact bundles into runtime serving systems without separating model, prompt, retrieval, and tool versions. |
| **AI-ENG-M/N/O — Agent Stability**        | Tool schemas; mock tool payloads; system instructions; validator hashes; replayable traces; workflow state-machine assumptions. | Dependency graph traversal triggers agent simulations whenever tool schemas, prompt templates, validators, or orchestration policies change.      | Verifies the stability of multi-step agent interactions, tool invocation, state transitions, and recovery behavior.                              |
| **AI-ENG-S — Production Pathologies**     | Silent-regression signals; context-rot indicators; embedding outliers; loop failures; refusal spikes; grounding failures.       | Live anomalies are ingested from telemetry and mapped back to the active release manifest and dependency graph.                                   | Detects and diagnoses semantic, behavioral, and context-level failures under active production load.                                             |
| **AI-ENG-W — Fallbacks & Resilience**     | Fallback routing configs; emergency feature flags; budget controls; fail-open/fail-closed rules; rollback manifest IDs.         | Regression monitors and incident triggers shift traffic from degraded primary paths to verified fallback paths or human review.                   | Preserves availability or enforces containment when primary AI behavior degrades beyond tolerance.                                               |
| **AI-ENG-Z — Live System Telemetry**      | OpenTelemetry spans; manifest hashes; execution IDs; token counters; latency logs; cost metrics; drift-monitoring signals.      | Runtime systems expose trace IDs and manifest IDs so live behavior can be correlated with exact artifact bundles.                                 | Provides the observability layer needed to detect, localize, replay, and explain behavioral drift.                                               |
| **AI-ENG-AA — Evaluation Infrastructure** | Scenario sets; golden datasets; judge models; rubric versions; replay harnesses; adversarial suites.                            | Production traces and incident cases are promoted into evaluation suites, while evaluation failures gate future releases.                         | Orchestrates pre-deployment and post-deployment verification of system accuracy, robustness, and safety.                                         |
| **AI-ENG-AB — Auditability & Replay**     | Replayable traces; unified registries; release manifests; dependency graphs; evaluation signatures; approval records.           | Every production output is linked to the artifact bundle, trace state, retrieval context, and policy version that produced it.                    | Enables compliance review, incident reconstruction, forensic replay, and evidence-preserving audits.                                             |
| **AI-ENG-AC — Incident Response**         | Rollback playbooks; CUSUM alarms; anomaly detections; regression symptoms; blast-radius controls.                               | Live alerts route to on-call teams with manifest IDs, dependency impact paths, and recommended rollback targets.                                  | Turns regression detection into actionable operational response and restores stable system states.                                               |
| **AI-ENG-AD — System Governance**         | Release approvals; risk classifications; safety policies; contractual obligations; data-handling rules; exception records.      | Governance gates assert that every production manifest satisfies required evaluations, approvals, and compliance constraints before promotion.    | Enforces regulatory alignment, accountability, safety boundaries, and release authorization.                                                     |
| **AI-ENG-AK — AI Platform Mindset**       | Core doctrines; behavioral reliability principles; SRE error budgets; risk classifications; release engineering patterns.       | Regression control exports operating principles and reliability patterns back into platform-wide engineering practice.                            | Establishes behavioral reliability as a first-class platform discipline rather than a loose model-quality afterthought.                          |


## Durable Principles of Regression Control

To guide platform decisions and ensure system stability, organizations must adhere to these five durable principles of regression control:

### I. The Behavior is the Release

In high-dimensional AI systems, code commits are only a single variable. The operational behavior produced by the integrated runtime bundle (models, prompts, Skills, Augment runtime components and entry paths, retrieval indices, tool schemas) is the actual release artifact.

### II. Technical Availability is Insufficient

Perfect server uptime, low response latencies, and valid JSON structures can mask complete semantic and behavioral failure. Uptime is an infrastructure metric; quality is a behavioral metric. Platforms must actively monitor behavioral stability.

### III. Mitigate the Negative Flips

Global benchmark improvements frequently hide severe capability regressions on specific tasks. Systems must isolate and validate transitions using item-level statistical indices (RCI) over repeated trials, rather than relying on aggregate averages.

### IV. Rollbacks Must Be Atomic and Artifact-Complete

Rolling back a model weight in isolation while leaving system prompts, Skill or Augment distributions, host adapters, vector indices, or tool schemas unchanged creates mismatched configuration states, exacerbating outages. Rollback operations must recover the entire verified release manifest.

### V. Contract Testing is Mandatory for Probabilistic Dependencies

When relying on upstream provider endpoints, model behavior will change without warning. AI systems must treat these APIs as unstable third-party dependencies, enforcing strict contract testing, prompt optimization loops, and multi-provider fallback paths.

## Primary Anchor Bibliography

- Amazon Web Services. (2026). *Detecting Drift in Production Generative AI Applications*. AWS Prescriptive Guidance. https://docs.aws.amazon.com/prescriptive-guidance/latest/gen-ai-lifecycle-operational-excellence/prod-monitoring-drift.html
- Cacioli, J.-P. (2026). *Beyond the Mean: Within-Model Reliable Change Detection for LLM Evaluation*. arXiv:2604.27405. https://arxiv.org/abs/2604.27405
- Chaitanya, K., & Gundakaram, J. (2026). *PRISM: Prompt Reliability via Iterative Simulation and Monitoring for Enterprise Conversational AI*. arXiv:2605.15665. https://arxiv.org/abs/2605.15665
- Chen, L., Zaharia, M., & Zou, J. (2024). *How Is ChatGPT's Behavior Changing Over Time?* Harvard Data Science Review, 6(2), arXiv:2307.09009. https://arxiv.org/abs/2307.09009
- Chishti, M. S., Oyinloye, D. P., & Li, J. (2026). *Test Before You Deploy: Governing Updates in the LLM Supply Chain*. arXiv:2604.27789. https://arxiv.org/abs/2604.27789
- Databricks. (2026). *MLflow Prompt Registry Documentation*. https://docs.databricks.com/aws/en/mlflow3/genai/prompt-version-mgmt/prompt-registry/
- MLflow Project. (2026). *Prompt Registry & Structured Output Documentation*. https://mlflow.org/prompt-registry/
- Page, E. S. (1954). *Continuous Inspection Schemes (CUSUM)*. Biometrika, 41(1–2), 100–115.
- Qin, X., Luan, S., See, J., Boukhers, Z., Yang, C., & Li, Z. (2026). *Governed Capability Evolution: Lifecycle-Time Compatibility Checking and Rollback for AI-Component-Based Systems*. arXiv:2604.08059. https://arxiv.org/abs/2604.08059
- Weights & Biases. (2026). *Explore and Traverse an Artifact Lineage Graph*. W&B Documentation. https://docs.wandb.ai/models/artifacts/explore-and-traverse-an-artifact-graph
- Yan, S., Xiong, Y., Kundu, K., Yang, S., Deng, S., Wang, M., Xia, W., & Soatto, S. (2021). *Positive-Congruent Training: Towards Regression-Free Model Updates (Negative Flips)*. Proceedings of IEEE/CVF CVPR 2021, arXiv:2011.09161. https://arxiv.org/abs/2011.09161

---

## Attribution and License

This knowledge pack is part of **Stunspot’s Guide to AI Systems** — *The AI Engineering Systems Canon*.

Created by **Sam “stunspot” Walker** / **Collaborative Dynamics**.

Repository: https://github.com/Stunspot/stunspots-guide-to-ai-systems  
License: https://creativecommons.org/licenses/by/4.0/  
Current repository license text: https://github.com/Stunspot/stunspots-guide-to-ai-systems/blob/main/LICENSE.md  
Version notice: https://github.com/Stunspot/stunspots-guide-to-ai-systems/blob/main/NOTICE.md  
Stunspot: https://stunspot.com  
Collaborative Dynamics: https://www.collaborative-dynamics.com  
Discord: https://discord.gg/stunspot  
Support the work: https://www.patreon.com/StunspotPrompting  
Repository help: https://github.com/Stunspot/stunspots-guide-to-ai-systems/blob/main/SUPPORT.md

Licensed under **CC BY 4.0** unless otherwise stated.  
Commercial use, resale, paid redistribution, inclusion in commercial training products, and incorporation into paid knowledge-base products are permitted under CC BY 4.0 with appropriate attribution; no separate permission is required.

[← Knowledge Pack Guide](https://stunspot.github.io/stunspots-guide-to-ai-systems/knowledge-packs.html)
