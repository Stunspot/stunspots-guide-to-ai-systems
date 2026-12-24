---
type: Reference
title: "AI-ENG-X — Human-System Interface: Trust Calibration, Provenance & Control"
description: "Covers uncertainty display, citation UX, explanation design, approval flows, edit capture, undo mechanisms, confidence signaling, human correction loops, and interfaces that prevent both overtrust and undertrust."
tags:
  - ai-systems
  - ai-engineering
  - ai-eng-x
  - human-system
  - interface
  - trust
  - calibration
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
  - id: canon-ai-eng-aa
    resource: "/volume-09/ai-eng-aa-evals-architecture.md"
    title: "AI-ENG-AA — Evals Architecture: Ground Truth, Golden Sets & Regression Tests"
  - id: canon-ai-eng-ab
    resource: "/volume-09/ai-eng-ab-verification-artifacts.md"
    title: "AI-ENG-AB — Verification Artifacts - Auditability, Reproducibility & Evidence Trails"
  - id: canon-ai-eng-ac
    resource: "/volume-10/ai-eng-ac-ai-operations.md"
    title: "AI-ENG-AC — AI Operations - Incident Response, Rollback & Runbook Design"
  - id: canon-ai-eng-aj
    resource: "/volume-12/ai-eng-aj-ai-system-design-patterns.md"
    title: "AI-ENG-AJ — AI System Design Patterns - Reference Architectures & Failure-Aware Blueprints"
  - id: canon-ai-eng-d
    resource: "/volume-02/ai-eng-d-corpus-engineering.md"
    title: "AI-ENG-D — Corpus Engineering - Data Provenance, Knowledge Hygiene & Source Authority"
  - id: canon-ai-eng-i
    resource: "/volume-03/ai-eng-i-regression-control.md"
    title: "AI-ENG-I — Regression Control - Model Registries, Rollouts & Behavioral Drift"
  - id: canon-ai-eng-n
    resource: "/volume-05/ai-eng-n-tool-contracts.md"
    title: "AI-ENG-N — Tool Contracts - Function Calling, Schemas, Validation & Idempotency"
  - id: ai-systems-canon
    resource: "https://github.com/Stunspot/stunspots-guide-to-ai-systems"
    title: "Stunspot's Guide to AI Systems (canonical repository)"
    author: "human:stunspot"
x-cd-canon: "Stunspot's Guide to AI Systems"
x-cd-canon-version: "1.2"
x-cd-report-code: "AI-ENG-X"
x-cd-volume: "Volume 8 — Resilience, Degraded Modes, and Human Trust"
x-cd-part: "Part III — Failure, Security, and Resilience (Volumes 7–8)"
---
# AI-ENG-X — Human-System Interface: Trust Calibration, Provenance & Control

## Doctrinal Foundations: Interface as Reliance Calibration Infrastructure

The structural integrity of a high-dimensional artificial intelligence system depends on a fundamental law of human-computer interaction: the human-system interface is not a decorative frame around model output, but rather operational control infrastructure designed to regulate user reliance. In legacy software engineering, user interfaces operate under deterministic assumptions where system outputs are strictly mapped to transactional backend states. Under this paradigm, the primary design objective is to eliminate user-perceived friction and maximize trust in the system's execution. In modern architectures driven by probabilistic large language models (LLMs), however, backend availability does not guarantee a successful, safe, or contextually coherent transaction. An artificial intelligence system can generate a linguistically fluent, highly prescriptive, and structurally valid output that contains catastrophic factual confabulations, unauthorized tool executions, or subtle policy violations. Consequently, interfaces designed strictly to maximize trust become amplification engines for automation bias, leading users to uncritically accept erroneous outputs, ignore missing evidence, or delegate irreversible actions without verification.  
To address this systemic vulnerability, high-dimensional architectures must implement a dedicated trust-calibration layer. Trust calibration is the systematic alignment of a user’s subjective trust and behavioral reliance with the actual, dynamic capabilities of the automated system. The central objective is neither the cultivation of uncritical acceptance nor the entrenchment of permanent skepticism; it is the establishment of calibrated reliance, wherein the user relies on the automation when it is competent and intervenes or overrides when it is not. Achieving this balance requires transforming the interface into a legible, real-time representation of system capabilities, limitations, uncertainty, and provenance.  
This report turn-by-turn maps the engineering patterns, mathematical models, and behavioral interventions required to construct a resilient, auditable, and safe trust-calibration interface. This report inherits and extends key doctrines from preceding volumes:

* **AI-ENG-A/B**: Harness and instruction-semantics doctrine for separating system behavior from user-facing explanation, alongside context-tenure and memory-state visibility.  
* **AI-ENG-D/E**: Source-authority and retrieval-grounding doctrines for citation interfaces and vector database verification.  
* **AI-ENG-I**: Regression and behavioral drift metrics for assessing trust and reliance stability over time.  
* **AI-ENG-N/O**: Tool contracts, action verification gates, and deterministic-wrapper mechanics to manage ungrounded actions.  
* **AI-ENG-P**: Multimodal evidence units—including page, crop, cell, chart mark, image region, frame, and timestamp coordinates—to support auditability.  
* **AI-ENG-Q/R**: Voice activity detection, real-time interruption, playhead alignment, and remote browser isolation boundaries.  
* **AI-ENG-S/T/U/V**: Production pathologies, boundary defense, pgvector Row-Level Security, prompt injection, and resource limits.  
* **AI-ENG-W**: Fallback chains, model routing, cached/partial answers, graceful errors, retry interfaces, continuity states, and escalation packaging.

### Conceptual Glossary

| Term | Technical Definition | Primary Operational Metric | Standard Production Target |
| :---- | :---- | :---- | :---- |
| **Trust Calibration** | The continuous process of aligning a user's subjective trust in an automated system with its actual, situation-specific capabilities and reliability. | Calibration Error Deviation (`E_Delta`) | <= 0.05 variance across task instances |
| **Overtrust** | A state of miscalibration where a user's trust exceeds the actual capabilities of the system, leading to uncritical acceptance of errors. | Error Commission Rate (`R_comm`) | 0.00% on high-risk task steps |
| **Undertrust** | A state of miscalibration where a user's trust is lower than the actual capabilities of the system, leading to underutilization and redundant manual labor. | Redundant Execution Ratio (`R_redund`) | < 5.0% of validated system recommendations |
| **Automation Bias** | The cognitive heuristic where users favor automated suggestions over non-automated information, overriding their own vigilance. | Bias Amplification Index (`I_bias`) | < 0.10 on incorrect system recommendations |
| **Uncertainty Display** | The interface representation of model, data, or environment-level limits, translated into visual, textual, or behavioral cues. | Visual Clarity Match Score (`S_clarity`) | >= 0.90 comprehension rating under stress |
| **Confidence Signal** | An evaluation metric representing the system's self-assessed probability of correctness, derived from historical performance data rather than raw logits. | Calibration Curve Score (`C_score`) | Expected Calibration Error (ECE) < 0.03 |
| **Citation UX** | The interactive interface mechanism that binds specific generated text claims directly to verified visual, spatial, or structural source coordinates. | Citation Click-Through Rate (`R_click`) | >= 15.0% of presented informational tasks |
| **Provenance** | The cryptographically verifiable, tamper-evident record documenting the origin, transformations, and chain of custody of a digital asset. | Manifest Hash Verification Success | 1.00 (Absolute signature and byte match) |
| **Explanation Design** | The visual and logical presentation of system reasoning, constraints, or alternatives designed to support user verification rather than post-hoc persuasion. | Verification Efficiency Index (`I_ver`) | > 25% decrease in task verification time |
| **Approval Flow** | An explicit, step-by-step gate that validates user authorization, metadata credentials, and transaction risk before executing tool actions. | Authorization Gating Accuracy | 1.00 (Zero un-gated mutation executions) |
| **Edit Capture** | The programmatic recording of precise user modifications, character diffs, and formatting overrides executed over generated drafts. | Edit Attribution Latency (`t_edit`) | < 50 ms from character input to trace save |
| **Undo** | The immediate local rollback of an interface state or uncommitted tool draft, returning the session to the prior clean state. | Local State Recovery Success | 100% recovery of session variables |
| **Rollback** | The programmatic reversal of a committed backend database state or file system mutation back to its preceding consistent state. | Database Transaction Rollback Rate | 1.00 (Zero orphaned or incomplete writes) |
| **Compensation** | A new business transaction that semantically reverses the effects of an irreversible, committed, or external third-party action. | Compensating Success Rate (`R_comp`) | 1.00 (Guaranteed eventual consistency) |
| **Correction Loop** | An interactive feedback pathway where user edits are parsed, categorized, and routed to update specific context, database, or model layers. | Target Layer Routing Precision | >= 98.0% correct system layer updates |
| **Provenance Theater** | The deceptive design practice of displaying static verification badges, icons, or text labels that are not backed by cryptographic checks. | Deceptive Trust Score (`S_dec`) | 0.00% presence in production environments |

## The Trust Calibration Model

The human decision to rely on, verify, edit, approve, undo, or escalate an AI system's output is governed by a dynamic cognitive process that unfolds across repeated interactions. Traditional interface designs treat trust as an additive metric, assuming that increasing user trust globally will improve human-AI collaboration. Human factors research proves that this assumption is fundamentally flawed: excessive trust leads to catastrophic errors of commission, while insufficient trust results in algorithm aversion, where users discard valuable automation to perform tasks manually at a significantly higher operational cost.  
To engineer a balanced interaction, the system must deploy a formal Trust Calibration Model. Trust is shaped by a multi-dimensional matrix of variables, including user characteristics (such as domain expertise and baseline propensity to trust), AI system attributes (such as accuracy, transparency, and consistency), and contextual constraints (such as task risk and time pressure). The correspondence between actual system capability and subjective user trust is measured across two distinct dimensions: resolution and specificity. Trust resolution is the precision with which a user's trust distinguishes between different levels of system capability. Trust specificity is the degree to which trust is associated with a particular functional component (functional specificity) or a specific situational context (temporal specificity).  
The relationship between user utility, system latency, and inference cost can be modeled as a Stackelberg game. Let `U_a` represent the user utility derived from model action `a`, `t_a` represent the latency delay associated with that action, and `c_a` represent the monetary cost of the inference execution to the provider. The user's action selection seeks to maximize their utility minus the latency penalty, moderated by a sensitivity parameter `beta`:

```text
max_{a in A} (U_a - beta * t_a)
```

In this game, the system provider acting as the leader optimizes its routing policies and interface disclosures to minimize operational service costs (`sum_i c_i`) while maintaining user retention. If the interface fails to communicate degradation, the user's utility collapses as they over-rely on a downgraded system. Calibrating trust requires the system to dynamically expose its capabilities and limitations, transferring the decision-making agency back to the user.  
The active trust calibration model operates continuously throughout the interaction lifecycle, updating the user's mental model with every transactional outcome.

| User Context & Traits | System Capability Status | Interface Cues & Signaling | Resulting Cognitive State | Behavioral Reliance |
| :---- | :---- | :---- | :---- | :---- |
| **High Expertise; Low Propensity** | System High (98% accuracy) | Renders green confidence badge; highlights exact page citations. | Warranted Trust | **Appropriate Reliance:** User delegates task; verifies citations on borderline cases. |
| **Low Expertise; High Propensity** | System Low (65% accuracy; degraded mode) | Exposes orange warning banner; sketchy outlines over ungrounded claims. | Calibrated Skepticism | **Appropriate Reliance:** User halts automated tool; reviews and edits draft manually. |
| **High Expertise; High Propensity** | System Low (50% accuracy; tool timeout) | Renders "Success" badge; hides tool exceptions behind polite prose. | Uncalibrated Overtrust | **Overreliance (Misuse):** User misses silent tool failure; commits transaction with wrong values. |
| **Low Expertise; Low Propensity** | System High (95% accuracy) | Default layout; hides confidence signals; no citations provided. | Uncalibrated Undertrust | **Underreliance (Disuse):** User rejects correct model advice; manually recreates draft code. |

```text
+-----------------------------------------------------------------------------------+
|                            TRUST CALIBRATION ENGINE                               |
+-----------------------------------------------------------------------------------+
|  [ User Context Input ]                                                           |
|       ├── Domain Expertise Level                                                  |
|       └── Propensity to Trust Technology (PTT)                                    |
|                                                                                   |
|  [ System Telemetry Input ]                                                       |
|       ├── Real-time Accuracy & Log-Likelihood Entropy                             |
|       ├── Model Version & Freshness Metrics                                       |
|       └── Tool & Retrieval Execution Verification Status                          |
|                                                                                   |
|  [ Calibration Layer ]                                                            |
|       ├── Exposes Uncertainty Ladder Thresholds                                   |
|       ├── Renders Spatially-Grounded Citations                                    |
|       └── Triggers Plan-Focused Cognitive Forcing Functions                       |
|                                                                                   |
|  [ Observed Behavioral Outcomes ]                                                 |
|       ├── Appropriate Reliance (Task Accepted / Corrected)                        |
|       ├── Overreliance (Uncritical Error Acceptance)                              |
|       └── Underreliance (Correct Advice Ignored / Discarded)                      |
+-----------------------------------------------------------------------------------+
```

To prevent overtrust, the interface must actively enforce structural constraints and cognitive friction. This is achieved by limiting the volume of unverified evidence displayed, raising explicit notifications when model outputs deviate from retrieved documents, inserting approval gates on actions with high financial or legal reversibility, and dynamically measuring source freshness. Conversely, preventing undertrust requires the interface to render transparent verification ledgers, provide direct, deep-linked access to original source files with highlighted segments, maintain user-facing corrections across sessions, and establish explicit audit trails that prove successful background tool executions. This bidirectional regulation transforms the interface from a passive display into an active trust calibration engine.

## The Uncertainty Display Ladder

A system that presents all outputs with uniform graphical polish and stylistic certainty creates a false sense of security, encouraging uncritical user acceptance. To prevent this, architectures must implement an Uncertainty Display Ladder. Uncertainty must be visualized and communicated precisely at the moment it affects user judgment, avoiding constant alarm noise that causes warning blindness and alert fatigue.  
The Uncertainty Display Ladder maps ten distinct classes of system uncertainty to specific, graded visual and behavioral thresholds inside the user interface, incorporating research findings that 58% of users show increased trust when uncertainty is clearly visualized.

| Ladder Level | Target Uncertainty Class | Interface Display Trigger | Core UI/UX Pattern | Expected User Action | Fallback & Fail-Closed Rules |
| :---- | :---- | :---- | :---- | :---- | :---- |
| **Level 1: No Display** | Deterministic Verification | Character exact matching; database transactional validation matches plan. | Sharp, solid borders; high-contrast saturated text layouts; standard interface controls. | Direct interaction; user executes follow-up steps without friction. | None; the system remains in the high-speed default execution state. |
| **Level 2: Subtle Cue** | Factual / Model-Weight Probability | Log-likelihood token entropy crosses lower threshold (`H(X) > 0.35`). | Light dotted gray underline; hover tooltip showing local confidence percentage. | Casual inspection; user hovers to view confidence before copying text. | If the user copies unverified text, append a warning label to the clipboard payload. |
| **Level 3: Inline Caveat** | Extraction / Retrieval Failure | Snappy patch-to-region propagated relevance score drops below baseline; OCR confidence < 0.85. | Dull, muted color tones; sketchy, hand-drawn vector borders over ungrounded blocks. | Active verification; user clicks inline citation badge to view source document layout. | Switch context to a basic text preview and disable advanced rich text formatting. |
| **Level 4: Approval Gate** | Action / Tool-State Uncertainty | Model attempts to execute non-idempotent tool over ambiguous parameters. | Orange border highlights; modal window displaying complete parameter diffs and costs. | Explicit confirmation; user must slide or click a dual-control confirmation gate. | Halt execution; save populated arguments to the session state; flag for manual review. |
| **Level 5: Fail-Closed** | Security / Permission / Quota Breach | Robust z-score hubness check flags indexing poison; tenant ID mismatch. | Full-screen red error overlay; unclickable, locked controls; explicit failure disclosure. | Complete cessation; user escalates to platform administrator. | Revoke all temporary session credentials, flush local caches, and close WebSocket threads. |

```text
[Level 5: Fail-Closed]    ─── (Uncertainty > Threshold)      ───> System Blocks Action & Logs Trace
         ▲
[Level 4: Approval Gate]  ─── (Uncertainty + Action Risk)    ───> Multi-Factor Gesture Gate
         ▲
[Level 3: Inline Caveat]  ─── (Extraction / Retrieval Fail)  ───> Sketchy Outlines & Dull Tones
         ▲
[Level 2: Subtle Cue]     ─── (Probabilistic Logits Entropy) ───> Dotted Underlines & Tooltips
         ▲
[Level 1: No Display]     ─── (Deterministic Verification)   ───> Sharp Borders & Standard Saturation
```

Implementing this ladder requires the interface controller to dynamically intercept the model's generation stream, evaluating the metadata context before tokens are rendered on the viewport. For example, when processing a complex document containing low-contrast text scans (extraction uncertainty), the layout parser raises an `ocr_low_confidence` event, which automatically demotes the rendering engine from Level 1 to Level 3, turning the text container’s styling to a muted gray and overlaying a sketchy outline to communicate the underlying structural fragility. If the model then attempts to send an email based on this unverified extraction (action-state uncertainty), the system triggers a Level 4 gate, freezing the execution thread until the user completes a slide-to-confirm gesture.

## The Confidence Signaling Model

A key failure mode in human-AI collaboration is the over-precision of confidence scores, where displaying raw percentages (such as "92% confident") creates a false sense of objective certainty. In high-dimensional architectures, confidence is not a single, unified variable; a system may be highly confident in its linguistic generation while possessing zero grounding in retrieved documents or tool outputs. Furthermore, raw probabilistic scores are often uncalibrated, representing model self-assurance rather than historical accuracy.  
To build a reliable signaling architecture, developers must isolate and display different confidence dimensions independently, pairing each signal with actionable, decision-centric guidance.

```text
+----------------------------------------------------------------------------------------+
|                                CONFIDENCE SIGNAL MATRIX                                |
+----------------------------------------------------------------------------------------+
|  [ Linguistic Correctness ] ───> Log-Likelihood Logits Entropy                         |
|  [ Source Support ]         ───> NLI Entailment Classifier Score                       |
|  [ Extraction Quality ]     ───> Page Coordinate Character Error Rate (CER)            |
|  [ Tool Execution ]         ───> Schema Structure & Return Code Match                  |
|  [ Model Routing ]          ───> Capability-to-Task Matrix Match                       |
+----------------------------------------------------------------------------------------+
```

To eliminate the cognitive load of raw percentages, these multidimensional confidence metrics are mapped to qualitative, action-oriented categories integrated directly within the user workflow.

| Confidence Dimension | Underlying Metric Source | Target Thresholds | Optimal UI Presentation | Action-Guidance Labeling | Cognitive Bias Risk |
| :---- | :---- | :---- | :---- | :---- | :---- |
| **Answer Correctness** | Model-weight log-probability of generated text tokens. | High: >= 0.95 Medium: 0.70 - 0.94 Low: < 0.70. | Muted gray text for low; standard black for high. Hedges "likely" or "probably". | "Verify sources before applying" or "Safe to proceed with edits". | **Automation Bias:** Highly fluent text overrides low correctness signals. |
| **Source Support** | Natural Language Inference (NLI) entailment score of claim against chunk. | High: >= 0.92 Medium: 0.75 - 0.91 Low: < 0.75. | Collapsible green (high) or yellow (medium) citation badges inline. | "Claim directly supported" or "Partial support; check context". | **Citation Theater:** Mere presence of citation badge implies support. |
| **Extraction Quality** | Character-level OCR confidence; layout parsing node consistency. | High: >= 0.98 Medium: 0.85 - 0.97 Low: < 0.85. | Rendered image bounding box colored green, orange, or red. | "High quality scan" or "Poor resolution; characters may drift". | **Over-Precision Bias:** User trusts extracted numbers blindly due to grid display. |
| **Tool Execution** | API response code matches; JSON-schema validator matches plan. | Success: 1.00 Pending: 0.50 Failed: 0.00. | Live step checkbox timeline; rotating progress circle. | "Transaction settled" or "API timeout; checking ledger". | **Complacency Bias:** User assumes backend writes succeeded when API times out. |
| **Model Routing** | Router cost-to-capability distance score; window headroom. | Optimal: >= 0.90 Fallback: < 0.90. | "Efficient Mode" banner vs "Deliberative Mode" badge. | "Running in efficient mode; complex citations disabled". | **Algorithm Aversion:** User rejects fallback model due to subtle phrasing shifts. |

This granular mapping prevents the thundering herd of raw numbers from overwhelming the operator while ensuring that critical, dimension-specific failures (such as a high-correctness answer built on zero source support) are made immediately legible.

## The Citation UX Framework

Retrieval-Augmented Generation (RAG) reduces model-level hallucinations by anchoring generations in external knowledge bases. However, presenting citations merely as static, decorative footnotes is a failure of interface design; doing so hides critical details, encourages citation theater, and prevents rapid human auditing. To serve as effective reliance-calibration controls, citations must function as interactive visual bindings that connect generated text claims directly to verified visual, spatial, or structural source coordinates inside the reference documents.  
During document ingestion, the system must maintain an unbroken coordinate chain from the original raw file coordinates to the serialized markdown chunks and generated tokens. Spatially-grounded region retrieval propagates late-interaction patch similarity scores (`S_MaxSim`) directly to OCR-extracted bounding boxes (`B`) using Intersection-over-Union (IoU) spatial weighting:

```text
score_region(B) = sum_{j in P} IoU(P_j, B) * score_patch(j)
```

This formulation enables the interface to pinpoint the exact visual coordinates of supporting evidence. Research evaluating source presentation formats shows that high-visibility interfaces, such as *aligned sidebars* and *on-demand hover cards*, generate significantly more user interaction and support better verification than collapsible lists or simple footers.

```text
+-------------------------------------------------------------------------------------------------+
|                                   ALIGNED SIDEBAR CITATION UX                                   |  
+-------------------------------------------------------------------------------------------------+  
|  [ Generated Claim text block ]                                                                 |  
|  "Operating margins for the Industrial   [Cite 1] ───>                                          |  
|   Machinery segment rose to 14.2% in Q2."               ├── Document: Q2_2026_Report.pdf        |  
|                                                         ├── Grounding Match: 98% (Entailed)     |  
|                                                         └── Visual Crop Preview:                |  
|                                                             +──────────────────────────────+    |  
|                                                             | Table 4: Financial Segments   |   |  
|                                                             | Machinery: | [14.2%] |  (Box) |   |  
|                                                             +──────────────────────────────+    |  
+-------------------------------------------------------------------------------------------------+
```

Implementing this aligned, split-screen interaction requires defining specific UI control behaviors across different evidence modalities.

| Evidence Modality | Target Coordinates Standard | Primary UI Presentation | Hover & Focus Interactions | Action Controls & Verification | Fallback & Degraded Patterns |
| :---- | :---- | :---- | :---- | :---- | :---- |
| **Structured PDF Text** | Page number + Normalized Bounding Box: `[x1, y1, x2, y2]`. | Inline green bracketed citation badge; split-screen PDF preview panel. | Highlights the matching sentence on the rendered document page image. | "Open Source Document" button; "Flag Citation Mismatch" link. | Converts coordinates to standard text snippets if the visual PDF panel fails to render. |
| **Tabular Data Grid** | Parent Table ID + Target Cell Row/Col index + Box. | Highlighted orange grid mark; side-by-side reconstruction of the table cells. | Highlights the row and column headers on hover to preserve cell context. | "Export Table to CSV" button; "View Original Image Source" control. | Falls back to displaying raw markdown table strings with warning banner. |
| **Visual Chart / Plot** | Plot Image Region + Axis Scale mappings + Series label. | Linearized data table; visual axis bounding outline on original plot image. | Tooltip displaying pixel-to-value calculated coordinate variables. | "Recompute Axis Calculation" button; "Audit DePlot Translation". | Displays a list of verified data points with scale warning disclaimer. |
| **Image Region Crop** | Page Region normalized bounding coordinates. | Framed image crop box embedded inside the chat bubble text flow. | Scales the bounding box region by 10% on hover to reveal surrounding context. | "Upscale Bounding Box Resolution" link; "Run Direct OCR scan". | Hides visual crop entirely; presents extracted textual caption only. |
| **Temporal Video Frame** | Timestamp range: `[t_start, t_end]` + Target frame index. | Interactive keyframe filmstrip card showing chronological segment transitions. | Hovering over card scrubs video playback head to starting timestamp. | "Play Video Segment" button; "View Segment Subtitle Transcript". | Displays static, diverse global keyframes (Beginning-Middle-End) with timestamp list. |

Furthermore, the interface must deploy specific UX patterns to handle anomalous or degraded retrieval states without generating hallucinations or silent failures.

* **Conflicting Sources**: When retrieved chunks present contradictory facts (e.g., Document A states "12% margin" while Document B states "14%"), the interface must render a split-screen comparative card with a yellow conflict indicator, forcing the user to manually select which document's authority governs the active transaction.  
* **Stale Sources**: If retrieved chunks exceed their configured time-to-live thresholds, the citation badge must be styled with a gray clock icon and a freshness label showing the last-modified date, prompting the user to click a "Re-fetch Live Data" action button before proceeding.  
* **Partial Retrieval**: If a multi-page continuation table is cut off by the retrieval pipeline, the interface must flag the boundary with a dotted baseline indicator and present a "Retrieve Surrounding Context" control to expand the document bounding box dynamically by 10%.  
* **Inaccessible/Missing Sources**: If a document is deleted from S3 but remains in the vector index cache, the system must render a grayed-out citation placeholder with a "Source Inaccessible" caveat, blocking downstream tool actions that rely on the file’s verified presence.  
* **Degraded-Mode Citations**: Under active model downgrades or API throttling, the system falls back to displaying simple document file names and plain-text paragraph snippets, disabling expensive real-time visual coordinate rendering to conserve network bandwidth.

## The Provenance Display Model

Provenance establishes the chain of custody of digital assets, tracking where content came from, what tools transformed it, and what modifications were applied. Displaying provenance requires strict adherence to the Coalition for Content Provenance and Authenticity (C2PA) and Adobe Content Authenticity Initiative (CAI) specifications. The primary goal of a provenance display is to expose cryptographic evidence without suggesting absolute truth; a valid signature proves the manifest's integrity and its association with a verified legal identity, not the objective truth of its content.  
A C2PA Manifest consists of three required components:

1. **Assertions**: Individual statements of fact, such as the creation tool, author identity, and editing actions.  
2. **Claim**: A serialized block containing CBOR-encoded hashes of all assertions and a hard binding hash of the asset's binary content.  
3. **Claim Signature**: A `COSE_Sign1` digital signature over the claim using an X.509 certificate issued by a trusted Certification Authority on the C2PA Trust List.

```text
+-----------------------------------------------------------------------------+
|                            C2PA MANIFEST STRUCTURE                          |
+-----------------------------------------------------------------------------+
|  [ Assertions ]                                                             |
|       ├── c2pa.actions.v2 : {"action": "c2pa.created"}                      |
|       ├── c2pa.ingredient.v3 : [Parent Manifest Hash]                       |
|       └── stds.schema-org.CreativeWork : [Verified Identity]                |
|                                                                             |
|  [ Claim (CBOR) ]                                                           |
|       ├── Assertion Hashes (SHA-256)                                        |
|       └── Hard Binding Hash (SHA-256 of media bytes)                        |
|                                                                             |
|  [ Claim Signature (COSE_Sign1) ]                                           |
|       └── Signed with X.509 Private Key -> CA Trust List                    |
+-----------------------------------------------------------------------------+
```

To display these parameters on the user interface, the system maps the verified JUMBF container structures directly to a standard, non-deceptive Provenance Display Matrix.

| Provenance Class | Core Data Manifest Attributes | Primary UI Presentation Pattern | Trust Verification Signal | Deceptive Attack Risk |
| :---- | :---- | :---- | :---- | :---- |
| **Source Document Ingest** | `c2pa.hash.data` matching the S3 storage file hash; signed ingestion manifest. | Ingestion Badge: "Cryptographically Verified Source Document". | Certificate matches corporate Key Management Service (KMS) root. | **Provenance Theater:** Static checkmark icon without active hash checks. |
| **RAG Retrieval Path** | `c2pa.ingredient` containing parent chunk hashes; pgvector transaction ID. | Timeline visualization showing the path of chunks from S3 to active context. | Checksum verification of vector coordinates against the secure retrieval registry. | **Index Poisoning:** Adversarial hubness manipulates ranking; injects fake manifest. |
| **Model Generation** | `c2pa.actions.v2` with `digitalSourceType` set to `trainedAlgorithmicMedia`. | Inline Shield Badge: "AI Generated" with link to model provider certificate. | Sigstore public transparency log (Rekor) Merkle inclusion proof. | **Signature Spoofing:** Attacker signs malicious text using a self-signed cert. |
| **Human-Edited Output** | `c2pa.actions` with action string set to `c2pa.edited`; `parentOf` links. | Chronological edit history stack; green (added) and red (removed) character diff view. | Cryptographic hash links parent manifest to the active edited manifest. | **History Stripping:** Non-C2PA aware editors strip intermediate manifests. |
| **Cached Answer** | `c2pa.hash.data` matching the Redis cache key hash; owner signature check. | Freshness Badge: "Showing cached response from [timestamp]". | Hashed tenant scope credentials match active session JWT. | **Timing Side-Channel:** Guessing tokens leaks cached data prefixes. |
| **Voice Streaming** | Spectral PerTH watermark payload; signed dynamic WebRTC stream hash. | Liveness Shield: "Verified Dynamic Voice Connection". | Real-time anti-spoofing classifier returns Mamba-SSM score > 0.98. | **Acoustic Spoofing:** AI-generated deepfake clone bypasses biometrics. |

This matrix enforces the absolute rule that no verification badge can render on screen unless the underlying client has recursively verified the signature and byte-level hashes of the asset.

## The Explanation Design Model

Explanations are crucial tools for trust calibration, but poorly designed explanations can actually increase overreliance. If an AI system generates a detailed, authoritative narrative justifying an incorrect prediction, users interpret the explanation as a general signal of competence and defer to the machine without verifying its content.  
The Explanation Design Model must be built around support for critical human decision-making rather than model vanity. The system should prioritize inspectable evidence, structural constraints, and comparative reasoning over fluent, post-hoc reasoning narratives. Interaction designs must leverage dual-process theories of cognition, employing cognitive forcing functions to disrupt fast, intuitive System 1 heuristics and compel analytical, deliberate System 2 reasoning.

| Explanation Class | Core Objective | Primary Structural Mechanism | Visual / Modality Presentation | Optimal Interface Location | Cognitive Forcing Functions (CFF) |
| :---- | :---- | :---- | :---- | :---- | :---- |
| **Evidence Explanation** | Connect claims to inspectable proof. | High-resolution PDF coordinate highlight. | Split-screen document viewer with highlighted regions. | Adjacent sidebar panel. | **Highlighting CFF:** Force the user to hover over 3 highlighted regions before copy-pasting. |
| **Process Explanation** | Show the steps proposed to complete a task. | Structured JSON execution plan checklist. | Vertical flowchart diagram with step status indicators. | Persistent top-of-page canvas panel. | **Assumptions CFF:** Require the user to evaluate and approve 2 implicit assumptions behind the plan. |
| **Constraint Explanation** | Explain why an action was blocked. | Business policy schema matrix intersection. | Muted warning block with bold inline rule text. | Directly overlaying the disabled control button. | **Justification CFF:** Force the user to type a 5-word business rationale to request an override. |
| **Uncertainty Explanation** | Highlight gaps in knowledge or evidence. | Low NLI entailment scores; empty RAG sets. | Sketchy, hand-drawn vector borders over ungrounded claims. | Inline inside the generated text block. | **Delayed Disclosure CFF:** Hide the model's ungrounded suggestion for 10 seconds to prompt user reflection. |
| **Action Explanation** | Detail the consequences of a tool execution. | Pre-action database dependency graph trace. | Side-by-side comparison of "Current State" versus "Target State". | Dedicated transaction modal overlay. | **WhatIf CFF:** Force the user to complete a multiple-choice question on the impact of the action. |
| **Change Explanation** | Document changes applied by an edit. | Character diff hash comparisons. | Red (removed) and green (added) highlighted inline character text. | Inline text editor view. | **Audit CFF:** Require user signature commit validating each individual change. |
| **Failure Explanation** | Detail what broke and how to recover. | Standardized API exception return parameters. | Plain-language warning card with 3 action buttons. | Center-screen modal override layer. | **Diagnostic Timeout CFF:** Pause automated retries for 15 seconds to prevent thundering herd loops. |

To manage cognitive load, these explanation layers must deploy a pattern of *progressive disclosure*, preventing information density from overwhelming novice users while remaining fully inspectable for experts.

```text
[Tier 1: Glance]  ───> Subtle color change / icon on the primary viewport
          │
          ▼ (User Clicks Element)
[Tier 2: Inspect] ───> Exposes key data points, freshness tags, and confidence scores
          │
          ▼ (User Clicks "Verify")
[Tier 3: Audit]   ───> Displays full coordinate highlights and secure API transaction ledgers
```

This structural progression ensures that the system provides sufficient context without introducing unnecessary interaction friction.

## The Approval Flow Matrix

Model-driven agents must never possess high-privilege credentials or the authority to commit destructive mutations silently. Approval is a critical security and compliance gate that must scale in direct proportion to transaction risk and action reversibility.  
To prevent uncalibrated delegation and "autopilot complacency," approval flows must be concrete and highly specific. The user must approve explicit recipients, exact amounts, target files, parsed fields, account scopes, and downstream consequences—completely eliminating general, ambiguous continue prompts.

| Action Class | Target Operations | Required Verification Signals | Allowed UI Gestures | Idempotency Key Format | Escalation & Recovery Playbooks |
| :---- | :---- | :---- | :---- | :---- | :---- |
| **Read-Only / Informational** | Querying weather, viewing invoice templates, checking status logs. | Session token matches active JWT; tenant ID verification. | None; execute instantly and display data. | `IDEMP-READ-[user_id]-[hash]` | Fallback to cached answers if the primary API fails. |
| **Draft Generation** | Generating email drafts, compiling research summaries, drafting reports. | Input text validation against schema; correct system prompt mapping. | Light hover preview card; click "Review Draft" button. | `IDEMP-DRAFT-[session_id]-[seq]` | Switch execution to a smaller, faster model if timeouts occur. |
| **External Communications** | Sending a Slack message, replying to a customer support ticket. | Entailment checks verify draft matches policy; safety scan passes. | Click prominent "Send Message" button. | `IDEMP-COMM-[message_id]` | If validation fails, quarantine draft and alert trust-and-safety. |
| **Low-Risk Local Mutation** | Creating a checklist item, adding a calendar event. | Database row-level security constraints validated. | Click checkbox; inline drag-and-drop gesture. | `IDEMP-MUT-[tenant_id]-[index]` | Re-type characters slowly to clear inline validation errors. |
| **High-Risk Tool Actions** | Deleting system files, modifying administrative access directories. | Pre-action assertions confirm file path target is in sandboxed folder. | Multi-step interactive checklists; explicit password re-entry. | `IDEMP-SYS-[file_id]-[timestamp]` | Halt process, restore target directory from snapshot, alert admin. |
| **Financial / Legal / Admin** | Transferring funds, executing refunds, processing payments. | Strict coordinate check confirms value matches invoice page crop. | Slide-to-confirm horizontal gesture; biometric face/finger ID. | `TXN-[year]-[index]-[hash]` | Halt payment, roll back billing database commits, route to supervisor. |
| **Irreversible Mutations** | Writing to permanent database directories; deploying infrastructure. | Signature validation confirms legal identity of human operator. | Manual typing of verification phrase (e.g., "DEPLOY FORCE"). | `IDEMP-DEPLOY-[infra_id]` | Immediate container quarantine; trigger security incident response. |
| **Degraded-Mode Fallbacks** | Switching to stale cache; model downgrade routing. | Budget-aware gateway confirms current token burn rate is below limit. | Explicit select button: "Use Stale Cache" vs "Wait in Queue". | `IDEMP-FALL-[route_id]-[token]` | If queue remains saturated, route session variables to high-priority backup. |

## The Edit Capture Model

User edits inside generative AI applications are not merely cosmetic modifications; they function as active behavioral signals and governed feedback artifacts. Tracking these edits precisely enables the system to construct reliable audit trails, adjust context tenure, and refine local memory boundaries. However, the system must enforce a strict data-governance rule: *a human correction is not automatically free training data*. Edits can contain highly sensitive, legally protected, or tenant-specific personal data that must never be allowed to contaminate base model weights.  
To preserve privacy and ensure strict compliance with regional regulations (such as GDPR and HIPAA), the system must route captured edits through distinct governance pathways, validating user consent and applying automated redaction filters before saving any telemetry.

| Edit Class | Description / Example | Capture Mechanism | Target Destination Route | Retention & Consent Scope | Compliance & Security Gates |
| :---- | :---- | :---- | :---- | :---- | :---- |
| **Stylistic** | Adjusting tone, rewriting sentences, shortening paragraphs. | Character-level keypress diff trackers in the IDE view. | In-memory conversation history; active prompt template memory. | Session lifetime; cleared automatically upon window exit. | Standard CORS origin security checks. |
| **Factual** | Correcting dates, overwriting financial figures, replacing names. | Form element input value validation change listeners. | Active relational database row; local session memory storage. | Permanent relational database storage; bound to active account. | pgvector Row-Level Security checks filter permissions. |
| **Source / Citation** | Changing target reference document, adding a citation. | Custom sidebar drag-and-drop link actions. | Active context manifest; secure retrieval database path. | Document lifecycle; deleted if parent document is deleted. | Pre-filter authorization checks confirm folder access. |
| **Format** | Adding bullet points, formatting tables, wrapping code blocks. | Markdown WYSIWYG editor component listeners. | Downstream layout parsing engine templates. | Workspace scope; shared across tenant workspace users. | Input sanitization scripts strip unapproved HTML comments. |
| **Policy** | Adjusting standard safety settings, updating compliance rules. | Administrative setting slider value change events. | Active system prompt compiler; gateway policy engine. | Permanent tenant configurations storage directory. | Role-Based Access Control (RBAC) verifies admin role. |
| **Parameter** | Modifying model temperature, adjusting vector retrieval limits. | Slider UI elements mapping to JSON parameters. | Active API provider request payload compiler. | Session lifetime; resets to system defaults on exit. | Budget-aware gateway confirms parameters fall in safety bounds. |
| **Safety** | Redacting a personal field, flagging unapproved output. | Prominent UI "Report Safety Violation" alert buttons. | SIEM logs directory; trust-and-safety review vault. | Permanent compliance log; encrypted and offline. | Access restricted strictly to trust-and-safety security groups. |
| **Preference** | Choosing a preferred model, setting default languages. | User profile account checklist selection forms. | Permanent PostgreSQL user settings table. | Permanent until manual user deletion request. | GDPR "Right to be Forgotten" programmatic API hook. |
| **Domain-Rule** | Overriding an automated code suggestion, fixing syntax. | Active code editor character delta trace logs. | CI/CD evaluation harness datasets repository. | Retained for 90 days to run regression validation testing. | Strips all comments, names, and IP addresses before compile. |

```text
[ User Input Edit ] ───> Evaluates Sensitivity Markings   
                              │  
             ┌────────────────┴────────────────┐  
             ▼ (Contains PII / Secrets)        ▼ (Clean Corporate Asset)  
     [ Quarantine Flow ]                       ├── Current Draft Node 
     ├── Strip PII via ARGUS                   ├── Local Semantic Cache Key            
     ├── Enforce Strict Session TTL            └── CI/CD Evaluation Harness  
     └── Block Training Pipeline        
```

This multi-tiered routing ensures that user corrections function as secure, compliant trust signals that continuously update system states without exposing sensitive enterprise records to training data contamination.

## The Undo, Rollback, and Compensation Model

When an automated agent executes a multi-step workflow across distributed databases and external APIs, a failure at a later step can leave the system in an inconsistent state. To preserve data integrity and maintain user trust, architectures must implement the Saga Pattern. A Saga decomposes a long-running distributed transaction into a sequence of local, atomic transactions.  
Each step in a Saga is categorized into three transactional classes:

1. **Compensatable Transactions**: Early steps that update local databases and can be semantically undone.  
2. **Pivot Transaction**: The critical point of no return. If the pivot transaction succeeds, the Saga is effectively guaranteed to complete; if it fails, the Saga must execute compensating transactions for all preceding steps.  
3. **Retriable Transactions**: Steps occurring after the pivot transaction that cannot fail for business reasons and must complete eventually.

To coordinate these transactions safely under degradation, the interface must explicitly communicate reversibility *prior* to user approval, protecting users from unexpected terminal states.

| Transaction Class | Target UI Elements | Underlying System Mechanism | Visual Reversibility Indicator | User Interface Control Pattern | Failure Recovery Actions |
| :---- | :---- | :---- | :---- | :---- | :---- |
| **Compensatable** | Input form fields, uncommitted text drafts, temporary files. | Local application state cache rollback; memory layer resets. | Rotating curved arrow; active "Undo [Action]" toast banner. | Click inline "Undo" button; standard Cmd+Z keypress. | Revert local UI components to preceding values; clear caches. |
| **Pivot Transaction** | Place Order, Submit Payment, Deploy Code buttons. | Saga orchestrator commits the atomic transaction to the database. | Progress bar with lock icon; bold label: "Point of No Return". | Full-screen modal overlay requiring explicit PIN verification. | Halt execution; trigger Saga orchestrator to rollback completed steps. |
| **Retriable** | Background billing scans, analytics logs, system notifications. | Event-driven microservices running retry loops with exponential backoff. | Pulsing gray dot; progress spinner with status text. | "Pause Task Execution" button; "Force Sync State" control. | Run retry loop with randomized jitter desynchronization. |
| **Compensating** | Refund Payment, Release Reserved Inventory commands. | Saga choreography publishes rollback events to message brokers. | Muted warning status card: "Transaction reversed; refunding". | None; executes programmatically in the background on failure. | Execute compensating transaction with identical idempotency keys. |
| **Mitigating** | Email cancellation notifications, best-effort recalls. | Post-pivot asynchronous email/API cancellation requests. | Status banner: "Cancellation request sent; awaiting confirmation". | Click prominent "Request Recall" button. | Log recall attempts inside append-only security trace files. |
| **No-Undo Case** | Permanent database deletions, finalized bank wire transfers. | Irreversible, post-pivot committed physical transactions. | Red lock icon; static warning card: "This action cannot be undone". | Disabled and grayed-out controls; unclickable buttons. | Pause execution; compile escalation package for human audit. |

```text
[Compensatable Step] ───> (Success) ───> [Pivot Transaction] ───> (Success) ───> [Retriable Step]
          │                                       │ (Failure)                             │
          ▼ (Compensate)                          ▼                                       ▼ (Retry with Jitter)
Refund Billing database                Cancel Order transaction                 Retry Shipping dispatch API
```

This mapping guarantees that the interface is directly aligned with distributed microservice transactional states, preventing the system from vocalizing or displaying a completion confirmation until the underlying ledger change has been verified as committed.

## The Human Correction Loop Model

A resilient interface must allow users to correct system errors cheaply and efficiently, routing each correction to the appropriate architectural layer rather than blindly restarting the entire session. When a user edits an ungrounded claim, corrects a malformed tool argument, or overrides a stale database query, the system must parse the intent and execute target updates.  
To ensure system security, human corrections cannot be processed blindly. User inputs must be validated against system schemas, permissions tables, and context filters to block malicious modifications or un-entitled privilege escalations.

| Correction Type | Detected Interface Event | Target Architectural Layer | Real-Time State Preservation | Target Correction Validation Code |
| :---- | :---- | :---- | :---- | :---- |
| **Wrong Source** | User overrides auto-retrieved PDF link in the sidebar. | **Retrieval Query Layer**: Ingress index filtering coordinates. | Retains active document metadata; discards unapproved vectors. | `query.filter("owner_id", active_user)` |
| **Unsupported Citation** | User removes an inline citation badge from the text flow. | **Context Manifest Layer**: Context assembly document array. | Updates context manifest; recalculates token usage. | `manifest.remove_document(doc_uuid)` |
| **Stale Date** | User overwrites a database date field inside a form. | **Relational DB Layer**: PostgreSQL transactional record row. | Commits the updated date with a `version_status` tag. | `db.update().set("date", user_input)` |
| **Incorrect Field** | User modifies a populated tool argument before execution. | **Parser / Schema Layer**: Pydantic input arguments payload. | Saves edited arguments; locks the field to prevent override. | `ProductionContract.model_validate(arguments)` |
| **Wrong Tone** | User selects a different style setting from a slider. | **Model Prompt Layer**: Prompt template system variables. | Re-compiles system prompt; preserves current chat history. | `prompt.set_parameter("tone", user_tone)` |
| **Unverified Action** | User clicks "Cancel" inside a payment approval modal. | **Tool Permission Layer**: Ephemeral KMS credential broker. | Discards uncommitted token; reverts UI to draft state. | `credential_manager.revoke_token(token_id)` |
| **Missing Document** | User uploads an additional reference PDF. | **Ingestion / Parser Layer**: Document layout preservation converter. | Rasterizes file to 300 DPI; compiles to DocTags markup. | `docling.convert(uploaded_file.bytes)` |
| **Unsafe Suggestion** | User flags an inappropriate output claim. | **Safety / Moderation Layer**: Downstream ARGUS regex filter. | Quarantines session variables; alerts trust-and-safety. | `argus.add_violation_pattern(claim_text)` |
| **Bad Extraction** | User edits characters inside an OCR-extracted grid field. | **OCR / Layout Graph Layer**: S-TSR split-merge coordinate cell. | Corrects cell value; updates GriTS validation score. | `table.set_cell_value(row, col, user_input)` |
| **Wrong Account** | User selects a different account from a dropdown menu. | **Session Directory Layer**: Relational user permissions map. | Swaps active session keys; checks role access. | `session.verify_tenant_access(new_account)` |
| **"Undo That"** | User clicks the horizontal undo arrow after tool runs. | **Saga Execution Layer**: Saga distributed orchestrator. | Triggers compensating transaction programmatically. | `saga_orchestrator.reverse_step(step_id)` |

By implementing this granular correction architecture, the system allows the operator to intervene at any point in a multi-step sequence without losing accumulated session context, establishing a collaborative, resilient feedback loop.

## The Overtrust and Undertrust Failure Map

High-dimensional AI products fail when probabilistic anomalies cross interfaces in forms that downstream systems or humans cannot safely interpret. Miscalibrated interfaces are the primary delivery vectors for these failures, transforming ordinary model fluctuations into severe production incidents.  
The Overtrust and Undertrust Failure Map catalogs these pathologies, defining their visual symptoms, underlying architectural causes, detection signals, and engineering mitigations.

| Trust Failure Pathology | Interface Symptom | User-Facing Risk | Systemic Cause | Dynamic Detection Signal | Operational Mitigation | Evaluation Method |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| **Automation Complacency** | User bypasses verification; clicks "Approve" instantly on all steps. | Erroneous mutations executed; silent data corruption. | Low-friction modal designs; uniform green checkmark signaling. | Average modal approval duration < 350 ms over 5 trials. | **Assumptions CFF:** Force analytical delay; require manual checkbox commits. | Evaluate user error-detection accuracy under forced interaction delays. |
| **Citation Theater** | Output displays dense inline citation badges for every claim. | False reassurance; user assumes claims are grounded. | Model generates bracketed numbers as formatting tokens post-hoc. | NLI entailment classifier scores drop below 0.70 on claims. | **Snappy Patch-to-Region Integration:** Run coordinate-level quote checks before rendering badge. | Measure citation recall and precision via the ALCE evaluation benchmark. |
| **Provenance Theater** | Static "Verified Genuine" shield badge displayed globally. | Fake security claims; user trusts spoofed documents. | Static UI graphic assets; no cryptographic signature checks. | C2PA validator returns `signingCredential.untrusted` error. | **C2PA Enforcement:** Run local JUMBF extraction; verify X.509 cert status. | Subject the verification client to corrupted manifest injections in CI/CD. |
| **Explanation Theater** | Detailed, eloquent reasoning paragraphs accompany every suggestion. | Overreliance; user deferral to model logic. | Temperature-inflated model generates persuasive rationales. | Lengthy rationales (> 150 words) lack coordinate-linked proof. | **Evidence First:** Suppress narrative explanations; display visual layouts only. | Run user studies testing opinion revision rate on incorrect claims. |
| **Warning Blindness** | Muted warning banners displayed on every panel. | User ignores high-risk safety warnings. | Static, non-graded uncertainty display thresholds. | Warning click-through rate falls below 0.5% globally. | **Display Ladder:** Implement strict escalations; hide low-risk cues. | Track warning click-through rates and ignore durations. |
| **Correction Evaporation** | User-edited values revert to model choices on next turn. | Algorithm aversion; task abandonment. | Session state variables un-saved; prompt overrides edits. | Edits rewritten within 3 conversational turns. | **Lockstep State:** Serialize edits; append to strict system prompt boundaries. | Run multi-turn consistency checks on user-overridden variables. |
| **Anthropomorphic Overconfidence** | Model conversational responses use "I know" or "I am certain". | High user over-reliance on subjective decisions. | Lack of persona guidelines inside system templates. | Model outputs unhedged certainty words on low-probability logits. | **Hedged Phrasing:** Inject "likely" or "probably" guidelines in prompt. | Evaluate model-text outputs using linguistic sentiment-certainty classifiers. |
| **Stale Cache Reliance** | UI displays outdated data without timestamp markers. | Transaction failures due to inventory/balance mismatch. | Cache TTL thresholds set globally without context awareness. | Data query executing over expired database records. | **Validity Matrix:** Force cache invalidation on local DB mutations. | Run regression tests auditing data matching status across cache regions. |

## Trust Interface Telemetry Guidance

Evaluating and debugging stateful, probabilistic human-AI interfaces is impossible using static backend logs alone. Security, reliability, and usability engineering require continuous, real-time tracking of interface interactions, logging events directly to secure SIEM databases.  
To protect user privacy and prevent data leakage, the telemetry collection layer must enforce strict boundaries. All logs must be aggregated across users, stripped of personally identifiable information (PII) using regex redaction filters prior to save, and enforce an opt-out configuration for sensitive tenant spaces.

| Telemetry Event Class | Standard Telemetry JSON Schema | Primary SRE Analysis Target | SLA Trigger Thresholds |
| :---- | :---- | :---- | :---- |
| **Citation Interaction** | `{ "event": "citation_open", "citation_id": "cite_12", "source_id": "doc_99", "hover_ms": 1420, "click_through": true }` | Measures user validation engagement and source credibility perceptions. | Click-through rate < 2.0% flags poor citation visibility. |
| **Warning Disclosures** | `{ "event": "warning_rendered", "ladder_level": 3, "uncertainty_class": "retrieval_degraded", "user_dismissed": false }` | Tracks warning blindness and alert fatigue rates. | Dismissal rate > 85% triggers warning escalation review. |
| **Cognitive Forcing** | `{ "event": "cff_triggered", "cff_type": "assumptions_analysis", "cognitive_load_nasa_tlx": 42, "opinion_revised": true }` | Evaluates the behavioral effectiveness of cognitive forcing. | Revision rate < 15% on incorrect model recommendations. |
| **Edit Character Diff** | `{ "event": "edit_captured", "edit_class": "factual", "characters_added": 12, "characters_removed": 4, "target_layer": "db" }` | Monitors system accuracy drift and user-visible failures. | Edit frequency > 25% of sessions flags model degradation. |
| **Transaction Approvals** | `{ "event": "approval_gesture", "gesture_type": "horizontal_slide", "duration_ms": 1120, "idempotency_key": "TXN-2026-9" }` | Audits user compliance and complacency indicators. | Gesture duration < 250 ms flags high commission risk. |
| **Undo State Recovery** | `{ "event": "undo_triggered", "transaction_class": "compensatable", "session_id": "sess_88", "recovery_time_ms": 45 }` | Evaluates system resilience and recovery latency. | Undo frequency > 8.0% flags targeting ambiguity. |
| **Human Escalation** | `{ "event": "escalation_compiled", "trigger_reason": "low_confidence", "package_size_bytes": 14202, "redacted": true }` | Monitors platform queue congestion and support costs. | Escalation rate > 5.0% of rolling daily traffic. |

```text
+-----------------------------------------------------------------------------------------+
|                                TRUST INTERFACE TELEMETRY                                |
+-----------------------------------------------------------------------------------------+
|  [ User Actions ]    ───> Citation Opens   ───> Preview Hover Duration ───> Code Edits  |
|  [ Interface Cues ]  ───> Warnings Rendered ──> Displays Shown         ───> CFF Prompts |
|  [ Action Outcomes ] ───> Approval Gestures ──> Undo / Rollback        ───> Escalations |
|                                                                                         |
|  [ Privacy Redaction Layer ]                                                            |
|       └── Redacts PII, credentials, and sensitive filenames via ARGUS                   |
|                                                                                         |
|  [ Immutable Telemetry Store ]                                                          |
|       └── Encrypted and bound to standard OpenTelemetry traces                          |
+-----------------------------------------------------------------------------------------+
```

Tracing these telemetry metrics programmatically allows SRE and product teams to detect trust miscalibration trends (such as a sudden drop in citation click-throughs combined with rapid transaction approvals) before they result in uncontained production incidents.

## Cross-Canon Handoff Map

The human-system interface functions as the operational cockpit that coordinates context, security, and state updates across adjacent canon reports.

| Downstream Target Report | Target Volume & Area | Core System Technical Input / Output | Operational Integration Rules | Fallback & Degraded Protocols |
| :---- | :---- | :---- | :---- | :---- |
| **AI-ENG-Y** | Volume 8: Expert Escalation | Serialized escalation packages containing redacted histories and trace logs. | Transfers active session variables to isolated support queues on check failures. | Route variables to global administrative group if the primary queue is saturated. |
| **AI-ENG-Z** | Volume 9: System Telemetry | Standardized OpenTelemetry JSON schemas with PII masking algorithms. | Redact credentials and API keys in log streams before writing to SIEM. | Purge logs automatically if unmasked sensitive fields are detected. |
| **AI-ENG-AA** | Volume 9: Reliance Evals | Case-wise trust-calibration ratings paired with objective accuracy labels. | Block production software releases in CI/CD if injection protection scores drop. | Revert the active release branch to the last stable container image. |
| **AI-ENG-AB** | Volume 9: Audit & Replay | Cryptographically signed C2PA manifest stores and database transaction hashes. | Store complete variable dependency maps alongside conversation traces. | Log unhashed transaction details inside local syslog volumes. |
| **AI-ENG-AC** | Volume 10: AI Operations | Trust-calibration incident playbooks covering broken provenance signatures, citation drift, and silent approval-gate bypasses. | Freeze automated mutations and roll back UI confidence/citation rules when false-confidence spikes exceed thresholds. | Fall back to read-only unverified-draft banners and manual operator review queues until calibration is restored. |
| **AI-ENG-AJ** | Volume 12: AI System Design Patterns | Reference blueprints combining confidence display, C2PA provenance inspection, approval gates, and compensating-transaction UI flows. | Enforce explicit preview-before-commit and reversible state-machine patterns across copilot and workflow-automation architectures. | Isolate high-impact human-review interfaces behind deterministic approval queues rather than direct chat-driven writes. |

## Strategic Conclusions and Architectural Recommendations

Building a resilient, high-dimensional human-AI collaboration system requires a fundamental shift in user interface design posture. Probabilistic systems fail in complex, non-deterministic ways that traditional web architectures are not equipped to contain. Platforms that rely on model-level self-policing or simple prompt-based guardrails remain highly vulnerable to context dilution, prompt injection, and catastrophic session crashes. True interface resilience is achieved by treating the human-system interface as a strict, software-enforced reliance-calibration layer operating outside the model's execution path.  
To implement a robust, production-grade trust-calibration interface, architects and product teams should adopt the following six core design principles:

### I. Prioritize Active Verification over Fluent Prose

The interface must suppress long, persuasive model-generated reasoning narratives in high-stakes tasks, preferring concise, inspectable evidence displays, page-level coordinate highlights, and structural data grids. A detailed text justification must never substitute for verifiable evidence provenance.

### II. Enforce Plan-Focused Cognitive Forcing Functions

To counteract automation complacency and uncritical acceptance of AI-generated workflows, interfaces must interleave targeted cognitive forcing interventions. Designers should prioritize *Assumptions CFFs* (argument analysis asking users to evaluate plan premises) over *WhatIf CFFs* (hypothesis testing), as empirical evaluations prove that Assumptions CFFs decrease the rate of user error acceptance to 22% without adding measurable NASA-TLX cognitive load.

### III. Embed Cryptographic Provenance using the C2PA Standard

Every image, document, chart, or voice stream delivered or processed by the system must carry an unbroken, cryptographically signed chain of custody. Verifiers must validate assertions, check certificate status against the C2PA Trust List, and confirm hard-binding binary hashes to expose tampering immediately. Provenance theater—displaying static, unverified checkmarks—is strictly prohibited.

### IV. Restrict Action Execution to Eventual Consistency Sagas

Automated agents must never execute side-effecting mutations without strict approval gating and explicit state tracking. Implement the Saga distributed transaction pattern, clearly defining compensatable, pivot, and retriable steps. The dialogue coordinator must never vocalize or display a completion confirmation (e.g., "Your payment has been sent") until the underlying transaction is committed and verified inside the database of record. Spoken or generated claims must never outrun physical reality.

### V. Align User Preference with Objective Performance Evidence

Product design decisions must be informed by behavioral reliance telemetry rather than subjective user feedback. Empirical evaluations reveal a persistent mismatch where users perceive complex, high-friction interventions (such as hypothesis-testing CFFs) as highly helpful, yet achieve significantly better error-detection accuracy under low-friction, argument-focused controls. System telemetry must track citation opens, hover times, undo triggers, and edit character diffs to monitor and calibrate this loop in production.

### VI. Decouple Quota, Cache, and Security Boundaries Programmatically

Never compromise data isolation, tenant partitioning, or security boundaries to maintain system availability during degraded modes. Multi-tenant SaaS deployments must enforce database Row-Level Security, separate vector index partitions, and cryptographically bind semantic cache keys to prevent thundering herd loops or prefix-caching side-channel timing exploits across users. The system must degrade gracefully along explicit quality bands, preserving user intent and session variables across all fallback states.

## Durable Principles of Human-System Interface & Trust Calibration

1. **The Interface Is Operational Control Infrastructure, Not Chrome**  
   A human-system interface regulates user reliance; optimizing purely for conversational smoothness or maximum trust manufactures automation bias.

2. **Calibrate Reliance Bidirectionally**  
   Design to prevent both overtrust (uncritical acceptance of fluent errors) and undertrust (algorithm aversion and redundant manual rework) across varying user expertise and task risk.

3. **Grade Uncertainty Without Creating Warning Blindness**  
   Deploy an Uncertainty Display Ladder so routine verified states stay quiet while low grounding, ambiguous side effects, and security breaches escalate through unmistakable visual and behavioral thresholds.

4. **Separate Confidence Dimensions and Ban Raw-Logit Precision Theater**  
   Report linguistic correctness, source support, extraction quality, tool execution state, and routing status independently using calibrated, action-oriented cues rather than misleading raw percentages.

5. **Bind Citations to Inspectable Source Coordinates**  
   Replace decorative footnote numbers with spatially or structurally grounded citations (page bounding boxes, table cells, chart axes, video timestamps) that make human verification faster than blind acceptance.

6. **Verify Cryptographic Provenance Before Rendering Any Badge**  
   Never display static verification checkmarks or provenance theater; render content-authenticity indicators only after recursive validation of C2PA signatures, trust lists, and hard-binding hashes.

7. **Prefer Inspectable Evidence and Targeted Cognitive Forcing Over Persuasive Prose**  
   Suppress long post-hoc rationales that lull reviewers into deference; at high-risk decision points, pair raw evidence with targeted argument-focused cognitive forcing without stacking fatiguing friction everywhere.

8. **Scale Approval Friction to Risk and Reversibility**  
   Require concrete, parameter-explicit approvals tied to idempotency keys and exact targets—never generic "Continue" buttons—and communicate reversibility before the pivot point.

9. **Treat Human Edits as Governed Signals, Not Free Training Data**  
   Capture edits precisely to preserve user intent across turns and route updates to the right system layer, while redacting sensitive data and gating retention and training eligibility by explicit consent and policy.

10. **Align UI State Strictly with Distributed Saga Reality**  
    Distinguish local undo, transactional rollback, compensating actions, and irreversible post-pivot commits; never display or announce completion before backend verification settles.

11. **Route Corrections to the Owning Layer Without Discarding Session State**  
    Let operators fix wrong sources, stale dates, bad extractions, or malformed tool arguments directly inside the workflow with schema and permission validation, preventing correction evaporation on subsequent turns.

12. **Measure Behavioral Reliance, Not Subjective Satisfaction Alone**  
    Instrument privacy-redacted telemetry for citation clicks, warning dismissals, approval durations, edit diffs, and undo spikes so trust miscalibration is caught before it causes production harm.

## Primary Anchor Bibliography

- Lee, J. D., & See, K. A. (2004). *Trust in Automation: Designing for Appropriate Reliance*. Human Factors, 46(1), 50–80.
- Buçinca, Z., Malaya, M. B., & Gajos, K. Z. (2021). *To Trust or to Think: Cognitive Forcing Functions Can Reduce Overreliance on AI in AI-Assisted Decision-Making*. Proceedings of the ACM on Human-Computer Interaction, 5(CSCW1), 1–21.
- Vasconcelos, H., Jörke, M., Grunde-McLaughlin, M., Gerstenberg, T., Bernstein, M., & Krishna, R. (2023). *Explanations Can Reduce Overreliance on AI Systems During Decision-Making*. Proceedings of the ACM on Human-Computer Interaction, 7(CSCW1).
- Ma, S., Lei, Y., Wang, X., Zheng, C., Shi, C., Yin, M., & Ma, X. (2023). *Who Should I Trust: AI or Myself? Leveraging Human and AI Correctness Likelihood to Promote Appropriate Trust in AI-Assisted Decision-Making*. Proceedings of the 2023 CHI Conference on Human Factors in Computing Systems (CHI '23). https://arxiv.org/abs/2301.05809
- Ashktorab, Z., Pan, Q., Geyer, W., et al. (2024). *Emerging Reliance Behaviors in Human-AI Content Grounded Data Generation: The Role of Cognitive Forcing Functions and Hallucinations*. arXiv:2409.08937. https://arxiv.org/abs/2409.08937
- Ibrahim, L., Collins, K. M., Kim, S. S. Y., et al. (2025). *Measuring and Mitigating Overreliance to Build Human-Compatible AI*. arXiv:2509.08010. https://arxiv.org/abs/2509.08010
- Georgiou, A. (2025). *Spatially-Grounded Document Retrieval via Patch-to-Region Relevance Propagation*. arXiv:2512.02660. https://arxiv.org/abs/2512.02660
- He, J., & Liu, J. (2025). *Not All Transparency Is Equal: Source Presentation Effects on Attention, Interaction, and Persuasion in Conversational Search*. arXiv:2512.12207. https://arxiv.org/abs/2512.12207
- Ghosh, A., Sarkar, A., Lindley, S., & Poelitz, C. (2026). *An Experimental Comparison of Cognitive Forcing Functions for Execution Plans in AI-Assisted Writing: Effects on Trust, Overreliance, and Perceived Critical Thinking*. arXiv:2601.18033. https://arxiv.org/abs/2601.18033
- Ventura, A., Katzke, T., Corazza, J., & Yalçıner, M. (2026). *Exploring Trust Calibration in XAI: The Impact of Exposing Model Limitations to Lay Users*. arXiv:2605.18036. https://arxiv.org/abs/2605.18036
- Coalition for Content Provenance and Authenticity (C2PA). (2026). *C2PA Technical Specification v2.5*. Coalition for Content Provenance and Authenticity. https://spec.c2pa.org/
- Amazon Web Services. (2025). *Saga Pattern — AWS Prescriptive Guidance*. AWS Prescriptive Guidance. https://docs.aws.amazon.com/prescriptive-guidance/latest/cloud-design-patterns/saga.html
- Microsoft Azure Architecture Center. (2025). *Compensating Transaction Pattern*. Microsoft Learn. https://learn.microsoft.com/en-us/azure/architecture/patterns/compensating-transaction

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
