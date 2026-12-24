---
type: Reference
title: "AI-ENG-H — Model Adaptation - Fine-Tuning, LoRA, Preference Tuning & Distillation"
description: "Covers supervised fine-tuning, LoRA/QLoRA, preference tuning, domain adaptation, synthetic data generation, dataset design, adapter management, and distillation."
tags:
  - ai-systems
  - ai-engineering
  - ai-eng-h
  - model
  - adaptation
  - fine-tuning
  - lora
status: stable
generated:
  by: "team:collaborative-dynamics"
  at: "2026-12-22T09:30:00Z"
verified:
  - by: "process:cd-canon-v1.1-reconciliation"
    at: "2026-12-22T09:30:00Z"
sources:
  - id: canon-ai-eng-aa
    resource: "/volume-09/ai-eng-aa-evals-architecture.md"
    title: "AI-ENG-AA — Evals Architecture: Ground Truth, Golden Sets & Regression Tests"
  - id: canon-ai-eng-ab
    resource: "/volume-09/ai-eng-ab-verification-artifacts.md"
    title: "AI-ENG-AB — Verification Artifacts - Auditability, Reproducibility & Evidence Trails"
  - id: canon-ai-eng-ad
    resource: "/volume-10/ai-eng-ad-governance-architecture.md"
    title: "AI-ENG-AD — Governance Architecture - Policy, Audit, Compliance & Accountability"
  - id: canon-ai-eng-c
    resource: "/volume-01/ai-eng-c-economic-physics-of-inference.md"
    title: "AI-ENG-C — The Economic Physics of Inference - Tradeoffs, Cost Attribution & System Margins"
  - id: canon-ai-eng-d
    resource: "/volume-02/ai-eng-d-corpus-engineering.md"
    title: "AI-ENG-D — Corpus Engineering - Data Provenance, Knowledge Hygiene & Source Authority"
  - id: canon-ai-eng-g
    resource: "/volume-03/ai-eng-g-model-selection.md"
    title: "AI-ENG-G — Model Selection - Capability Fit, Deployment Fit & Failure Tolerance"
  - id: canon-ai-eng-i
    resource: "/volume-03/ai-eng-i-regression-control.md"
    title: "AI-ENG-I — Regression Control - Model Registries, Rollouts & Behavioral Drift"
  - id: canon-ai-eng-j
    resource: "/volume-04/ai-eng-j-throughput-mechanics.md"
    title: "AI-ENG-J — Throughput Mechanics - Memory Pressure, KV Cache, and Hardware Realities"
  - id: ai-systems-canon
    resource: "https://github.com/Stunspot/stunspots-guide-to-ai-systems"
    title: "Stunspot's Guide to AI Systems (canonical repository)"
    author: "human:stunspot"
x-cd-canon: "Stunspot's Guide to AI Systems"
x-cd-canon-version: "1.2"
x-cd-report-code: "AI-ENG-H"
x-cd-volume: "Volume 3 — Model Lifecycle and Adaptation"
x-cd-part: "Part I — Foundations of AI Systems (Volumes 1–4)"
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
* **HBM Allocation Profile**: Pre-allocate dynamic LoRA buffers to `--max-lora-rank 16`.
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
