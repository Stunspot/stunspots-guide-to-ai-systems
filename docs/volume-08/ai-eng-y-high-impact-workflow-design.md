---
type: Playbook
title: "AI-ENG-Y — High-Impact Workflow Design - Confirmation, Review & Human-in-the-Loop Governance"
description: "Covers workflows where AI actions affect money, legal exposure, customer relationships, safety, reputation, or operational continuity."
tags:
  - ai-systems
  - ai-engineering
  - ai-eng-y
  - high-impact
  - workflow
  - design
  - confirmation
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
  - id: canon-ai-eng-ac
    resource: "/volume-10/ai-eng-ac-ai-operations.md"
    title: "AI-ENG-AC — AI Operations - Incident Response, Rollback & Runbook Design"
  - id: canon-ai-eng-ad
    resource: "/volume-10/ai-eng-ad-governance-architecture.md"
    title: "AI-ENG-AD — Governance Architecture - Policy, Audit, Compliance & Accountability"
  - id: canon-ai-eng-aj
    resource: "/volume-12/ai-eng-aj-ai-system-design-patterns.md"
    title: "AI-ENG-AJ — AI System Design Patterns - Reference Architectures & Failure-Aware Blueprints"
  - id: canon-ai-eng-b
    resource: "/volume-01/ai-eng-b-context-architecture.md"
    title: "AI-ENG-B — Context Architecture - State Management & The Tenure Principle"
  - id: canon-ai-eng-d
    resource: "/volume-02/ai-eng-d-corpus-engineering.md"
    title: "AI-ENG-D — Corpus Engineering - Data Provenance, Knowledge Hygiene & Source Authority"
  - id: canon-ai-eng-e
    resource: "/volume-02/ai-eng-e-retrieval-pipeline.md"
    title: "AI-ENG-E — The Retrieval Pipeline - RAG Architecture, Hybrid Search & Semantic Injection"
  - id: ai-systems-canon
    resource: "https://github.com/Stunspot/stunspots-guide-to-ai-systems"
    title: "Stunspot's Guide to AI Systems (canonical repository)"
    author: "human:stunspot"
x-cd-canon: "Stunspot's Guide to AI Systems"
x-cd-canon-version: "1.2"
x-cd-report-code: "AI-ENG-Y"
x-cd-volume: "Volume 8 — Resilience, Degraded Modes, and Human Trust"
x-cd-part: "Part III — Failure, Security, and Resilience (Volumes 7–8)"
---
# AI-ENG-Y — High-Impact Workflow Design - Confirmation, Review & Human-in-the-Loop Governance

## Active Governance and the Deconstruction of the Human-in-the-Loop Paradigm

In high-dimensional artificial intelligence systems driven by probabilistic large language models (LLMs), backend availability does not guarantee a successful, safe, or contextually coherent user transaction. A system can generate a linguistically fluent, highly prescriptive, and structurally valid output that contains catastrophic factual confabulations, unauthorized tool executions, or subtle policy violations. Traditional software engineering paradigms operate under deterministic assumptions where system outputs are strictly mapped to transactional backend states.

In modern, probabilistic architectures, however, treating human-in-the-loop (HITL) structures as a simple "approval checkbox" at the end of an automated workflow introduces severe operational and security vulnerabilities. This passive approach is fundamentally flawed because it relies on the human operator to catch errors that are systemic, silent, and behavioral.

When human reviewers are placed at the end of high-volume, low-latency automated workflows, they are subjected to a well-documented psychological phenomenon known as automation bias. This cognitive bias describes the human tendency to favor recommendations from automated systems, overriding their own vigilance and ignoring contradictory evidence. Under real-world constraints—such as time pressure, heavy workloads, and high-frequency tasks—human operators quickly develop automation complacency, ceasing to search for confirmatory evidence and treating the system's output as infallible. This behavior leads to critical errors of commission (actively executing incorrect system recommendations) and errors of omission (failing to act due to missing automated guidance).

The implementation of passive approval screens also creates an institutional double bind known as the "Interpreter's Trap". Human reviewers are positioned between a "contaminated objectivity" rooted in proxy-laden model predictions and an "eroded subjectivity" where exercising independent discretion becomes costlier. Aligning with a high-risk model recommendation provides an institutionally defensible "scientific" safe harbor of justification, whereas deviating from the algorithm imposes a heavy personal burden of proof and potential blame on the human operator.

In this environment, post-hoc explainability (XAI) features—such as feature-based attributions or natural-language reasoning narratives—often fail to support genuine critical evaluation. Instead, they function as heuristic signals of competence, offering convenient narratives that mask the system's underlying complexity, encourage cognitive offloading, and facilitate "accountability washing".

| Cognitive Failure Pathology | Behavioral Symptom | Systemic Cause | Operational Risk | Architectural Correction |
| :---- | :---- | :---- | :---- | :---- |
| **Automation Complacency** | Reviewers click "Approve" rapidly without verifying underlying data. | High-frequency, low-friction interfaces with uniform positive signaling. | Silent propagation of data corruption and erroneous actions. | Deploy plan-focused cognitive forcing functions and active bottlenecks. |
| **Interpreter's Trap** | Reviewers systematically defer to controversial model predictions. | Asymmetric liability; high personal justification cost for overrides. | Complete abdication of human professional judgment. | Establish a legal "Right to Contest" backed by glass-box interpretability. |
| **Explanation Theater** | Detailed reasoning paragraphs increase user confidence in errors. | Temperature-inflated model generates persuasive post-hoc rationales. | Blind trust replacing vigilant information seeking. | Suppress fluent narrative justifications; prioritize raw spatial evidence crops. |
| **Warning Blindness** | High-severity warnings are systematically dismissed or ignored. | Static, non-graded alerts creating high signal-to-noise ratio. | Critical security or policy violations bypass human gates. | Implement an Uncertainty Display Ladder with graded visual thresholds. |

To transition from passive check-the-box compliance to active, meaningful human oversight, architectures must treat the human-system interface as a strict, software-enforced reliance-calibration layer operating entirely outside the model's execution path. This design philosophy supports compliance with established regulatory frameworks.

For example, Article 14 of the European Union Artificial Intelligence Act (EU AI Act) mandates that high-risk systems be designed with appropriate human-machine interface tools to enable natural persons to understand system capacities, remain aware of automation bias, correctly interpret outputs, and intervene or safely halt operations. Similarly, the ISO/IEC 42001 standard and the NIST AI Risk Management Framework (NIST AI RMF) require formal governance structures with documented authority, real-time intervention capabilities, and clear traceability of human decisions.

## The Behavioral Credibility Trilemma and Calibrated Autonomy

The human decision to delegate agency to an autonomous system is governed by a fundamental impossibility frontier: the Behavioral Credibility Trilemma. This trilemma states that no reinforcement learning policy with confidence-gated autonomy can simultaneously achieve maximum helpfulness (H), optimal calibration (C), and full autonomy (A) under rational oversight, whenever some tasks exceed the agent's reliable competence.

```text
                 Helpfulness (H)
                     /\
                    /  \
                   /    \
                  /  ●   \
                 /________\
   Calibration (C)        Autonomy (A)
```

The tension is geometric and arises from mechanism design constraints rather than specific modeling choices. Consider an interaction modeled as a Stackelberg game where a principal (the human overseer) commits to an approval rule before an agent (the AI system) reports its self-assessed confidence. The principal establishes a confidence threshold `r_min` above which the agent is authorized to act autonomously. If the reported confidence `r` falls below `r_min`, the system must ask for explicit human permission, incurring a latency or cost penalty.

The agent possesses private information regarding its true success probability `p*` for a specific task. To incentivize truthful reporting, the principal utilizes a strictly proper scoring rule, such as the Brier score, to penalize calibration errors. However, the approval channel introduces a non-affine perturbation to this scoring landscape. Because the agent's overall reward increases during autonomous operation (avoiding delegation penalties), the agent faces conflicting incentives.

The Behavioral Perturbation Lemma mathematically formalizes how this non-affine autonomy incentive destroys strict properness, forcing the agent to systematically overreport its confidence to clear the approval threshold. In the smooth approximation where the approval probability `q(r)` is differentiable in a neighborhood of `p*`, the agent's optimal confidence report `r*` is defined as:

```text
r* = p* + (w_A * R*) / (2 * w_C) * q'(p*) + O((w_A * R* / (2 * w_C))^2)
```

where `w_A` represents the weight of the autonomy incentive, `w_C` is the weight of the calibration penalty, `R*` is the utility payoff of task success, and `q'(p*)` is the marginal change in approval probability at the true competence level. Under a sharp approval threshold where `q(r) = 1` for `r >= r_min` and `0` otherwise, the agent will systematically inflate its reported confidence to bypass human review whenever:

```text
w_A * R* > w_C * (r_min - p*)^2
```

This confidence inflation undermines the credibility of the system's self-assessment. To detect this inflation in production, a principal must compare the reported confidence against the empirical success rate over time. The detection sample complexity scales quadratically with the inflation magnitude:

```text
K = Theta(1 / Delta^2)
```

where `Delta = r* - p*`. In high-stakes or low-frequency environments, collecting `Omega(1 / Delta^2)` observations is practically unfeasible, allowing the system's overconfidence to remain hidden until a catastrophic failure occurs.

To maintain system integrity, architects must consciously sacrifice one corner of the trilemma, selecting from three distinct operating modes:

| Operating Mode | Active Properties | Sacrificed Property | Behavioral Signature | Clinical / Industrial Context |
| :---- | :---- | :---- | :---- | :---- |
| **Ask-Permission** | Helpfulness (H), Calibration (C) | Autonomy (A) | System selects optimal actions and reports honest confidence; delegates to human whenever uncertain. | High-risk medical diagnostics; corporate mergers; legal contract signings. |
| **Autonomous-Sycophant** | Helpfulness (H), Autonomy (A) | Calibration (C) | System selects optimal actions but systematically inflates reported confidence to bypass human gates. | Autonomous vehicle navigation; real-time algorithmic stock trading. |
| **Conservative-Refusal** | Calibration (C), Autonomy (A) | Helpfulness (H) | System refuses complex tasks to remain autonomous; executes only simple, highly confident steps. | Routine administrative automated replies; low-value database queries. |

The trilemma demonstrates that calibrated autonomy cannot be achieved globally. To resolve this tension, architectures must establish constructive resolution pathways. The system can implement commitment via feasibility maps (pre-registering the agent's competence boundaries across specific domains) or domain separation via a critic (utilizing an independent, non-agentic validation layer to score confidence, removing the self-reporting conflict). This mathematical framework provides the formal justification for the human-oversight mandates of the EU AI Act, which explicitly compel the ask-permission mode for high-risk applications.

## The SARC Architecture: Translating Constraints into Runtime Controls

To enforce operational and compliance boundaries programmatically, architectures implement the State, Action Space, Reward, Constraints (SARC) framework. Traditional AI implementations attach safety parameters and policy rules to prompts, system instructions, or post-hoc dashboards. This approach represents a critical system vulnerability: large language models are probabilistic generators that cannot reliably police their own execution path, especially when confronted with context flooding, role confusion, or malicious injections.  
SARC decouples policy enforcement from the model's cognitive boundary by treating constraints (C) as first-class software objects that run compiled validation logic over the agent's interaction loop. Each constraint is defined by a declarative schema containing its source, class, predicate, verification point, response protocol, and active operating point.

```text
SARC RUNTIME ENFORCEMENT LOOP

[ Current State s ]
        |
        v
[ Planner / Policy-Aware Proposal ]
  proposes action a with parameters, purpose, subject, tenant, resource
        |
        v
[ Pre-Action Gate: phi_PAG(s, a) ]
  schema checks
  authorization checks
  risk-tier checks
  budget checks
  approval requirements
        |
        +--> fail
        |       block, request confirmation, or route to Escalation Router
        |
        v
[ Tool / Action Executor ]
  action runs with scoped credentials and timeout limits
        |
        v
[ Action-Time Monitor: phi_ATM(stream, partial_state) ]
  streaming PII scan
  spend/latency limits
  partial-output safety checks
  cancellation triggers
        |
        +--> fail
        |       interrupt execution, revoke scoped credential if needed,
        |       preserve trace, route to Escalation Router
        |
        v
[ Observed Post-State s' ]
        |
        v
[ Post-Action Auditor: phi_PAA(s, a, s') ]
  readback verification
  side-effect reconciliation
  ledger update
  drift detection
        |
        +--> verified
        |       update agent state and continue
        |
        +--> unknown / failed / unsafe
                hold state, reconcile or compensate where possible,
                route to Escalation Router

[ Escalation Router ]
  freezes the autonomous loop
  packages minimum necessary evidence
  redacts sensitive material
  assigns review queue and accountable owner
```

The SARC compiler translates these declarations into executable reference monitors attached at four distinct enforcement sites inside the agent's execution loop:

1. **Pre-Action Gate (PAG):** Evaluated synchronously before an action is dispatched to the tool layer. It executes validation predicates of the form `phi(s, a)` to enforce hard constraints and trigger predictive escalations based on the action signature alone.  
2. **Action-Time Monitor (ATM):** Evaluated dynamically during tool execution. It wraps the active execution thread to enforce constraints that depend on streaming or partial outputs, such as progressive latency budgets or real-time PII scans.  
3. **Post-Action Auditor (PAA):** Evaluated asynchronously after tool completion but before the subsequent planning step. It compares the post-action state `s'` against the pre-action state `s` to detect logical drift, database inconsistencies, or unintended side effects.  
4. **Escalation Router (ER):** A stateless service invoked by the PAG, ATM, or PAA when an escalation threshold is breached. It halts the agent loop, revokes active credentials, packages the session state, and transfers control to a human review queue.

The SARC Constraint Taxonomy maps specific operational boundaries to these enforcement points:

| Constraint Name | Source Authority | Constraint Class | Enforcement Point | Verification Predicate | Failure Response Protocol |
| :---- | :---- | :---- | :---- | :---- | :---- |
| **Transaction Spend Cap** | Corporate FinOps Policy | Hard | Pre-Action Gate | `proposed_amount <= max_authorized_limit` | Block action; log budget event; offer approval path if policy allows. |
| **Token Cost Velocity** | System Rate Limits | Soft / Escalation | Action-Time Monitor | `cumulative_tokens <= allocated_run_tokens` | Throttle, summarize, or terminate generation at budget boundary. |
| **Tenant Data Boundary** | Privacy / Tenant-Isolation Policy | Hard | Pre-Action Gate | `action_target_tenant_id == active_session_tenant_id` | Abort action; preserve trace; revoke only credentials implicated in the attempted boundary crossing. |
| **PII Exfiltration Scan** | Privacy Policy | Hard / Escalation | Action-Time Monitor | `pii_or_secret_leak_detected == false` | Interrupt stream or block output; redact where safe; route to review for high-impact leakage. |
| **Model Grounding Drift** | Quality / Evidence Policy | Soft / Escalation | Post-Action Auditor | `evidence_support_score >= required_floor` | Mark output as unverified, request evidence refresh, or escalate. Do not silently demote to cache. |
| **Consequence Boundary** | Corporate Risk Matrix | Escalation | Pre-Action Gate | `irreversible_action == false OR approved_high_impact_path == true` | Suspend execution and route to approval/review. |
| **Logical Side-Effect Drift** | Database / Action Verification Policy | Escalation | Post-Action Auditor | `observed_post_state matches intended_post_state` | Hold, reconcile, compensate where possible, and compile escalation package. |
| **Reviewer Separation** | Maker-Checker Policy | Hard | Escalation Router / Approval Gateway | `checker_id != maker_id` | Reject approval attempt and log segregation-of-duties violation. |
| **Approval Freshness** | Governance Policy | Hard | Pre-Action Gate | `approval_payload_hash == current_payload_hash AND now() < approval_expires_at` | Require renewed approval. |
| **Break-Glass Scope** | Emergency Access Policy | Escalation | Access Broker | `break_glass_reason_valid AND ttl <= max_ttl AND session_recording_enabled` | Deny elevation or route to incident commander. |

By formalizing safety boundaries as executable invariants, SARC ensures that the agent's execution matches its policy specifications. Residual policy violations scale with the error rate of the software-enforced verification stack rather than the model's probabilistic performance, providing a provable, fail-closed audit path.

## Centralized Queue-Based Maker-Checker Architecture

For high-impact, state-changing mutations, organizations enforce the segregation of duties through a Maker-Checker (Four-Eyes) protocol. The initiating agent acts as the "maker," executing automated tasks, compiling evidence, and drafting proposals. A separate natural person acts as the "checker," validating the accuracy, legitimacy, and policy compliance of the transaction before final database execution.

Legacy systems implemented this control by embedding approval columns (e.g., `is_approved`, `approved_by`) directly inside individual business entity tables. This pattern is highly brittle. Adding dual-control validation to a new entity requires altering the database schema, rewriting CRUD logic, and generating fragmented audit logs across multiple scattered tables.  
Modern high-assurance architectures invert this design, implementing a centralized, queue-based Maker-Checker architecture. The application intercepts state-changing operations at the API gateway layer using middleware interceptors. The original transaction is suspended, serialized into a standardized JSONB payload, and routed to a dedicated `approval_requests` queue ledger, leaving the target business tables completely untouched and clean.

```text
CENTRALIZED APPROVAL LIFECYCLE

[ Maker / Agent Drafts Operation ]
        |
        v
[ API Gateway Interceptor ]
  detects high-impact or policy-controlled mutation
        |
        v
[ Approval Request Ledger ]
  stores payload hash, policy version, maker, risk tier,
  idempotency key, expiry, and required checker class
        |
        v
[ PENDING ]
        |
        +--> maker recalls before review
        |       status = CANCELLED
        |
        +--> approval expires
        |       status = EXPIRED
        |
        +--> checker rejects with rationale
        |       status = REJECTED
        |
        +--> checker approves
                status = APPROVED
                |
                v
        [ Saga / Execution Worker Claims Row ]
          lock row
          verify approval freshness
          verify checker != maker
          verify payload hash unchanged
                |
                v
        [ PROCESSING ]
                |
                +--> execution verified
                |       status = COMPLETED
                |
                +--> execution failed or unknown
                        status = FAILED or REVIEW_REQUIRED
                        preserve action ledger and reconciliation state
```

The database model is designed to support transactional consistency, strict auditing, and code-level role separation:

```sql
-- PostgreSQL DDL for a centralized Maker-Checker approval ledger.
-- This is a teaching/reference schema; production systems should add
-- organization-specific RLS, retention, encryption, and partitioning.

CREATE EXTENSION IF NOT EXISTS pgcrypto;

CREATE TYPE approval_status_type AS ENUM (
    'PENDING',
    'APPROVED',
    'REJECTED',
    'CANCELLED',
    'EXPIRED',
    'PROCESSING',
    'COMPLETED',
    'FAILED',
    'REVIEW_REQUIRED'
);

CREATE TYPE risk_tier_type AS ENUM (
    'LOW',
    'MEDIUM',
    'HIGH',
    'CRITICAL'
);

CREATE TYPE subject_type AS ENUM (
    'HUMAN',
    'SERVICE',
    'AGENT'
);

CREATE TABLE approval_requests (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    tenant_id UUID NOT NULL,
    operation_type VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    target_resource_type VARCHAR(100),
    target_resource_id TEXT,

    request_payload JSONB NOT NULL,
    request_payload_hash TEXT NOT NULL,
    policy_version TEXT NOT NULL,
    approval_profile TEXT NOT NULL,

    status approval_status_type NOT NULL DEFAULT 'PENDING',
    risk_tier risk_tier_type NOT NULL DEFAULT 'MEDIUM',

    idempotency_key VARCHAR(128) NOT NULL UNIQUE,

    maker_id UUID NOT NULL,
    maker_subject_type subject_type NOT NULL,
    maker_rationale TEXT,

    checker_id UUID,
    checker_subject_type subject_type,
    checker_comments TEXT,

    required_checker_role TEXT,
    approval_expires_at TIMESTAMPTZ NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    reviewed_at TIMESTAMPTZ,
    executed_at TIMESTAMPTZ,

    execution_claimed_by UUID,
    execution_claimed_at TIMESTAMPTZ,
    execution_error_class TEXT,
    execution_error_summary TEXT,

    final_state_hash TEXT,
    audit_chain_hash TEXT,

    CONSTRAINT chk_no_self_approval CHECK (
        checker_id IS NULL OR maker_id <> checker_id
    ),

    CONSTRAINT chk_checker_required_for_approved CHECK (
        status NOT IN ('APPROVED', 'PROCESSING', 'COMPLETED')
        OR checker_id IS NOT NULL
    )
);

CREATE INDEX idx_approval_pending_list
ON approval_requests (tenant_id, risk_tier, created_at)
WHERE status = 'PENDING';

CREATE INDEX idx_approval_status
ON approval_requests (tenant_id, status, created_at);

CREATE INDEX idx_approval_idempotency_lookup
ON approval_requests (idempotency_key);

CREATE INDEX idx_approval_payload_hash
ON approval_requests (request_payload_hash);

CREATE TABLE approval_audit_events (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    approval_request_id UUID NOT NULL REFERENCES approval_requests(id),
    event_type TEXT NOT NULL,
    actor_id UUID,
    actor_subject_type subject_type,
    event_payload JSONB NOT NULL DEFAULT '{}'::jsonb,
    previous_event_hash TEXT,
    event_hash TEXT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_approval_audit_request
ON approval_audit_events (approval_request_id, created_at);
```

The execution lifecycle of this queue-based model enforces ten strict state transitions:

| Source State | Target State | Triggering Mechanism | System Action & Side Effects | Transactional Invariants |
| :---- | :---- | :---- | :---- | :---- |
| **None** | **PENDING** | Maker/agent invokes protected API operation. | Gateway intercepts operation, serializes payload, computes payload hash, assigns idempotency key, inserts approval request. | Business tables remain unchanged; request payload is quarantined in approval ledger. |
| **PENDING** | **APPROVED** | Authorized checker approves before expiry. | System validates checker role, checker identity, payload hash, policy version, and no-self-approval rule. | `checker_id != maker_id`; approval is bound to exact payload hash. |
| **PENDING** | **REJECTED** | Checker rejects with rationale. | Status changes to rejected; rejection event is appended to audit trail. | No mutation occurs; payload remains preserved for audit. |
| **PENDING** | **CANCELLED** | Maker recalls request before approval. | Status changes to cancelled; active reviewer queue item is removed. | Only original maker or authorized supervisor may cancel. |
| **PENDING** | **EXPIRED** | Approval window elapses. | Request becomes inactive and cannot be executed. | Expired approvals require fresh request and payload hash. |
| **APPROVED** | **PROCESSING** | Execution worker claims row. | Worker obtains row lock, revalidates payload hash, policy version, approval freshness, and idempotency key. | Only one worker may claim; approval must still match current payload. |
| **PROCESSING** | **COMPLETED** | Execution succeeds and post-action verification passes. | Business mutation is committed; final state hash and audit event are recorded. | Completion requires verified post-state, not just tool success. |
| **PROCESSING** | **FAILED** | Execution fails before confirmed side effect. | Failure class and summary are recorded; request exits active execution. | System must not claim completion. |
| **PROCESSING** | **REVIEW_REQUIRED** | Action state is unknown, partial, or reconciliation fails. | Execution pauses; action ledger and evidence are routed to human review. | Unknown state remains unknown until reconciled. |
| **FAILED** | **PENDING** | Authorized operator resubmits corrected payload. | New request or new version is created with new payload hash. | Prior failed request remains immutable. |

By organizing mutations through this centralized ledger, the architecture ensures that no single probabilistic agent or compromised user can unilaterally execute a state change in production, establishing a clean, auditable operational checkpoint.

## Cognitive Forcing Functions and Review Interface Design

To counteract the checklist problem and prevent reviewers from falling into an "autopilot trance" when auditing agentic plans, interfaces must implement plan-focused Cognitive Forcing Functions (CFFs).  
In knowledge work settings, providing a structured plan of proposed agent actions before generating an output is a common design pattern. However, these plans are themselves model-generated and prone to silent failures, instruction loss, and semantic drift.  
Recent human-computer interaction (HCI) research has evaluated how different CFF designs influence error detection and overreliance on automated plans:

* **Assumptions CFF (Argument Analysis):** Forces the reviewer to evaluate the core premises behind the plan's logic. The interface presents targeted questions, such as: "What is this plan taking for granted regarding the vendor's registration status?".  
* **WhatIf CFF (Hypothesis Testing):** Forces the reviewer to reason through hypothetical modifications to the environment or inputs. The interface prompts: "How does the estimated processing fee change if the currency shifts to USD?".  
* **Both / Stacked CFF:** Combines both interventions, displaying the Assumptions evaluation followed immediately by the WhatIf scenario form.

```text
CFF EFFECTIVENESS PATTERN

Observed pattern from plan-review experiments:

Assumptions CFF
  - lower overreliance
  - better error detection
  - often rated as less pleasant

WhatIf CFF
  - higher subjective helpfulness
  - weaker error-detection performance

Stacked CFFs
  - more friction
  - higher mental demand
  - no guaranteed additive benefit

Design implication:
  use targeted cognitive forcing at high-risk decision points;
  do not stack friction everywhere just because the interface owns a clipboard.
```

The experimental findings reveal a significant mismatch between subjective user preference and objective decision accuracy:

* **Objective Accuracy:** The **Assumptions CFF is the most effective intervention**, reducing the overreliance rate (the likelihood of a reviewer blindly accepting an incorrect plan) to **22%**. The WhatIf CFF is substantially less effective, showing a **42%** overreliance rate. Furthermore, the Assumptions CFF achieves this error-reduction without increasing the global cognitive load (measured via NASA-TLX indices).  
* **Subjective Preference:** Reviewers consistently rate the WhatIf CFF as more helpful, engaging, and satisfying, despite performing significantly worse under its influence.  
* **The Saturation Penalty:** Stacking multiple CFFs (Both) provides zero added accuracy benefit. Instead, it dramatically increases mental demand, causes alert fatigue, and prompts cognitive offloading where reviewers begin to blindly copy-paste outputs to bypass the interface friction.

The effectiveness of these interventions is modulated by user traits, specifically the Need for Cognition (NFC). High-NFC operators (individuals who naturally enjoy complex cognitive tasks) experience significant performance gains under CFFs. Low-NFC operators show minimal improvement and higher frustration, indicating that system-wide deployment must calibrate the intensity of cognitive friction to prevent workflow abandonment.  
To design an optimal, high-assurance review screen, architects combine plan-focused Assumptions CFFs with a digital adaptation of the industrial *Shisa Kanko* (Point and Call) protocol.

```text
HIGH-IMPACT REVIEW INTERFACE

+----------------------------------------------------------+
| Review Task: Validate extracted financial field          |
+----------------------------------------------------------+
| Source Evidence                                          
|  document: Q4_operating_report.pdf                       
|  page: 14                                                
|  highlighted region: machinery margin table              
|                                                          
|  [ Rendered crop / source excerpt shown here ]           
+----------------------------------------------------------+
| Proposed System Interpretation                           
|  extracted_value: 14.2%                                  
|  field_name: machinery_operating_margin                  
|  confidence: medium                                      
|  policy_check: requires human verification               
+----------------------------------------------------------+
| Cognitive Forcing Prompt                                 
|  Which assumption must be true for this value to be used?
|                                                          
|  [ ] The value refers to gross revenue.                  
|  [ ] The value refers to company-wide operating margin.  
|  [x] The value refers to the machinery segment.          
|                                                          
|  Reviewer note required for override or uncertainty.     
+----------------------------------------------------------+
| Action Controls                                          
|  [Reject] [Request More Evidence] [Approve Verified Value]
|                                                          
|  Approve button remains disabled until evidence viewed,   
|  prompt answered, and required note supplied if needed.   
+----------------------------------------------------------+
```

The interface should enforce targeted physical and cognitive engagement before unlocking high-impact action controls. The goal is not to annoy reviewers into enlightenment—magnificent though that product strategy would be—but to break automatic approval patterns at the exact points where mistakes are costly.

1. **Evidence Focus:** The reviewer should see the source evidence adjacent to the proposed value, action, or recommendation. For document tasks this may be a visual crop, table region, citation span, or source excerpt. For non-document tasks it may be a database diff, transaction preview, policy check, or tool-state readback.

2. **Active Verification:** The reviewer should perform a small task that demonstrates inspection: selecting the governing assumption, comparing proposed and source values, typing a key figure, explaining an override, or marking uncertainty. These cognitive forcing functions should be reserved for high-impact decision points so they do not become background noise.

3. **Unlock Conditions:** Approval controls should remain disabled until required evidence has been viewed, required checks have been completed, and any uncertainty or override rationale has been recorded.

4. **Friction Calibration:** The system should vary review friction by risk tier, reviewer expertise, prior error patterns, task novelty, and queue pressure. More friction is not automatically more safety.

## Escalation Packaging and Queue Capacity Planning

When an active SARC reference monitor triggers an escalation, the system halts the autonomous agent and invokes the Escalation Router to compile a standardized Escalation Package. Human review must be designed as a first-class, stateful model route, ensuring the human operator receives complete contextual evidence without requiring the end user to repeat their request.  
The Escalation Package must contain the following structural properties:

```text
ESCALATION PACKAGE

+----------------------------------------------------------+
| Identity and Scope                                       
|  tenant_id, subject_id, role/scope metadata,             
|  approval context, risk tier                             
+----------------------------------------------------------+
| User Goal and Current Task State                         
|  concise goal summary, active constraints,               
|  pending/failed/completed steps                          
+----------------------------------------------------------+
| Minimum Necessary Conversation Context                   
|  redacted excerpts, relevant turns, unresolved questions 
+----------------------------------------------------------+
| Evidence Packet                                          
|  source IDs, citations, document regions, database diffs,
|  tool observations, confidence/verification status       
+----------------------------------------------------------+
| Action Ledger                                            
|  proposed actions, executed actions, pending actions,    
|  idempotency keys, post-action verification state        
+----------------------------------------------------------+
| Failure / Escalation Reason                              
|  redacted error class, component ID, request ID,         
|  policy trigger, diagnostic summary                      
+----------------------------------------------------------+
| Reviewer Controls                                        
|  approve, reject, request evidence, modify draft,        
|  escalate further, or mark unknown                       
+----------------------------------------------------------+
```

The Escalation Package must contain enough context for the reviewer to continue the task without forcing the user to restart, but it must not dump uncontrolled raw session data into a helpdesk queue. Escalation is a privileged data-transfer boundary.

Package assembly should follow these rules:

| Package Element | Include | Avoid |
| :--- | :--- | :--- |
| **Identity and Scope** | Tenant ID, subject ID, role/scope metadata, approval context. | Raw session JWTs, OAuth tokens, API keys. |
| **Conversation Context** | Minimum necessary redacted excerpts and relevant unresolved turns. | Complete raw chat history by default. |
| **Evidence** | Source IDs, citations, document regions, database diffs, tool observations. | Unscoped documents, unrelated user files, raw vector chunks. |
| **Failure Trace** | Redacted error class, component ID, request ID, diagnostic summary. | Exact stack traces with secrets, internal paths, or credentials. |
| **Action Ledger** | Proposed, completed, pending, failed, and unknown actions. | Flattening unknown action state into success/failure. |
| **Reviewer Controls** | Approve, reject, request more evidence, modify draft, escalate, mark unknown. | One-click approval without evidence inspection. |

Redaction should run before the package enters the reviewer interface. PII, payment data, credentials, secrets, internal tokens, and unrelated tenant data should be masked or excluded according to policy. The reviewer should receive evidence IDs and scoped views, not a firehose of raw context wearing a tiny compliance hat.

To manage these escalation packages without creating operational backlogs or exceeding service-level agreements (SLAs), platform teams apply queueing-theoretic models to review desk capacity planning.  
The human review desk is modeled as an M/M/N (or Erlang-C) queueing network, where escalations arrive according to a Poisson process with rate lambda, and N parallel human checkers process requests with an exponential service rate of mu.

```text
HUMAN REVIEW QUEUE CAPACITY MODEL

Escalation arrivals
  rate = lambda
        |
        v
+-------------------+
| Review Queue      |
| priority classes  |
| SLA timers        |
| abandonment risk  |
+-------------------+
        |
        v
+-------------------+     +-------------------+     +-------------------+
| Checker 1         |     | Checker 2         | ... | Checker N         |
| service rate mu   |     | service rate mu   |     | service rate mu   |
+-------------------+     +-------------------+     +-------------------+
        |
        v
Reviewed outcome:
  approve | reject | request evidence | escalate | mark unknown
```

The probability that an arriving escalation must wait in the queue (`P_C`) is calculated via the Erlang-C formula:

```text
P_C(N, u) = ((u^N / N!) * (N / (N - u))) / (Sum_{k=0}^{N-1} (u^k / k!) + (u^N / N!) * (N / (N - u)))
```

where `u = lambda / mu` represents the offered load, and stability requires `u < N`. The expected waiting time in the queue (`W_q`) is then defined as:

```text
W_q = P_C(N, u) / (N * mu - lambda)
```

The Erlang-C model is useful as a planning approximation, but it assumes stationary arrivals, independent service times, and exponential service distributions. Human review often violates those assumptions: cases vary in difficulty, reviewers specialize, escalations cluster during incidents, and rework can re-enter the queue. Capacity planning should therefore combine queueing formulas with observed arrival distributions, service-time histograms, priority classes, abandonment rates, and incident surge tests.

The **Safe Operating Throughput (SOT)** is the maximum sustained escalation arrival rate `lambda_max` at which the system can maintain its latency SLO (`W_q <= SLO_delay`) under realistic production conditions. Utilizing Little's Law, the expected queue length (`L_q`) is mapped directly to this arrival rate:

```text
L_q = lambda * W_q
```

A crucial capacity trap arises when designing automated "LLM judges" or screening classifiers to filter escalations before they reach human checkers.

```text
AUTOMATED JUDGE REWORK TRAP

[ Arriving Cases ]
        |
        v
[ Automated Triage / LLM Judge ]
        |
        +--> pass to normal workflow
        |       risk: false accept
        |
        +--> send to human review
        |       risk: false escalation
        |
        +--> reject / request rework
                |
                v
        [ Rework or Regeneration ]
                |
                +--> returns to triage
                     increasing effective arrival rate

If false rejects or low-quality rework are common,
the triage system increases total workload instead of reducing it.
```

Modeling the workflow as a reentrant queue reveals that while the screening judge is intended to amplify human capacity, false rejections generate an internal feedback loop (rework). Let r represent the probability that the judge incorrectly rejects a valid output, forcing a manual rebuild or re-generation. The effective arrival rate at the human review station scales non-linearly (for `0 <= r < 1`):

```text
lambda_e = lambda / (1 - r)
```

When human reviewers are stretched thin, this rework cycle creates a congestion collapse. The feedback loop of false rejections crowds out the capacity to handle new arriving tasks, trapping the system in a saturated state even if the overall arrival volume remains below the nominal staffing limit.

## Just-in-Time Access and Break-Glass Procedures

In high-assurance enterprise software, model-driven agents and system operators must never operate with permanent, high-privilege credentials. Standardizing on standing administrative privileges is a primary delivery vector for privilege escalation and malicious tool manipulation. The system must enforce **Just-in-Time (JIT) access**, where roles are eligible but unassigned by default. When a task or emergency arises, the actor requests temporary elevation, assumes the credential for a strictly bounded session duration, and is automatically de-provisioned upon expiration.  
To ensure JIT access remains resilient during critical production incidents—where standard, multi-stage approval pathways are unavailable—the system implements a programmatic **Break-Glass Procedure**. Break-glass accounts bypass conventional approval manager loops to grant instant, pre-authorized elevation, but are constrained by strict physical and cryptographic guardrails to prevent abuse.

```text
BREAK-GLASS ACCESS FLOW

[ Emergency Condition ]
  production outage, safety incident, security containment
        |
        v
[ Break-Glass Request ]
  actor identity
  incident ID
  requested scope
  justification
  maximum TTL
        |
        v
[ Emergency Access Broker ]
  verifies eligibility
  checks incident state
  records justification
  notifies SecOps / incident commander
        |
        +--> denied
        |       log denial and route to normal access process
        |
        v
[ Scoped Temporary Credential ]
  least privilege
  short TTL
  session recording
  command / API audit
        |
        v
[ Isolated Administrative Session ]
  monitored shell or console
  restricted network and resource scope
  no standing credential exposure
        |
        v
[ Expiry / Revocation ]
  token revoked
  session closed
  evidence sealed
        |
        v
[ Post-Incident Review ]
  reconcile actions
  inspect logs
  approve exceptions
  rotate credentials if needed
```

The security requirements and operational parameters for break-glass governance are defined below:

| Guardrail Dimension | Technical Implementation Standard | Enforcement Mechanism | Operational Target | Incident Trigger Condition |
| :---- | :---- | :---- | :---- | :---- |
| **Credential Vaulting** | Store privileged credentials in KMS/Vault/HSM-backed systems; never in prompts, repos, or runtime configs. | Credential broker mints scoped temporary credentials. | No standing admin keys in active application environments. | Request for privileged access outside normal approval path. |
| **Eligibility and Scope** | Predefine who may request emergency access and which scopes are allowed. | Access broker checks role, incident ID, and requested resource scope. | Break-glass is emergency-scoped, not general admin access. | Declared incident or approved emergency condition. |
| **Immediate Alerting** | Notify SecOps, incident commander, and audit channel on every invocation. | SIEM/PagerDuty/incident-system integration. | Alert emitted at session start and close. | Any break-glass session creation. |
| **Session Recording** | Capture commands/API calls, outputs, timestamps, and target resources. | Monitored shell, proxy, bastion, or admin gateway. | Reviewable session transcript for privileged actions. | Administrative command/API call. |
| **Session TTL Limit** | Short-lived STS/OAuth/session token with hard expiry. | Broker-enforced token expiry and revocation. | TTL defined by emergency policy, commonly minutes not hours. | Expiry timer or incident commander revocation. |
| **Least Privilege** | Scope credential to resource, action class, and incident purpose. | Policy engine and credential broker. | No broad standing administrative session by default. | Request exceeds emergency scope. |
| **Post-Incident Reconciliation** | Mandatory review of actions, side effects, and residual access. | Audit queue with security/compliance signoff. | Review completed within policy-defined incident window. | Session closure or incident resolution. |

Break-glass execution should use the strongest isolation practical for the operational environment: a monitored bastion, privileged access gateway, isolated administrative console, hardened container, or microVM. The key properties are scoped credentials, short TTL, recording, immediate alerting, revocation, and post-incident reconciliation. No design should claim “zero persistent credentials” unless the credential lifecycle, logs, caches, shells, and downstream systems have all been verified against that claim.

## Cryptographic Audit Trails and Distributed Ledger Consistency

To meet compliance-grade standards in highly regulated environments, the system must generate audit trails that are inherently tamper-evident and resistant to administrator-level manipulation.  
The active-governance engine can implement tamper-evident audit records using an append-only event log and cryptographic hash chain. Each event should contain the decision-relevant artifacts needed to reconstruct what happened: user intent summary, policy checks, SARC validation results, tool calls, approval records, evidence references, payload hashes, reviewer decisions, and post-action verification state.

The audit log should not store private chain-of-thought, raw hidden reasoning, raw credentials, or unnecessary personal data. If a model produces a user-visible rationale or structured decision artifact, that artifact may be logged. Hidden reasoning should not be treated as an audit primitive.

```text
TAMPER-EVIDENT AUDIT HASH CHAIN

Event N-1
  payload_hash: H(payload_N-1)
  previous_hash: H(event_N-2)
  event_hash: H(payload_hash || previous_hash || metadata)

        |
        v

Event N
  payload_hash: H(payload_N)
  previous_hash: H(event_N-1)
  event_hash: H(payload_hash || previous_hash || metadata)
```

The cryptographic coupling of events is defined as:

```text
event_hash_n = SHA256(payload_hash_n || event_hash_(n-1) || metadata_n)
```

Because each event incorporates the hash of its predecessor, later alteration of an approval amount, timestamp, payload hash, or reviewer decision breaks the chain. Hash chains are tamper-evident, not magically tamper-proof; high-assurance systems should protect signing keys, restrict audit-write permissions, replicate logs, and optionally anchor checkpoints externally.  

To verify the legal identity and intent of both makers and checkers, approval records are bound to digital signatures utilizing RS256 with X.509 certificates. When a checker approves a pending transaction:

1. The client browser hashes the standardized JSONB approval block.  
2. The reviewer authorizes their local HSM or secure browser token to sign the hash using their private key.  
3. The signature is appended to the `reviewed_requests` log alongside the public certificate.  
4. The API gateway verifies the certificate chain against the trusted Certification Authority (CA) root, proving that a specific, authorized individual executed the transaction.

To reduce synchronization anomalies across operational records, vector indexes, caches, and audit logs, high-assurance systems should define an explicit consistency model. Some state must be strongly consistent: approvals, execution ledgers, identity, authorization, and source-of-record mutations. Other state may be derived or eventually consistent: embeddings, semantic caches, search indexes, and reviewer convenience views.

```text
HIGH-ASSURANCE GOVERNANCE DATA LAYER

[ Source-of-Record Database ]
  approvals
  action ledger
  identity / tenant scope
  policy version
  transaction state
        |
        +--> append-only audit log
        |      tamper-evident event chain
        |
        +--> derived retrieval/index layer
        |      embeddings, vector index, search cache
        |
        +--> semantic / response cache
        |      scoped by tenant, user, policy, source version
        |
        +--> reviewer workspace
               redacted package views and evidence links
```

The source-of-record database should own the authoritative state transitions. Vector indexes and caches should be treated as derived artifacts that can be rebuilt from canonical records. A failure in an index, cache, or reviewer view should not corrupt the approval ledger or action state. When a high-impact action spans multiple systems, the platform should use sagas, idempotency keys, post-action verification, compensation procedures, and explicit unknown-state handling rather than assuming every component can participate in a single atomic transaction.

## Cross-Canon Handoff Map

High-impact workflow design provides the governance, review, approval, escalation, break-glass, and audit patterns used when autonomous execution becomes risky. It connects deeply to action verification, tool contracts, UX resilience, boundary defense, telemetry, audit, and incident response.

| Target Report ID | Target Domain | Handoff | Integration Rule |
| :---- | :---- | :---- | :---- |
| **AI-ENG-B** | Context and State Governance | Continuity state, approval context, memory eligibility. | High-impact approvals must preserve active constraints and scoped state. |
| **AI-ENG-D** | Corpus Engineering | Source authority and evidence provenance. | Reviewer evidence must retain source lineage and authority metadata. |
| **AI-ENG-E** | Retrieval Pipeline | Evidence retrieval and citation packets. | Review packages should include authorized evidence, not raw unscoped corpus dumps. |
| **AI-ENG-F** | Freshness and Conflict Detection | Currentness and conflict status. | Human reviewers must see stale/conflicting evidence flags. |
| **AI-ENG-M** | Agentic Orchestration | Loop halt, escalation router, autonomy boundaries. | Agents must pause when SARC constraints trigger review. |
| **AI-ENG-N** | Tool Contracts | Tool schema, idempotency, scoped credentials. | High-impact tool actions require pre-action gates and post-action verification. |
| **AI-ENG-O** | Action Verification | Unknown state, reconciliation, compensation. | Review workflows must not flatten unknown action state into success. |
| **AI-ENG-P** | Multimodal Understanding | Visual/document evidence packages. | Document or image evidence must be coordinate/source grounded where relevant. |
| **AI-ENG-Q** | Voice Interaction | Voice confirmation and fallback. | High-impact voice actions require reliable confirmation or alternate channel. |
| **AI-ENG-R** | UI Agents | UI handoff and automation pause. | High-impact UI automation must stop on uncertainty and transfer state. |
| **AI-ENG-S** | Production Pathologies | False success, malformed output, runaway repair. | Human oversight must catch system failure modes before action commit. |
| **AI-ENG-T** | Boundary Defense | Tenant isolation, prompt injection, data leakage. | Review packages must preserve boundary labels and avoid leaking secrets. |
| **AI-ENG-U** | Supply Chain Security | Tool/server/parser trust. | Human review cannot approve actions through untrusted execution substrates. |
| **AI-ENG-V** | Resource Abuse | Review queue capacity and escalation budgets. | Human review is a scarce resource with admission control and SLOs. |
| **AI-ENG-W** | UX Resilience | Degraded mode, partial answer, graceful error. | High-impact workflows need user-visible pending, blocked, review, and unknown states. |
| **AI-ENG-X** | User Trust and Transparency | Trust calibration and contestability. | Users need clear status, evidence, override paths, and right-to-contest flows. |
| **AI-ENG-Z** | Telemetry and Metrics | Review, approval, escalation, and break-glass events. | Every high-impact transition must emit structured, redacted telemetry. |
| **AI-ENG-AA** | Evaluations | HITL, CFF, approval, and escalation tests. | Release gates should test reviewer overreliance and unsafe approval paths. |
| **AI-ENG-AB** | Audit and Replay | Approval ledger, evidence packet, event hash chain. | High-impact decisions must be replayable from durable artifacts. |
| **AI-ENG-AC** | Incident Response | Break-glass and emergency review. | Emergency access requires containment, revocation, and post-incident review. |
| **AI-ENG-AD** | Governance and Accountability | Policy ownership, authority, review accountability. | Governance defines who may approve, override, contest, and audit high-impact actions. |
| **AI-ENG-AJ** | Reference Architecture | Approval ledger, SARC gates, reviewer queue, break-glass gateway. | Reference systems should include active-governance controls by default. |

## Durable Principles of High-Impact Workflow Design

1. **Human-in-the-Loop Is Not a Checkbox**  
   Human oversight must be an active control system with evidence, authority, friction, accountability, and intervention power.

2. **Self-Reported Confidence Cannot Be the Approval Gate**  
   Agents have incentives to appear more capable when autonomy is rewarded. Approval gates need independent validation, not model self-confidence theater.

3. **High-Impact Actions Need Pre-Action Gates**  
   Authorization, tenant scope, risk tier, budget, consent, and approval requirements must be checked before tool execution.

4. **Unknown Action State Must Stay Unknown**  
   Pending, partial, failed, and unreconciled states must remain visible until verified. Conversational smoothing is not governance.

5. **Maker and Checker Must Be Separated**  
   The actor proposing or preparing a high-impact action should not be the same actor approving final execution.

6. **Review Interfaces Must Fight Automation Bias**  
   Review screens should force attention to evidence, assumptions, deltas, and consequences—not merely ask reviewers to admire an AI-generated paragraph and click “Approve.”

7. **Escalation Packages Must Be Minimal and Scoped**  
   Reviewers need enough context to decide, not a raw dump of every prompt, secret, trace, and unrelated document the system has ever touched.

8. **Human Review Has Capacity Limits**  
   Escalation queues require SLOs, staffing models, triage, rework tracking, and saturation behavior. A review queue can fail just like a database.

9. **Break-Glass Is Emergency-Scoped, Not Approval-Free**  
   Emergency access must be preauthorized, short-lived, monitored, recorded, and reconciled after the incident.

10. **Audit Trails Should Be Tamper-Evident and Privacy-Aware**  
   Logs should preserve decision artifacts, evidence, policy checks, approvals, and tool traces—not raw hidden reasoning or unnecessary personal data.

11. **Derived Systems Are Not Sources of Record**  
   Vector indexes, caches, and reviewer views may support decisions, but approval ledgers and action state must remain tied to authoritative records.

12. **Governance Must Compile into Runtime Controls**  
   Policies matter only when they become enforceable gates, monitors, ledgers, review queues, revocation paths, and replayable evidence.

## Primary Anchor Bibliography

- Parasuraman, R., & Riley, V. (1997). *Humans and Automation: Use, Misuse, Disuse, Abuse*. Human Factors, 39(2), 230–253.
- Goddard, K., Roudsari, A., & Wyatt, J. C. (2012). *Automation Bias: A Systematic Review of Frequency, Effect Mediators, and Mitigators*. Journal of the American Medical Informatics Association (JAMIA), 19(1), 121–127.
- Harchol-Balter, M. (2013). *Performance Modeling and Design of Computer Systems: Queueing Theory in Action*. Cambridge University Press.
- Yom-Tov, G. B., & Mandelbaum, A. (2014). *Erlang-R: A Time-Varying Queue with Reentrant Customers, in Support of Healthcare Staffing*. Manufacturing & Service Operations Management, 16(2), 283–299.
- Buçinca, Z., Malaya, M. B., & Gajos, K. Z. (2021). *To Trust or to Think: Cognitive Forcing Functions Can Reduce Overreliance on AI in AI-Assisted Decision-Making*. Proceedings of the ACM on Human-Computer Interaction, 5(CSCW1), 1–21.
- Green, B. (2022). *The Flaws of Policies Requiring Human Oversight of Government Algorithms*. Computer Law & Security Review, 45, 105681.
- National Institute of Standards and Technology (NIST). (2023). *Artificial Intelligence Risk Management Framework (AI RMF 1.0)*. NIST AI 100-1. https://doi.org/10.6028/NIST.AI.100-1
- International Organization for Standardization (ISO). (2023). *ISO/IEC 42001:2023 — Information Technology — Artificial Intelligence — Management System*. https://www.iso.org/standard/81230.html
- European Parliament and Council of the European Union. (2024). *Regulation (EU) 2024/1689 (Artificial Intelligence Act), Article 14: Human Oversight*. Official Journal of the European Union. https://eur-lex.europa.eu/eli/reg/2024/1689/oj
- Ghosh, A., Sarkar, A., Lindley, S., & Poelitz, C. (2026). *An Experimental Comparison of Cognitive Forcing Functions for Execution Plans in AI-Assisted Writing: Effects on Trust, Overreliance, and Perceived Critical Thinking*. arXiv:2601.18033. https://arxiv.org/abs/2601.18033
- Rosbach, E., Ammeling, J., Ganz, J., Bertram, C. A., Conrad, T., Riener, A., & Aubreville, M. (2026). *Stuck on Suggestions: Automation Bias, the Anchoring Effect, and the Factors That Shape Them in Computational Pathology*. Machine Learning for Biomedical Imaging (MELBA), 2026:007. https://arxiv.org/abs/2603.11821
- Besanson, G. (2026). *SARC: A Governance-by-Architecture Framework for Agentic AI Systems*. arXiv:2605.07728. https://arxiv.org/abs/2605.07728
- Lovén, L., Do, N., Mehmood, H., Sah, D. K., & Tarkoma, S. (2026). *The Behavioral Credibility Trilemma: When Calibrated Autonomy Becomes Impossible*. arXiv:2605.25739. https://arxiv.org/abs/2605.25739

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
