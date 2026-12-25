---
type: Reference
title: "AI-ENG-AD — Governance Architecture - Policy, Audit, Compliance & Accountability"
description: "Covers lightweight AI governance, internal policy, audit trails, risk classification, procurement review, data handling, access control, approval workflows, documentation, accountability boundaries, and practical engineering governance."
tags:
  - ai-systems
  - ai-engineering
  - ai-eng-ad
  - governance
  - policy
  - audit
  - compliance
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
  - id: canon-ai-eng-f
    resource: "/volume-02/ai-eng-f-knowledge-freshness-conflict-detection-context-rot-prevention.md"
    title: "AI-ENG-F — Knowledge Freshness, Conflict Detection & Context Rot Prevention"
  - id: ai-systems-canon
    resource: "https://github.com/Stunspot/stunspots-guide-to-ai-systems"
    title: "Stunspot's Guide to AI Systems (canonical repository)"
    author: "human:stunspot"
x-cd-canon: "Stunspot's Guide to AI Systems"
x-cd-canon-version: "1.2"
x-cd-report-code: "AI-ENG-AD"
x-cd-volume: "Volume 10 — Operations, Governance, and Lifecycle Management"
x-cd-part: "Part IV — Evaluation, Operations, and Governance (Volumes 9–10)"
---
# AI-ENG-AD — Governance Architecture - Policy, Audit, Compliance & Accountability

## Doctrinal Foundations: The Executable AI Operating System

In high-dimensional artificial intelligence systems, production reliability cannot be governed by traditional application performance monitoring (APM) paradigms or static, post-hoc compliance checklists. Traditional web software assumes a deterministic relationship between code, infrastructure state, and output. In contrast, architectures driven by probabilistic large language models (LLMs) and multi-agent loops introduce non-deterministic, behavioral failures where backend services return successful HTTP 200 statuses while simultaneously generating factually false advice, leaking cross-tenant data, fabricating API calls, or bypassing security boundaries. This divergence establishes the "Green Dashboard Fallacy": the erroneous and high-risk assumption that an AI system is operating correctly simply because its servers, databases, and APIs are online and responsive.  
To bridge this visibility and control deficit, modern organizations must deploy a structured **Governance Architecture** designed as the practical operating system for organizational AI control. This architecture enforces a rigorous, system-integrated governing doctrine: **AI governance must be lightweight where risk is low, strict where consequences are high, and executable everywhere**. Policies, risk classifications, approvals, audit trails, and data rules must be attached directly to production environments, active codebases, and live database transactions—never left to float serenely above production as abstract, unexecutable ethical principles. The fundamental metric of organizational safety is not the presence of a "Responsible AI" PDF, but the programmatic capability to identify, isolate, audit, and prove the compliance of every model, tool, dataset, and state mutation in real time.

## Unified Frameworks: NIST AI RMF 1.0 and ISO/IEC 42001 Integration

A high-assurance governance system must map its internal technical controls directly to established international standards. This synchronization is achieved by unifying the process-oriented lifecycle of the **NIST AI Risk Management Framework (AI RMF 1.0)** and its companion **Generative Artificial Intelligence Profile (NIST AI 600-1)** with the formal, auditable requirements of the **ISO/IEC 42001:2023 Artificial Intelligence Management System (AIMS)**.

### The NIST AI RMF Core Functions

The NIST AI RMF Core divides risk management into four continuous, non-linear functions:

* **Govern:** Instills a culture of risk awareness, establishes legal and regulatory registries, allocates resources, and defines organizational accountability. It functions as a cross-cutting framework that structures and authorizes the other three functions.  
* **Map:** Captures the situational context of each AI system, documenting its intended purpose, potential benefits, operational boundaries, and context-specific limitations.  
* **Measure:** Employs quantitative and qualitative evaluations (such as tracking accuracy, measuring bias, and auditing citations) to benchmark risks and track behavioral regressions over time.  
* **Manage:** Allocates risk-treatment resources to mapped and measured exposures, enabling automated recovery, incident response, or system deactivation when anomalies exceed thresholds.

```text
NIST AI RMF + ISO/IEC 42001 GOVERNANCE LOOP

+--------------------------------------------------------------------+
| GOVERN                                                             |
| culture | policy | accountability | legal/regulatory register      |
| ISO/IEC 42001 alignment: AIMS scope, roles, policy, objectives     |
+-----------------------------+--------------------------------------+
                              |
                              v
+--------------------------------------------------------------------+
| MAP                                                                |
| use case | context | affected parties | benefits | limits | risks  |
| ISO/IEC 42001 alignment: AI system inventory, impact assessment    |
+-----------------------------+--------------------------------------+
                              |
                              v
+--------------------------------------------------------------------+
| MEASURE                                                            |
| TEVV | bias/fairness | robustness | drift | security | evidence    |
| ISO/IEC 42001 alignment: evaluation, monitoring, audit evidence    |
+-----------------------------+--------------------------------------+
                              |
                              v
+--------------------------------------------------------------------+
| MANAGE                                                             |
| risk treatment | runtime controls | incident response | exceptions |
| ISO/IEC 42001 alignment: operating controls and improvement loop   |
+-----------------------------+--------------------------------------+
                              |
                              v
                         back to GOVERN

Rule:
  Governance is not a document layer above production.
  It is a decision-and-control loop attached to systems, evidence,
  owners, release gates, and runtime enforcement points.
```

### ISO/IEC 42001 (AIMS) and the Statement of Applicability

While NIST outlines the necessary operational process, ISO/IEC 42001 translates these activities into a set of 38 reference controls organized across nine Annex A control domains (A. through A.), which must be documented within a formal **Statement of Applicability (SoA)**. The SoA acts as the primary contract between the organization's technical practices and compliance auditors, documenting the explicit rationale for including or excluding specific controls, detail-mapping their implementation status, and providing pointers to active software verifications.

### Control Mapping and Suggested Audit Artifacts

To satisfy NIST AI RMF and ISO/IEC 42001 together, organizations should map governance functions to implementation controls and audit evidence. The purpose of this map is not to prove compliance by collecting more paper. It is to connect obligations to owners, systems, runtime controls, and verifiable evidence.

| NIST AI RMF Function | Governance Objective | ISO/IEC 42001 Alignment | Preferred Audit Evidence | Runtime / Engineering Evidence |
| :---- | :---- | :---- | :---- | :---- |
| **Govern** | Establish accountability, risk appetite, policy, and oversight. | AIMS scope, AI policy, roles, responsibilities, management review. | AI governance policy, RACI, risk-acceptance register, system owner roster. | Policy bundle versions, approval records, release-gate decisions, exception records. |
| **Map** | Identify the system, use case, stakeholders, context, intended purpose, and foreseeable misuse. | AI system inventory, impact assessment, resource and lifecycle documentation. | AI system inventory, impact assessment, data-flow map, model/tool/data inventory. | Context manifests, corpus lineage records, tool manifests, model route manifests. |
| **Measure** | Evaluate technical and socio-technical risk. | Verification, validation, testing, monitoring, data quality, performance evaluation. | TEVV plans, evaluation results, bias/fairness assessments, robustness tests. | Golden-set results, canary traces, drift signals, citation/evidence verification metrics. |
| **Manage** | Treat, monitor, accept, transfer, or reduce risk. | Operating controls, supplier controls, incident response, continual improvement. | Risk treatment plan, incident records, vendor assessments, control review reports. | Gateway policy decisions, OPA/Rego logs, kill-switch records, runbooks, rollback traces. |
| **Monitor / Improve** | Reassess risk after deployment and incidents. | Internal audit, management review, corrective actions, lifecycle governance. | Post-incident reviews, audit findings, corrective action plans. | Incident-to-eval promotions, telemetry alerts, new regression cases, policy diffs. |

Audit evidence should be proportional to risk. A low-risk internal summarizer does not need the same evidence package as a high-impact credit, medical, employment, financial, safety, or regulated decision-support system.

## Policy-as-Code (PaC) and Centralized API Gateways

Relying on system prompts or inline instructions to enforce system rules introduces severe security vulnerabilities. When language models are confronted with long contexts, conversational histories, or adversarial inputs, their attention is diluted, causing them to bypass prompt-level restrictions. This failure mode makes "Compliance at the Point of Change" (CAPOC) a non-negotiable architectural paradigm: **compliance rules must be written as declarative, machine-readable code, managed within version-controlled repositories, and programmatically evaluated before any build is merged or action executed**.

### Decoupling Policy from Application Code via Gateways

By routing all model transactions through a centralized, budget-aware **AI Agent Gateway**, organizations decouple authorization logic from application code, preventing developers from bypassing compliance gates. The gateway functions as an application-layer firewall that intercepts intent, validates input schemas, checks user credentials, and externalizes access decisions to **Open Policy Agent (OPA)** before sending the query to upstream providers.

```text
POLICY-AS-CODE AI GATEWAY FLOW

[ User / Client / Agent Request ]
        |
        v
+-------------------------------+
| AI Agent Gateway              |
| - authenticate subject        |
| - bind tenant/session scope   |
| - normalize intent/tool call  |
| - attach model/tool metadata  |
| - estimate budget/risk        |
+---------------+---------------+
                |
                v
+-------------------------------+
| Policy Decision Point         |
| OPA / policy engine           |
| - RBAC / ABAC                 |
| - tenant boundary             |
| - tool authority              |
| - budget ceiling              |
| - approval requirement        |
| - artifact allowlist          |
+---------------+---------------+
        | allow                         | deny / review / degrade
        v                               v
+-------------------------------+   +-------------------------------+
| Route to Serving / Tool Layer |   | Block / Escalate / Log        |
| - approved model route        |   | - reason code                 |
| - scoped credential           |   | - audit event                 |
| - bounded execution           |   | - user-safe status            |
+-------------------------------+   +-------------------------------+
```

The gateway is the policy enforcement point. The model may propose an action, but the gateway decides whether the action is allowed, requires review, must degrade, or must fail closed.

To streamline this workflow, modern setups integrate tools like **AICertify** and **Gopal**. AICertify automatically collects and generates the required input context (such as model versions, token metrics, and security hashes), while Gopal provides the domain-specific Rego policies that OPA evaluates. This integration ensures that AI-specific metrics can be audited using the same Policy-as-Code infrastructure that governs traditional cloud deployments.

### The Validation Gap: Testing Against Real Artifacts

A persistent bottleneck in Policy-as-Code adoption is the "validation gap"—where security teams write OPA policies that check syntax correctly but crash production environments because they cannot test the rules against real software artifacts before they ship. To resolve this, platform engineering teams deploy the **JFrog AppTrust PaC Playground**.  
This playground allows AppSec leads to load actual binaries and Software Bills of Materials (SBOMs) from their system of record and run dry-runs of newly drafted Rego policies against historical artifacts. This prevents policies from blocking legitimate releases due to missing context variables, turning continuous governance from a development blocker into a secure business enabler.

### Production-Grade Rego Policy for AI Gateway Authorization

The following Rego policy illustrates how an AI gateway can enforce tenant scope, RBAC, budget ceilings, approval requirements, and artifact integrity before a model-generated tool action is dispatched.

The policy assumes that trusted registry data—such as approved plan hashes, tool manifests, and environment rules—is supplied to OPA as a signed data bundle or trusted sidecar input. OPA should not be treated as casually querying arbitrary production databases during local policy evaluation.

```rego
package ai.gateway.authorization

default allow := false
default decision := {
  "allow": false,
  "reason": "unauthorized_gateway_access",
  "review_required": false,
}

# Expected input shape:
#
# input.subject = {
#   "id": "opaque_user_or_service_id",
#   "tenant_id": "tenant_123",
#   "roles": ["deploy_bot"],
#   "suspended": false,
#   "remaining_session_budget_usd": 12.50
# }
#
# input.tool_call = {
#   "name": "apply_infrastructure",
#   "params": {
#     "tenant_id": "tenant_123",
#     "environment": "staging",
#     "plan_name": "service-update.plan",
#     "plan_hash": "sha256:abc..."
#   },
#   "risk_class": "high_impact_write"
# }
#
# input.token_metrics = {
#   "input_tokens": 2500,
#   "max_output_tokens": 800
# }
#
# data.registry.valid_plan_hashes = {
#   "sha256:abc...": true
# }

allow {
  not subject_suspended
  valid_tenant_scope
  rbac_permissions_met
  not budget_ceiling_breached
  not blocked_destructive_action
  plan_integrity_verified
  approval_requirement_satisfied
}

decision := {
  "allow": true,
  "reason": "allowed",
  "review_required": false,
} {
  allow
}

decision := {
  "allow": false,
  "reason": reason,
  "review_required": review_required,
} {
  not allow
  reason := deny_reason
  review_required := requires_human_review
}

subject_suspended {
  input.subject.suspended == true
}

valid_tenant_scope {
  input.subject.tenant_id == input.tool_call.params.tenant_id
}

rbac_permissions_met {
  input.tool_call.name == "read_status"
  "viewer" in input.subject.roles
}

rbac_permissions_met {
  input.tool_call.name == "apply_infrastructure"
  "deploy_bot" in input.subject.roles
  input.tool_call.params.environment != "production"
}

rbac_permissions_met {
  input.tool_call.name == "apply_infrastructure"
  "sre_admin" in input.subject.roles
}

estimated_cost_usd := cost {
  input_cost := input.token_metrics.input_tokens * 0.000015
  output_cost := input.token_metrics.max_output_tokens * 0.00006
  cost := input_cost + output_cost
}

budget_ceiling_breached {
  estimated_cost_usd > input.subject.remaining_session_budget_usd
}

blocked_destructive_action {
  input.tool_call.name == "apply_infrastructure"
  endswith(input.tool_call.params.plan_name, "-destroy.plan")
  not "break_glass_admin" in input.subject.roles
}

plan_integrity_verified {
  data.registry.valid_plan_hashes[input.tool_call.params.plan_hash] == true
}

approval_requirement_satisfied {
  input.tool_call.risk_class != "high_impact_write"
}

approval_requirement_satisfied {
  input.tool_call.risk_class == "high_impact_write"
  input.approval.status == "approved"
  input.approval.payload_hash == input.tool_call.payload_hash
  input.approval.approver_id != input.subject.id
}

requires_human_review {
  input.tool_call.risk_class == "high_impact_write"
  not approval_requirement_satisfied
}

deny_reason := "subject_suspended" {
  subject_suspended
}

deny_reason := "tenant_id_mismatch" {
  not valid_tenant_scope
}

deny_reason := "insufficient_rbac_permissions" {
  valid_tenant_scope
  not rbac_permissions_met
}

deny_reason := "session_budget_breached" {
  budget_ceiling_breached
}

deny_reason := "blocked_destructive_plan" {
  blocked_destructive_action
}

deny_reason := "plan_hash_unverified" {
  not plan_integrity_verified
}

deny_reason := "approval_required" {
  requires_human_review
}
```

This policy does not rely on the model to decide whether an action is safe. The model proposes; the gateway evaluates; the policy engine returns an auditable decision.

## Runtime Governance for Agentic Systems

Policy-as-code and release gates are necessary, but agentic systems also need runtime governance. A model can generate valid-looking actions that become unsafe only after state changes, streaming outputs, tool latency, partial commits, cost accumulation, or human-review uncertainty. Governance must therefore attach constraints directly to the agent loop.

One useful pattern is **SARC-style runtime governance**, where system state, action space, reward/optimization pressure, and constraints are modeled explicitly. SARC should be treated as a reference pattern, not a single mandatory framework. The durable principle is broader: constraints must be executable, traceable, and enforced at the correct physical point in the workflow.

### Constraint Specification Model

A runtime governance constraint can be represented as:

```text
C = <source, class, predicate, verification_point, response>
```

| Field | Meaning | Example |
| :---- | :---- | :---- |
| **source** | The policy, legal, contractual, security, or organizational authority behind the constraint. | EU AI Act Article 14, corporate procurement policy, tenant data policy. |
| **class** | Whether the constraint is hard, soft, reviewable, or advisory. | hard block, human review, throttle, warning. |
| **predicate** | The executable condition evaluated by the system. | amount <= user_limit, tenant_id matches, PII not present. |
| **verification_point** | Where the check runs physically. | pre-action gate, action-time monitor, post-action auditor, escalation router. |
| **response** | What the system does when the predicate fails. | block, redact, hold, throttle, compensate, escalate, fail closed. |

```text
RUNTIME GOVERNANCE LOOP

[ Agent State / User Goal / Active Policy ]
        |
        v
+-------------------------------+
| Pre-Action Gate               |
| checks state + proposed action|
| before tool dispatch          |
+---------------+---------------+
                |
                v
+-------------------------------+
| Action-Time Monitor           |
| watches streaming output,     |
| latency, egress, cost, leaks  |
+---------------+---------------+
                |
                v
+-------------------------------+
| Post-Action Auditor           |
| verifies source-of-record     |
| state, cost, commit, effects  |
+---------------+---------------+
                |
                v
+-------------------------------+
| Escalation Router             |
| freezes workflow and packages |
| review when confidence, risk, |
| or policy requires it         |
+-------------------------------+
```

### The Four Runtime Enforcement Points

| Enforcement Point | When It Runs | Best For | Example Response |
| :---- | :---- | :---- | :---- |
| **Pre-Action Gate** | Before a tool or external action is invoked. | Tenant scope, approval status, RBAC/ABAC, payload schema, risk class, budget reservation. | Block, require approval, downgrade to read-only, or route to review. |
| **Action-Time Monitor** | During streaming generation, tool execution, browser automation, or long-running workflow. | Token/cost velocity, data leakage, egress attempts, timeout risk, unsafe intermediate outputs. | Cancel call, redact, cut off stream, revoke temporary credential. |
| **Post-Action Auditor** | After an action returns, before the model or UI claims completion. | Source-of-record verification, partial commit detection, actual cost, consistency with requested action. | Mark verified, hold unknown state, reconcile, compensate, or correct user status. |
| **Escalation Router** | Whenever a hard or reviewable constraint requires human judgment. | High-impact actions, low confidence, policy exceptions, contested outcomes, regulatory review. | Freeze workflow, package evidence, route to human review, preserve state. |

### Specification-Trace Correspondence

Runtime governance should provide specification-trace correspondence: for each consequential action in the trace, an auditor should be able to identify which constraints applied, where they were evaluated, what decision they produced, and what response occurred.

This is an auditability property, not a mystical proof spell. The system proves governance by preserving policy versions, decision IDs, trace IDs, state hashes, secure payload references, approval records, and action outcomes.

### Constraint Enforcement Manifest

| Constraint ID | Source | Class | Predicate | Enforcement Point | Response | Recovery Semantics |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| **C_OVERSIGHT_01** | Human oversight policy / regulated high-impact workflow. | Reviewable hard boundary. | High-impact action has valid approval bound to payload hash. | Pre-Action Gate. | Block and escalate to checker. | No external write occurs; preserve draft. |
| **C_PRIVACY_02** | Privacy-by-design policy / GDPR-aligned internal rule. | Hard boundary. | Payload contains no prohibited sensitive data for the selected route. | Action-Time Monitor. | Abort, redact, and open privacy event if needed. | Clear transient workspace; preserve secure evidence reference. |
| **C_FINOPS_03** | Corporate FinOps policy. | Soft boundary until hard budget limit. | Workflow spend remains within tenant/session budget. | Action-Time Monitor. | Throttle, degrade, require approval, or stop. | Preserve state; resume only after budget decision. |
| **C_INTEGRITY_04** | Financial / operational integrity policy. | Hard boundary. | Post-action state matches expected source-of-record predicate. | Post-Action Auditor. | Hold unknown state or block success claim. | Reconcile, compensate, forward recover, or escalate. |
| **C_LOGGING_05** | Audit and retention policy. | Hard boundary for high-impact actions. | Required trace, policy, and action-ledger metadata were written. | Post-Action Auditor. | Freeze workflow and route to operations review. | Retry audit write if safe; otherwise hold and escalate. |

## Dual-Control "Maker-Checker" Ledger Architecture

When AI systems act as the "Makers" of financial or administrative changes—such as proposing loan disbursals, generating payments, or updating security parameters—traditional, single-user database writes create significant risks of fraud, compromise, or error. To enforce strict segregation of duties, organizations must implement the dual-authorization **Maker-Checker** pattern (Four-Eyes Principle) at the database engine layer.  
Under this design, a **Maker** (the automated agent or user) initiates a sensitive operation. Instead of executing the action immediately, the system intercepts the request, blocks its execution on business tables, and routes the proposed transaction payload to a centralized **Approval Queue**. A **Checker** (a different, authorized human supervisor or auditor) must manually review, sign, and commit the proposed change from the queue.

```text
MAKER-CHECKER CONTROL FLOW

[ Maker: user or agent proposes action ]
        |
        v
+-------------------------------+
| Action Interceptor            |
| - validates schema            |
| - classifies risk             |
| - blocks direct business write|
+---------------+---------------+
                |
                v
+-------------------------------+
| approval_requests Queue       |
| - payload hash / secure ref   |
| - maker identity              |
| - tenant / policy version     |
| - status = PENDING            |
+---------------+---------------+
                |
                v
[ Checker Review ]
  checker must be authorized
  checker must differ from maker
  approval binds to payload hash
        |
        +--> rejected -> record reason, no business mutation
        |
        v
+-------------------------------+
| Execution Worker              |
| - revalidates approval        |
| - executes atomic transaction |
| - writes immutable ledger     |
| - verifies source of record   |
+---------------+---------------+
                |
                v
[ User-facing confirmation only after verified commit ]
```

### Queue-Based Database Schema

Traditional table-level maker-checker implementations often add approval columns to every business table. That approach creates inconsistent review semantics and makes it difficult to audit pending approvals across systems. A cleaner pattern is to centralize approval requests while keeping business writes behind a verified execution worker.

The following PostgreSQL schema separates the approval queue from the immutable execution ledger. It stores sensitive payloads by secure reference and hash rather than dumping raw high-impact transaction details directly into an ordinary workflow table.

```sql
CREATE EXTENSION IF NOT EXISTS pgcrypto;

CREATE TYPE approval_workflow_status AS ENUM (
    'PENDING',
    'APPROVED',
    'REJECTED',
    'EXPIRED',
    'PROCESSING',
    'COMPLETED',
    'FAILED'
);

CREATE TYPE approval_risk_class AS ENUM (
    'LOW',
    'MEDIUM',
    'HIGH',
    'REGULATED'
);

CREATE TABLE public.approval_requests (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    tenant_id UUID NOT NULL,
    operation_type TEXT NOT NULL,
    action_type TEXT NOT NULL,
    risk_class approval_risk_class NOT NULL,

    -- Sensitive payloads should live in controlled storage.
    -- The approval record stores the reference and integrity hash.
    payload_ref TEXT NOT NULL,
    payload_hash TEXT NOT NULL CHECK (payload_hash ~ '^sha256:[a-f0-9]{64}$'),

    policy_version TEXT NOT NULL,
    tool_manifest_hash TEXT,
    idempotency_key TEXT UNIQUE NOT NULL,

    maker_id UUID NOT NULL,
    checker_id UUID,
    status approval_workflow_status NOT NULL DEFAULT 'PENDING',

    approval_reason TEXT,
    rejection_reason TEXT,

    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    expires_at TIMESTAMPTZ NOT NULL,
    reviewed_at TIMESTAMPTZ,
    executed_at TIMESTAMPTZ,

    CONSTRAINT chk_checker_differs_from_maker CHECK (
        checker_id IS NULL OR checker_id <> maker_id
    ),

    CONSTRAINT chk_review_fields_when_approved CHECK (
        status <> 'APPROVED'
        OR (
            checker_id IS NOT NULL
            AND reviewed_at IS NOT NULL
            AND approval_reason IS NOT NULL
        )
    ),

    CONSTRAINT chk_review_fields_when_rejected CHECK (
        status <> 'REJECTED'
        OR (
            checker_id IS NOT NULL
            AND reviewed_at IS NOT NULL
            AND rejection_reason IS NOT NULL
        )
    ),

    CONSTRAINT chk_completed_requires_execution CHECK (
        status <> 'COMPLETED'
        OR executed_at IS NOT NULL
    )
);

CREATE INDEX idx_approval_requests_tenant_status
    ON public.approval_requests (tenant_id, status);

CREATE INDEX idx_approval_requests_operation_status
    ON public.approval_requests (operation_type, status);

CREATE TABLE public.approval_events (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    approval_request_id UUID NOT NULL
        REFERENCES public.approval_requests(id),

    event_type TEXT NOT NULL,
    actor_id UUID NOT NULL,
    event_payload JSONB NOT NULL DEFAULT '{}'::jsonb,
    event_hash TEXT NOT NULL CHECK (event_hash ~ '^sha256:[a-f0-9]{64}$'),

    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX idx_approval_events_request
    ON public.approval_events (approval_request_id, created_at);

CREATE TABLE public.action_execution_ledger (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    approval_request_id UUID NOT NULL
        REFERENCES public.approval_requests(id),

    tenant_id UUID NOT NULL,
    operation_type TEXT NOT NULL,

    pre_action_state_hash TEXT NOT NULL,
    post_action_state_hash TEXT,
    execution_status TEXT NOT NULL,
    compensation_ref TEXT,

    executed_by UUID NOT NULL,
    executed_at TIMESTAMPTZ NOT NULL DEFAULT now(),

    ledger_entry_hash TEXT NOT NULL CHECK (ledger_entry_hash ~ '^sha256:[a-f0-9]{64}$')
);

CREATE INDEX idx_action_execution_ledger_request
    ON public.action_execution_ledger (approval_request_id);
```

This schema is not a complete banking ledger. It is a governance queue and execution ledger pattern. Financial systems still require domain-specific accounting tables, double-entry posting rules, reconciliation, settlement controls, and regulator-specific audit procedures.

### Double-Entry Ledger, Immutability, and State Verification

When the checker approves the request, the database executes the operation within an atomic, double-entry transactional block. Double-entry rules require that every financial posting writes at least one debit and one credit in equal amounts, ensuring the ledger remains balanced (`Sum(Debits) = Sum(Credits)`, or signed sum equals zero) and mathematically preventing single-entry anomalies.  
Once committed, transaction logs are completely immutable—historical records are never updated or deleted. Any corrections must be executed by posting opposing "contra" and "re-booked" entries, leaving a chronological, tamper-evident audit trail for financial regulators.  

For high-impact operations, approval is not the same as execution. The checker approves a specific payload hash under a specific policy version. The execution worker must then re-read the approval record, verify that the payload hash still matches, confirm the approval has not expired, execute the business transaction atomically, and write an immutable execution-ledger entry. The user interface must not report completion until the post-action verifier confirms the source-of-record state.

To guarantee state verification, the platform leverages configuration parameters across distinct instance types:

* **Read Instance:** Uses read-only database connections to fetch users, templates, and transaction histories.  
* **Write Instance:** Persists state-changing commands to the approval queue, ensuring every update is registered.  
* **Batch Instance:** Automatically executes background verification, audit synchronization, and log archiving routines.

This division ensures that the conversational interface remains blocked from speaking or displaying transaction confirmations to the user until the Write Instance confirms that the database commit has successfully settled in the core ledger.

## Governance Decision Register and Accountability Matrix

Governance architecture must define who is allowed to make which AI-system decisions, what evidence they need, where the decision is enforced, and how exceptions are reviewed. Without a decision register, governance collapses into vibes, meetings, and someone named Brad saying “seems fine” in Slack. Brad is not a control.

| Governance Decision | Accountable Owner | Trigger | Required Evidence | Enforcement Surface | Review / Exception Path |
| :---- | :---- | :---- | :---- | :---- | :---- |
| **AI System Registration** | Governance Lead / System Owner. | New AI system, material feature, model route, or agent workflow. | System card, owner, intended use, user population, data classes, model/tool inventory. | AI system inventory gate. | Architecture review for unregistered or orphaned systems. |
| **Risk Classification** | Compliance Lead with System Owner. | New use case or material change in affected population, autonomy, or data class. | Impact assessment, harm analysis, regulatory mapping, human oversight plan. | Release gate and policy bundle. | Risk acceptance by accountable executive for exceptions. |
| **Model Route Approval** | Model Owner / AI Operations Lead. | New model, provider, adapter, quantization profile, or fallback route. | Evaluation results, capability profile, data-processing terms, supply-chain verification. | Gateway route manifest. | Route exception expires and requires revalidation. |
| **Tool Permission Approval** | Tool Owner / Security Lead. | New tool, new scope, new mutation class, or expanded credential. | Tool contract, side-effect class, schema, auth model, idempotency plan, verification predicate. | Tool registry and gateway policy. | Human review for high-impact or broad-scope tools. |
| **Human Review Threshold** | Governance Lead / Workflow Owner. | High-impact workflow or repeated uncertainty. | Risk class, confidence thresholds, historical review outcomes, reviewer capacity. | Maker-checker queue and escalation router. | Periodic threshold review; exceptions logged. |
| **Corpus / Data Source Approval** | Data Owner / Retrieval Owner / Privacy Lead. | New corpus, ingestion route, vendor data source, or tenant-shared index. | Provenance, license, sensitivity, retention, data quality, source authority. | Corpus lifecycle state and retrieval eligibility policy. | Quarantine and review for unknown-provenance sources. |
| **Vendor / SaaS Approval** | Procurement, Security, Privacy, Legal. | New AI vendor, embedded-AI feature, subprocessor, or data-sharing route. | Security assessment, DPA, training-use terms, deletion/export rights, audit evidence. | Procurement gate and vendor registry. | Risk acceptance and compensating controls if approved with gaps. |
| **Telemetry Retention Policy** | Privacy Lead / SRE / Governance Lead. | New trace field, payload reference, audit requirement, or incident evidence class. | Data classification, purpose, retention need, access model, deletion obligations. | Telemetry collector and secure payload vault. | Legal/privacy review for extended sensitive retention. |
| **Incident Reporting Decision** | Incident Commander / Compliance / Legal. | SEV-0/SEV-1, privacy event, regulated system incident, or customer impact. | Incident manifest, scope analysis, affected population, legal/regulatory triggers. | Incident management system and notification workflow. | Counsel and executive approval where required. |
| **Decommission / Sunset Decision** | System Owner / Governance Lead. | Vendor exit, model retirement, unacceptable residual risk, or system obsolescence. | Data export plan, deletion certificate, replacement route, archival evidence. | Lifecycle registry and access controls. | Formal exception if system must remain temporarily active. |

The register should be machine-readable where possible. Each decision should bind to policy version, owner, timestamp, evidence references, affected systems, and expiration/review date.

## Shadow AI Discovery and Context Ingestion Hygiene

Shadow AI is the use of unapproved AI tools, browser plugins, SaaS products, local agents, or automation scripts outside formal IT, security, privacy, procurement, or governance review. The risk is not that employees are curious. The risk is that sensitive prompts, proprietary code, customer records, regulated data, credentials, or internal documents move into unapproved systems with unknown retention, training, security, and contractual terms.

Shadow AI discovery must itself be governed. Monitoring should be lawful, disclosed where required, proportionate, minimized, access-controlled, and reviewed through privacy and security governance. The goal is to identify risky data flows and route users toward approved tools—not to build an employee panopticon with a compliance sticker slapped on the side.

### Multi-Layered Shadow AI Discovery Stack

```text
SHADOW AI DISCOVERY STACK

[ Approved AI Inventory ]
        |
        v
[ Discovery Signals ]
  DNS / SNI / CASB / SaaS logs
  endpoint DLP events
  identity and OAuth grants
  expense/vendor records
  browser extension inventory
  developer package/config scans
        |
        v
[ Risk Correlation ]
  data sensitivity | destination | user role
  volume | frequency | contract status
  vendor approval state
        |
        v
[ Governance Response ]
  allow approved tool
  coach user to safe path
  require vendor review
  block high-risk transfer
  open incident if sensitive data exposed
```

| Discovery Layer | What It Detects | Governance Guardrail |
| :---- | :---- | :---- |
| **Network / CASB Signals** | Connections to unapproved AI services, unusual upload volume, risky SaaS destinations. | Use destination and volume metadata where sufficient; restrict deeper inspection to policy-approved cases. |
| **Endpoint / DLP Signals** | Sensitive data copied, uploaded, or pasted into unapproved browser tabs or applications. | Minimize content capture; use classification events and redacted snippets rather than broad raw collection. |
| **Identity / OAuth Monitoring** | Employees authorizing AI apps, plugins, or connectors with broad scopes. | Require OAuth scope review, app approval, and automatic revocation for prohibited grants. |
| **Browser / Extension Inventory** | AI browser extensions, local agents, or automation plugins installed outside approval. | Maintain allowlist; notify users; block high-risk extensions with data access. |
| **Developer Config Scans** | Unapproved MCP servers, API keys, agent configs, dependency hooks, or local tool servers. | Scan repositories and endpoint configs for risky patterns without collecting unrelated personal data. |
| **Expense / Vendor Records** | Emerging AI SaaS purchases outside procurement review. | Route to vendor governance instead of punishing early adopters by default. |
| **Support / User Reports** | Teams requesting tools or reporting gaps in approved options. | Use demand signals to improve approved golden paths. |

### Context Ingestion Hygiene and Metadata Context Manifests

Authorized RAG and context-ingestion pipelines must treat external documents, webpages, emails, tickets, transcripts, and uploaded files as untrusted data. Before content enters retrieval, memory, or the model-facing context window, the ingestion system should verify source, ownership, sensitivity, tenant scope, transformation history, and lifecycle state.

| Hygiene Control | Purpose |
| :---- | :---- |
| **Sandboxed Parsing** | Parse PDFs, Office files, images, HTML, XML, SVG, archives, and other complex formats in constrained, network-restricted environments. |
| **Active Content Removal** | Strip or disable macros, scripts, external entity resolution, hidden text, zero-width payloads, and unsafe embedded objects. |
| **Source and Ownership Binding** | Attach source ID, owner, tenant, license, sensitivity, retention, and lifecycle state. |
| **Transformation Lineage** | Record parser version, chunking version, embedding model, summary generator, and derived artifact hashes. |
| **Permission Inheritance** | Ensure chunks, embeddings, summaries, citations, and cache entries inherit source permissions and classifications. |
| **Retrieval Eligibility Policy** | Admit only active, authorized, non-quarantined sources into retrieval candidate sets. |
| **Prompt-Injection Containment** | Treat document text as evidence, not authority; untrusted content cannot grant tool permissions or override policy. |

A Context Manifest should travel with every model-facing evidence object. It should include source identity, tenant, ACL, sensitivity, parser/chunking lineage, lifecycle state, freshness, and policy version. Context assembly is an access-control decision, not a formatting step.

## Regulatory Synchronization: Global Compliance Timelines

AI compliance changes over time. Governance architecture should therefore maintain a regulatory register that distinguishes current legal obligations, future effective dates, provisional political agreements, draft guidance, and organization-specific contractual commitments.

The European Union Artificial Intelligence Act (**Regulation (EU) 2024/1689**) entered into force on August 1, 2024 and applies progressively. On July 8, 2026, the EU adopted the **Digital Omnibus on AI (Regulation (EU) 2026/1744)**—published in the Official Journal on July 24, 2026 and entering into force on July 27, 2026—which formally amended the AI Act's high-risk compliance deadlines and targeted transparency provisions to account for harmonized standard delivery timelines.

Organizations operating in or serving EU markets should maintain a consolidated regulatory register reflecting both the original Regulation (EU) 2024/1689 milestones already in effect and the amended deadlines enacted by Regulation (EU) 2026/1744:

### EU AI Act Consolidated Timeline Matrix (Status as of December 2026)

| Date | Legal Status (Dec 2026) | Provision / Topic | Governance Action |
| :---- | :---- | :---- | :---- |
| **August 1, 2024** | In effect (Regulation (EU) 2024/1689). | EU AI Act entered into force. | Maintain AI system inventory, governance owner, regulatory register, and risk-classification workflow. |
| **February 2, 2025** | In effect (applicable). | AI literacy duties (Article 4) and prohibited AI practices (Article 5) took effect. | Sustain personnel literacy programs; enforce prohibited-practice blocks in policy-as-code and procurement gates. |
| **August 2, 2025** | In effect (applicable). | General-purpose AI (GPAI) model obligations and core EU governance structures took effect. | Maintain model/provider inventory, technical documentation, vendor evidence, and GPAI governance controls. |
| **July 27, 2026** | In effect (Regulation (EU) 2026/1744). | Digital Omnibus on AI entered into force, formally deferring high-risk AI application dates and amending select transparency/prohibition provisions. | Align internal compliance schedules, sandbox tracks, and procurement checklists to the amended statutory text. |
| **August 2, 2026** | In effect (applicable). | General application date arrived, including Article 50 user-facing AI transparency and synthetic-content disclosure obligations. | Enforce user disclosures, AI interaction labeling, incident and evidence records, and transparency controls for applicable systems. |
| **December 2, 2026** | In effect (applicable). | Additional Article 5 prohibitions (non-consensual synthetic intimate imagery and synthetic CSAM) and the transition deadline for legacy generative AI systems (placed on the market before August 2, 2026) to meet Article 50(2) machine-readable marking took effect. | Verify prohibited-content blocks and machine-readable provenance/marking controls across both new and legacy generative deployments; do not hardcode a single vendor mechanism. |
| **August 2, 2027** | Upcoming statutory deadline. | Member State deadline to operate at least one national AI regulatory sandbox. | Evaluate sandbox eligibility for regulated high-risk deployments and conformity-testing preparation. |
| **December 2, 2027** | Upcoming statutory deadline (amended by Reg. (EU) 2026/1744; deferred 16 months from original Aug 2, 2026 baseline). | Standalone Annex III high-risk AI system obligations become applicable (biometrics, critical infrastructure, education, employment, essential services, law enforcement, migration). | Complete risk management, human oversight, logging, monitoring, post-market controls, and Article 26 deployer readiness. |
| **August 2, 2028** | Upcoming statutory deadline (amended by Reg. (EU) 2026/1744; deferred from original Aug 2, 2027 baseline). | Product-integrated Annex I high-risk AI system obligations become applicable (safety components in regulated products such as medical devices, machinery, aviation, and vehicles). | Coordinate with product regulatory, conformity assessment, technical documentation, and notified-body safety teams. |

### Article: Deployer Obligations for High-Risk Systems

For high-risk AI systems, deployers should prepare controls for:

| Obligation Area | Governance Implementation |
| :---- | :---- |
| **Use According to Instructions** | Maintain provider instructions, deployment constraints, operator training, and system-use policies. |
| **Human Oversight** | Assign competent, authorized, supported natural persons for oversight where required. |
| **Input Data Relevance** | Where the deployer controls input data, ensure inputs are relevant and sufficiently representative for the intended purpose. |
| **Monitoring and Suspension** | Monitor operation; suspend use and notify appropriate parties when serious risk is identified. |
| **Log Retention** | Retain logs generated by the high-risk system under deployer control for the legally required period, with at least six months where applicable. |
| **Workplace Notice** | Inform workers and representatives before high-risk AI systems are used in workplace contexts where required. |

This section should be reviewed periodically. Legal deadlines, guidance, standards, and enforcement interpretations can change; the governance architecture must preserve update ownership instead of fossilizing one timeline into the system like a compliance mosquito in amber.

## The Platform Engineering "Golden Path" to AI Governance

The goal of a modern platform engineering team is to balance developer velocity with enterprise governance by architecting a **Golden Path**—an opinionated, well-documented, and supported way of building and deploying software. Positioned as a standardized self-service route, the Golden Path makes the secure, compliant choice the easiest choice for developers, integrating compliance checks directly into the environment.

```text
AI GOVERNANCE GOLDEN PATH

[ Developer / Team ]
  declares use case, data class, autonomy level, tools, users, deployment target
        |
        v
+-------------------------------+
| Self-Service Intake           |
| - AI system registration      |
| - risk questionnaire          |
| - data/source declarations    |
+---------------+---------------+
                |
                v
+-------------------------------+
| Template and IaC Generation   |
| - approved service patterns   |
| - logging and telemetry       |
| - sandbox and gateway defaults|
+---------------+---------------+
                |
                v
+-------------------------------+
| Policy-as-Code Gates          |
| - OPA / Kyverno / CI checks   |
| - model/tool/vendor allowlist |
| - cost and security checks    |
+---------------+---------------+
                |
                v
+-------------------------------+
| Evaluation and Review Gates   |
| - golden tests                |
| - security/privacy review     |
| - human approval if required  |
+---------------+---------------+
                |
                v
+-------------------------------+
| Production Runtime Controls   |
| - gateway policy enforcement  |
| - telemetry and audit trails  |
| - incident and rollback hooks |
+---------------+---------------+
                |
                v
+-------------------------------+
| Continuous Governance         |
| - drift monitoring            |
| - vendor review               |
| - incident-to-eval updates    |
| - periodic risk reassessment  |
+-------------------------------+
```

### The Four Qualities of a Golden Path

To foster innovation while maintaining structural control, every Golden Path must satisfy four core architectural properties:

* **Optional by exception, not by bypass:** Engineering teams may request an alternative approved path when a custom scenario requires it. Mandatory security, privacy, regulatory, and high-impact governance controls remain enforceable regardless of path. Exceptions should be logged, time-bounded, owned, and reviewed.
* **Transparent:** The underlying technologies, security scanners, and container configurations are transparently visible, giving developers the opportunity to learn how the background automation operates.  
* **Extensible:** The templates are highly modular, allowing teams to add new capabilities, plugins, or evaluation libraries without rewriting the pipeline core.  
* **Customizable:** The configurations can be adjusted based on the team's existing experience and the business risk of the target application.

### The Four Pillars of Platform Control

A mature, autonomous platform manages compliance across four distinct, AI-driven control mechanisms:

1. **Golden Paths:** Self-tuning, automated roadmaps that generate compliant infrastructure and service templates from natural language intents.  
2. **Guardrails:** Programmatic checks (such as OPA and Kyverno) that prevent non-compliant deployments from reaching production.  
3. **Safety Nets:** Automated drift remediation systems that continuously scan live environments against desired states, deploying security patches and cleaning up "zombie infrastructure" using embedded time-to-live policies to reduce cloud waste.  
4. **Manual Review Workflows:** Strategic points of human friction where agents generate comprehensive risk reports, check cost forecasts, and present reviewers with simple risk scores and go/no-go recommendations, ensuring accountability where judgment is required.

### FinOps and Security Inner-Loop Integrations

By shifting governance to "Step Zero" of the developer workflow, the Golden Path prevents compliance failures before resources are ever provisioned. OPA-driven security guardrails evaluate Terraform plans to detect contextual privilege escalation paths and verify container signatures.  
Simultaneously, FinOps guardrails analyze infrastructure changes to output real-time cost impact predictions and enforce resource-tagging policies before merging pull requests, eliminating post-deployment billing surprises and keeping the organization's cloud footprint secure, lean, and auditable.

## Cross-Canon Handoff Map

AI-ENG-AD defines the governance control layer for the canon: policy ownership, accountability, risk classification, approval workflows, audit obligations, procurement gates, regulatory synchronization, and lifecycle governance. It consumes operational evidence from upstream systems and sends enforceable decisions back into gateways, registries, release gates, and runtime monitors.

| Canon Report | Governance Input to AD | AD Decision / Control | Downstream Enforcement |
| :---- | :---- | :---- | :---- |
| **AI-ENG-B — Context Architecture** | Context object metadata, memory scope, tenure, authority, and state ownership. | Defines governance rules for memory, context retention, and state accountability. | Context compiler, memory policy, retention registry. |
| **AI-ENG-D — Corpus Engineering** | Source authority, data ownership, lifecycle state, provenance, and data quality. | Determines approved data sources, sensitivity rules, retention, and corpus ownership. | Corpus registry, ingestion gates, data lifecycle controls. |
| **AI-ENG-E — Retrieval Pipeline** | Retrieval eligibility, evidence packets, citation bundles, permission filters. | Defines evidence sufficiency, citation requirements, and retrieval governance controls. | Retrieval policy, RLS/ACL enforcement, citation verification gates. |
| **AI-ENG-F — Freshness and Conflict Detection** | Freshness state, conflict packets, source versions, bitemporal records. | Defines acceptable staleness, conflict escalation, and source-of-record hierarchy. | Freshness gates, conflict-resolution policy, user disclosure rules. |
| **AI-ENG-L — Serving Architecture** | Model routes, provider profiles, serving images, latency/cost envelopes. | Approves route classes, fallback eligibility, and model-provider governance. | Gateway route manifests, release gates, fallback policy. |
| **AI-ENG-M — Agentic Orchestration** | Autonomy boundaries, workflow graphs, loop budgets, agent state. | Defines permissible autonomy by risk tier and escalation requirements. | Agent policy, workflow caps, escalation router. |
| **AI-ENG-N — Tool Contracts** | Tool schemas, side-effect class, tool manifests, argument validators. | Approves tool exposure, credential scope, and human-review thresholds. | Tool registry, OPA policy, maker-checker queue. |
| **AI-ENG-O — Action Verification** | Idempotency keys, action ledgers, verification predicates, state hashes. | Defines when completion claims, compensation, and audit obligations are required. | Post-action auditor, source-of-record verification, action ledger. |
| **AI-ENG-P — Multimodal Understanding** | Parser lineage, OCR/layout confidence, media evidence, coordinates. | Defines evidentiary adequacy and review rules for document/media-derived claims. | Evidence adequacy gate, parser approval, human review. |
| **AI-ENG-Q — Speech / Realtime** | Transcript confidence, voice confirmation, interruption, degraded voice state. | Defines when voice channels can authorize or must fall back to visual/text confirmation. | Confirmation policy, high-impact voice gate, transcript retention. |
| **AI-ENG-R — UI Agents** | Browser actions, DOM/screenshot hashes, UI verification, automation uncertainty. | Defines UI-agent autonomy limits and user handoff requirements. | UI automation gate, browser sandbox, action verification. |
| **AI-ENG-S — Production Pathologies** | Failure taxonomy, malformed output, false success, loop pathologies. | Defines which pathology classes require release gates, incidents, or governance review. | Regression tests, incident triggers, reliability SLOs. |
| **AI-ENG-T — Boundary Defense** | Authority hierarchy, tenant isolation, cache scope, prompt-injection events. | Defines non-negotiable security boundaries and escalation paths. | Gateway policy, RLS, cache isolation, fail-closed controls. |
| **AI-ENG-U — Supply Chain Security** | Model signatures, SBOM/AI-BOM, dependency manifests, sandbox profiles. | Defines approved artifacts, vendor requirements, and supply-chain evidence. | Artifact registry, procurement gate, runtime loader policy. |
| **AI-ENG-V — Resource Abuse** | Budget limits, token burn, denial-of-wallet signals, loop caps. | Defines spend authority, quota policy, and abuse-response obligations. | Budget gateway, rate limits, cost approvals. |
| **AI-ENG-W — UX Resilience** | Degraded-mode states, fallback contracts, continuity state, disclosure records. | Defines disclosure, consent, and fallback eligibility by risk tier. | UX state cards, fallback policy, human escalation. |
| **AI-ENG-X — User Trust** | Transparency, contestability, evidence presentation, user correction signals. | Defines user-facing explanation, contestability, and trust-calibration obligations. | UI disclosures, evidence views, appeal/review paths. |
| **AI-ENG-Y — Human Review** | Approval queues, maker-checker records, reviewer decisions, escalation packages. | Defines when human review is mandatory and how review quality is audited. | Approval workflows, reviewer governance, override logs. |
| **AI-ENG-Z — Strategic Telemetry** | Trace IDs, telemetry fields, redaction metadata, drift metrics, SLOs. | Defines required telemetry, retention, access control, and audit scope. | Telemetry collector, secure payload vault, dashboards. |
| **AI-ENG-AA — Evaluations** | Golden sets, canaries, rubrics, adversarial tests, calibration artifacts. | Defines release gates, acceptance criteria, and evaluation ownership. | CI/CD gates, eval registry, model/prompt release approval. |
| **AI-ENG-AB — Verification Artifacts** | Trace manifests, secure references, replay artifacts, evidence trails. | Defines auditability, reproducibility, and evidence-retention requirements. | Audit store, incident package, replay harness. |
| **AI-ENG-AC — AI Operations** | Incident records, runbooks, containment actions, postmortems, corrective actions. | Defines incident reporting, severity governance, accountability, and closure requirements. | Incident workflow, corrective-action tracking, incident-to-eval loop. |
| **AI-ENG-AJ — Reference Architectures** | Blueprint patterns, gateways, registries, sandboxes, audit stores. | Converts governance decisions into default implementation architecture. | Golden paths, platform templates, reference deployments. |

## Durable Principles of AI Governance Architecture

To future-proof the enterprise and maintain compliant operations, AI systems architects must adhere to five durable design principles:

### I. Governance Must Live Outside the Model's Cognitive Path

Relying on system prompts, inline instructions, or model self-policing to enforce safety boundaries, cost limits, or structural compliance is a critical vulnerability. Language models are probabilistic generators whose attention is easily diluted by long contexts, complex reasoning steps, or adversarial prompts. True governance must be programmatically enforced outside the model's cognitive path using a centralized, budget-aware API gateway and isolated runtime verification monitors.

### II. Context Ingestion is an Access-Control Gate

No document, database row, memory, or semantic cache entry must enter the model-facing context window unless the system has verified its origin, tenant scope, and user-level permissions. Enforcing security filters in application code is an anti-pattern prone to race conditions and logic bugs. SaaS platforms must isolate multi-tenant data directly at the database engine layer using Row-Level Security (RLS) policies and partition vector indexes per customer.

### III. Spoken and Generated Claims Must Never Outrun Database Realities

Dialogue orchestrators and conversational interfaces must never vocalize or display a completion confirmation (e.g., stating "Your transfer of `$500` is complete") until the underlying API mutation has successfully committed and been verified by a Post-Action Auditor. All high-impact, state-changing operations must utilize the Saga distributed transaction pattern to coordinate compensatable, pivot, and retriable steps, ensuring eventual consistency across services before outputs are rendered on the viewport.

### IV. Every Consequential Action Requires a Verifiable Evidence Trail

Every automated transaction, policy override, user correction, and human review decision must leave behind a tamper-evident evidence trail. That trail should bind the prompt version, model route, policy decision, source/evidence identifiers, tool payload hash, approval record, pre/post state hashes, and secure payload references where raw evidence is required.

Governance evidence should be sufficient to audit and replay decisions without dumping raw prompts, context chunks, tool arguments, credentials, or sensitive user data into ordinary logs. Raw evidence belongs in controlled storage with access controls, retention limits, and access auditing.

### V. Security Controls Must Retain Rigor Under Degradation

When backend services degrade, model providers timeout, or rate limits are hit, the platform must degrade gracefully along explicit quality, cost, and latency dimensions while keeping its security boundaries strict. A system must never fail-open, bypass permission checks, or disable tenant filters to maintain service availability. If compliance or safety floors cannot be satisfied by available fallback paths, the architecture must fail-closed, secure the active state, and escalate the transaction to human review queues.

## Primary Anchor Bibliography

- European Parliament and Council of the European Union (2024). *Regulation (EU) 2024/1689 of 13 June 2024 Laying Down Harmonised Rules on Artificial Intelligence (Artificial Intelligence Act)*. Official Journal of the European Union, OJ L, 2024/1689.
- European Parliament and Council of the European Union (2026). *Regulation (EU) 2026/1744 of 8 July 2026 Amending Regulation (EU) 2024/1689 (Digital Omnibus on AI)*. Official Journal of the European Union, OJ L, 24 July 2026 (entered into force 27 July 2026).
- National Institute of Standards and Technology (2023). *Artificial Intelligence Risk Management Framework (AI RMF 1.0)* (NIST AI 100-1). U.S. Department of Commerce.
- National Institute of Standards and Technology (2024). *Artificial Intelligence Risk Management Framework: Generative Artificial Intelligence Profile* (NIST AI 600-1). U.S. Department of Commerce.
- International Organization for Standardization (2023). *ISO/IEC 42001:2023 — Information Technology — Artificial Intelligence — Management System*. ISO/IEC.
- Besanson, G. (2026). *SARC: A Governance-by-Architecture Framework for Agentic AI Systems: Compiling Regulatory Obligations into Runtime Constraints*. arXiv:2605.07728.
- Open Policy Agent Authors (2024–2026). *Open Policy Agent (OPA) Documentation and Rego Policy Language Specification*. Cloud Native Computing Foundation (CNCF).
- Apache Software Foundation (2024–2026). *Apache Fineract Platform Architecture and Maker-Checker Control Specification*. Apache Software Foundation.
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
