# Stunspot’s Guide to AI Systems — Part II: Agentic and Multimodal Systems (Volumes 5–6 (M–R))

**Contents — Part II: Agentic and Multimodal Systems**

**Volume 5 (M–O) — Agentic Systems and Tool-Using Architectures**
- [AI-ENG-M — Agentic Orchestration - Autonomy Boundaries, Loop Budgets & Termination](#ai-eng-m--agentic-orchestration---autonomy-boundaries-loop-budgets--termination)
- [AI-ENG-N — Tool Contracts - Function Calling, Schemas, Validation & Idempotency](#ai-eng-n--tool-contracts---function-calling-schemas-validation--idempotency)
- [AI-ENG-O — Action Verification - Planning, Execution, Observation & Recovery](#ai-eng-o--action-verification---planning-execution-observation--recovery)

**Volume 6 (P–R) — Multimodal and Interface-Controlling Systems**
- [AI-ENG-P — Multimodal Understanding - Documents, Images, Tables, Charts & Video](#ai-eng-p--multimodal-understanding---documents-images-tables-charts--video)
- [AI-ENG-Q — Speech, Voice, and Real-Time Interaction Systems](#ai-eng-q--speech-voice-and-real-time-interaction-systems)
- [AI-ENG-R — UI Agents - Browser Control, Desktop Automation & Visual State](#ai-eng-r--ui-agents---browser-control-desktop-automation--visual-state)

---

> **Volume 5 (M–O) — Agentic Systems and Tool-Using Architectures**

# AI-ENG-M — Agentic Orchestration - Autonomy Boundaries, Loop Budgets & Termination

The transition of artificial intelligence from static generative engines to active organizational actors represents a major paradigm shift in software systems engineering. Traditional model serving operates on a request-response pattern characterized by isolated, stateless computations where the surrounding application logic maintains absolute control over execution paths. Conversely, agentic systems autonomously synthesize their execution paths at runtime, choosing tools, updating operational state, and modifying plans based on continuous environmental observations. This shift transfers system risk from single-call correctness to end-to-end behavioral predictability across temporal, resource-constrained, and non-stationary environments.  

Agentic orchestration is the bounded control discipline that governs this dynamic behavior. Autonomy is not an abstract behavior or a design-free capability; it is a strictly regulated architectural lease of decision rights granted to a model under precise runtime constraints. An agent loop can only operate safely within production systems when its execution boundary is explicitly mapped, its resource consumption is metered, and its termination and escalation parameters are deterministically enforced.  

This report establishes the first-class architectural, operational, and Site Reliability Engineering (SRE) patterns required to design, deploy, and govern high-dimensional agentic loops. It serves as the opening document of **Volume 5: Agentic Systems and Tool-Using Architectures**, inheriting state governance principles from AI-ENG-B, economic cost-attribution structures from AI-ENG-C, artifact lifecycles from AI-ENG-I, and high-availability serving architectures from AI-ENG-L.

## Conceptual Glossary

To establish a uniform vocabulary for system engineers, platform teams, and governance operators, the following definitions represent the core structural components of agentic orchestration:

| Term | Definition |
| :---- | :---- |
| **Agentic Orchestration** | The control plane layer that coordinates multi-step planning, state transitions, tool dispatch, and runtime safety boundaries across autonomous and semi-autonomous systems. |
| **Agent** | A model-mediated goal, state, action, and observation loop operating under a bounded lease of decision rights, resources, tools, and termination conditions. An agent is a runtime actor, not a complete product architecture. |
| **Agent Loop** | The continuous cycle of goal formulation, state evaluation, plan synthesis, action execution, and observation ingestion that continues until a valid stopping criterion is reached. |
| **Capability** | An evidence-bounded ability to produce a defined class of outcome under declared operating conditions. A capability may arise from a model, skill, tool, workflow, Augment, or governed composition of them; a label alone is not evidence that the capability exists. |
| **Skill** | A versioned, selectively loadable procedural-context package that supplies instructions, knowledge, examples, assets, or supporting routines for a class of work. A skill can shape competent behavior, but it grants no authority and is not by itself a complete product. |
| **Augment** | A complete, governed product architecture that composes reusable competence with the instructions, knowledge, assets, tools, runtime paths, evidence, packaging, support, and distribution required to deliver a defined outcome. An Augment may contain one or more skills, but it is not reducible to a skill, plugin, container, agent loop, persona, workflow, or tool. |
| **Tool** | An executable affordance exposed through a contract that allows the runtime to observe or mutate external or deterministic state. A tool supplies reach or execution, not judgment, authority, or a complete operating method. |
| **Persona / Operating Stance** | A behavioral and relational prior that shapes how a model interprets and performs work. It may carry useful operating distinctions, but it does not grant permissions, prove capability, or constitute an agent or Augment. |
| **Workflow** | A defined sequence or graph of states, decisions, actions, checks, and handoffs used to produce an outcome. A workflow organizes execution; it is not the executing actor or the complete product that makes the workflow usable. |
| **Worker / Subagent** | A separately scoped agent execution context created or assigned to perform a bounded subtask under a delegation contract. A worker receives limited objective, state, authority, budget, evidence, and return obligations; it does not inherit the parent's full authority by implication. |
| **Autonomy Boundary** | The explicit limit of allowed observations, actions, writes, and memory access granted to a model during a specific execution task. |
| **Decision Right** | A discrete execution privilege leased to a model (such as plan modification or parameter selection) within an autonomy boundary. |
| **Loop Budget** | The total allocated resource allowance (computational, monetary, temporal, and depth) that an agent loop is permitted to consume before termination. |
| **Tool Budget** | The maximum allowed count, rate, and monetary cost of external tool invocations allocated to a single workflow run. |
| **Termination Condition** | A deterministic or highly validated programmatic rule that immediately halts the agent loop and returns execution control to the parent system. |
| **Escalation Trigger** | A policy-defined threshold that pauses autonomous execution and routes the current state to a human supervisor, a safer model, or a fail-closed routine. |
| **Scratchpad** | An ephemeral context window space used by a model to perform step-by-step deliberative expansion and working calculations, isolated from the final output state. |
| **Task State** | The structured, machine-readable record of goals, accomplished actions, remaining subtasks, active budgets, and validation outputs during an agent run. |
| **Planner-Executor** | An architectural pattern that splits cognitive deliberation into a highly capable planning model and a fast, specialized executing model to optimize performance and cost. |
| **Reflection** | A triggered diagnostic loop where a model critically evaluates its own intermediate outputs or tool errors against acceptance criteria to execute corrective action. |
| **Workflow Graph** | A directed graph structure defining the permissible states (nodes) and transition paths (edges) of a multi-agent system, governed by deterministic guards. |
| **State Machine** | A mathematical and software model of execution consisting of a finite number of states, transitions, and actions, providing a rigid skeleton for agentic autonomy. |
| **Action** | An external mutation or retrieval request issued by the model through a tool interface to change or observe environment state. |
| **Observation** | The structured response returned by the environment or a tool back to the agent loop, serving as the ground-truth foundation for subsequent state updates. |
| **Guard** | A deterministic pre-condition or post-condition that validates state transitions or tool arguments before allowing execution to proceed in a workflow graph. |
| **Terminal Node** | A designated final state in a workflow graph representing successful completion, explicit failure, budget exhaustion, or escalation. |
| **Agent Run Trace** | An immutable, chronological audit log capturing the complete execution trajectory, including prompt parameters, tool calls, observations, state updates, and budget consumption. |

### Competence Layers and the Augment Boundary

These categories are composable, but they are not interchangeable. A persona can shape conduct without supplying a method. A skill can supply a method without supplying executable reach. A tool can supply reach without supplying judgment. A workflow can arrange steps without becoming the actor that performs them. An agent can choose and execute steps without becoming a supported, distributable product.

An **Augment** is the governed outcome architecture across those layers. Its boundary includes whatever is required to make a defined competence usable and supportable in its intended environment: canonical instructions and knowledge, runtime-facing skills, assets and executable dependencies, tool and authority contracts, evidence of readiness and behavior, host adapters, packaging, distribution, operator documentation, support surfaces, versioning, and retirement or rollback paths. Not every Augment requires every possible component; every included component must earn its place by contributing to the promised outcome or its safe delivery.

```text
Capability = evidence-bounded ability to produce an outcome
Skill      = selectively loaded procedural competence
Tool       = contracted executable reach
Workflow   = governed course through the work
Agent      = bounded runtime actor
Augment    = complete governed product architecture for the outcome
```

The practical boundary is operability of the delivered promise. If removing packaging, host integration, evidence, support, or distribution leaves a clever prompt bundle that cannot be reliably installed, invoked, verified, maintained, or handed to its intended operator, it was not a complete Augment. A single well-made Skill may be the only model-facing competence a narrowly scoped Augment needs; the product still owns the host path, evidence, documentation, support, and delivery required by its promise. Architectural completeness is determined by the outcome contract, not by file count.

The public contract does not require exposing implementation-specific selection or composition machinery. The observable boundary is enough: what outcome the Augment promises, which components and operating conditions it requires, which authority it does and does not possess, how it is distributed, and what evidence qualifies it as ready and behaviorally healthy.

## Doctrinal Foundation and Canon Continuity

The governance of autonomous models requires translating abstract capabilities into concrete systems constraints. This report operates under the core systems engineering principle:  

Autonomy must be bounded by state, scope, tools, budgets, checks, and termination. An agent loop is safe only when the system knows what it is trying to accomplish, what it may observe, what it may change, how much it may spend, when it must stop, and when it must escalate.  

The central architecture question shifts from *"How do we make the system agentic?"* to *"What decisions may the model make, under which constraints, using which eligible capabilities and tools, for how many steps, with what state, until which stopping condition, and under what review or escalation policy?"*

Capability delivery and runtime agency are separate architecture concerns. An Augment may include skills, workflows, tools, personas, host adapters, or agent loops, but none of those components acquires authority merely by being packaged inside it. The active run still receives the least autonomy, minimum context, and narrowest executable reach required for the present outcome.

This document builds directly upon the foundational engineering practices established in previous volumes of the Canon:

* **AI-ENG-B (Context State Governance):** Inherits the context-tenure doctrine, establishing that agent context is a governed resource with explicit tenure, authority, and temporal validity.  
* **AI-ENG-C (Inference Economics):** Adapts cost-per-success and budget attribution models to prevent unconstrained token consumption.  
* **AI-ENG-I (Artifact Lifecycle & Regression Control):** Inherits release-manifest and replayable-trace doctrines to guarantee deterministic execution reconstruction.  
* **AI-ENG-L (Serving-Layer Runtimes):** Integrates gateway-level rate limits, tenant quotas, and backpressure halts to terminate runaway behaviors at the infrastructure level.

To preserve clear architectural handoffs, AI-ENG-M establishes the top-level orchestration and control structure that decides *what happens next* across the loop. It maps transition paths and boundary states, leaving the deep operational schemas of tool validation to **AI-ENG-N (Tool Contracts)**, and the mechanisms of state reconciliation to **AI-ENG-O (Action Verification)**.

## The Least-Autonomy Decision Ladder

Unnecessary system autonomy is a critical driver of latency, financial waste, and operational failure. Programmers often default to highly flexible autonomous loops when deterministic, static paths can resolve the objective. The Least-Autonomy Decision Ladder acts as a structural filter, forcing designers to validate why simpler, more predictable architectures are insufficient before advancing to higher tiers of autonomy.

| Tier | Architecture | Control Plane | Execution Path | Operational Cost | Failure Surface | Ideal Use Case |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| **1** | **Direct Response** | Programmatic Host Application | Fully static; zero runtime path variance. | Low; single-call token fee. | Model Hallucination; output schema non-compliance. | Content summarization; static text classification. |
| **2** | **Prompt Chain** | Programmatic Host Application | Linear sequential execution of static steps. | Low to Moderate; predictable linear scaling. | Cumulative context drift; step dependency failure. | Standard multi-step data extraction and formatting. |
| **3** | **Deterministic Workflow** | Workflow Orchestration Engine | Predefined branching paths mapped by hard logic. | Moderate; dependent on active execution branch. | Unhandled edge-case inputs; routing logic gaps. | Standard transactional data entry; rigid customer routing. |
| **4** | **Conditional Graph** | Graph Compilation Engine | Edge-gated paths based on structured outputs. | Moderate; controlled loop bounds. | State validation failure; circular transition loops. | Legal precedent search and document verification. |
| **5** | **Supervised Agentic Loop** | Human-in-the-Loop Orchestrator | Dynamic plan generation requiring human approval. | High; bounded by human review latency. | Human operator fatigue; incomplete plan execution. | Code generation with active human test approval. |
| **6** | **Bounded Agentic Loop** | Runtime Budget Controller | Dynamic tool selection within strict budget envelopes. | High; managed by proactive termination. | Runaway loops; tool spam; budget blowout. | Production incident diagnostic and local log triage. |
| **7** | **Open-Ended Loop** | Unbounded Model Deliberation | Fully dynamic exploration and mutation. | Extremely High; unconstrained risk profile. | Total resource exhaustion; data corruption. | Unconstrained sandbox research exploration. |

## The Autonomy Boundary Model

The Autonomy Boundary Model defines the operational limits of what a model may observe, decide, execute, or change at runtime. Autonomy is not a personality trait or a product aesthetic. It is a scoped lease of decision rights granted by the surrounding system under explicit policy, budget, identity, tool, and termination constraints.

A safe autonomy boundary separates five layers of authority:

```text
+--------------------------------------------------------------------------------
| AUTONOMY BOUNDARY MODEL
+--------------------------------------------------------------------------------
|
| Goal:
|   Grant the model only the minimum decision rights needed for the task,
|   while deterministic systems, humans, auditors, and infrastructure retain
|   final authority over safety, permissions, cost, and side effects.
|
|   Layer 5: Infrastructure Enforcement
|     network sandbox | IAM | container limits | gateway rate limits
|     wall-clock timeout | filesystem sandbox | egress control
|
|   Layer 4: Audit and Review Layer
|     asynchronous human audit | compliance review | trace inspection
|     incident review | exception records
|
|   Layer 3: Human Approval Gates
|     explicit approval for writes | budget release | external communication
|     purchase approval | infrastructure mutation approval
|
|   Layer 2: Deterministic Policy Layer
|     schema validators | ACLs | quota checks | tool registry
|     state guards | output validators | action verifiers
|
|   Layer 1: Model Discretion Layer
|     propose plan | choose next allowed step | draft tool arguments
|     summarize observations | request clarification | recommend escalation
|
+--------------------------------------------------------------------------------
| Rule:
|   The model may propose. The orchestrator authorizes. Tools execute.
|   Validators verify. Humans approve high-impact actions. Infrastructure enforces.
+--------------------------------------------------------------------------------
```

The autonomy boundary is configured through dimensions that describe what the agent may observe, decide, invoke, write, spend, and escalate.

| Boundary Dimension | Model Deliberative Authority | Deterministic System Policy | User / Human Approval Policy | Serving / Infrastructure Enforcement |
| :--- | :--- | :--- | :--- | :--- |
| **Allowed Observations** | Select among authorized read-only sources, request more context, or choose which local index to query. | Filter retrieved context by permission, tenure, freshness, PII policy, and source authority. | Confirm expansion into broader or more sensitive search scopes. | Restrict network access, API credentials, document stores, and retrieval endpoints by active identity. |
| **Allowed Capabilities** | Propose a direct path, skill, workflow, Augment component, or worker appropriate to the task. | Filter candidates by registry status, version, provenance, static readiness, runtime compatibility, context budget, and policy. | Approve capability expansion when it adds sensitive context, paid dependencies, new authority, or broader operating scope. | Restrict artifact locations, plugin or adapter loading, dependency execution, and model-visible context sources. |
| **Allowed State Writes** | Propose updates to task state, scratchpad summaries, or candidate memory entries. | Reject writes that violate schema, authority, tenure, or observation-grounding rules. | Approve persistent memory writes, external communications, file modifications, or workflow checkpoints when required. | Enforce sandbox boundaries, transactional writes, WORM audit logs, and least-privilege database credentials. |
| **Allowed Tools** | Propose tool calls from the active tool registry and draft candidate arguments. | Match proposed tool against allowlist, schema, budget, risk class, and user permission. | Approve write-capable, financial, external communication, or infrastructure-changing tools. | Deny unauthorized credentials, block network egress, apply rate limits, and terminate unapproved calls. |
| **Decision Rights** | Select the next allowed plan step, request repair, choose among permitted tools, or ask for clarification. | Constrain all transitions to compiled graph edges and deterministic guards. | Approve plan changes in high-risk or ambiguous workflows. | Prevent runtime graph mutation, privilege escalation, and unauthorized transition injection. |
| **Resource Budgets** | Estimate remaining work and recommend continuation, compression, or escalation. | Track tokens, tool calls, wall-clock, cost, retries, context growth, and external API usage. | Approve budget increases for long-running or high-value tasks. | Enforce gateway quotas, container timeouts, billing limits, and circuit breakers. |
| **Escalation Paths** | Flag low confidence, conflict, missing information, or unsafe uncertainty. | Halt execution on validation failure, source conflict, permission failure, or budget breach. | Review, edit, approve, reject, or terminate the proposed continuation. | Page SRE, Security, Compliance, or workflow owner depending on severity. |

### Context and Boundary Adjustments by Risk Profile

Autonomy boundaries are calibrated by task risk, data sensitivity, side-effect severity, and user oversight. A system should not grant the same discretion to a research assistant summarizing public documents and an SRE agent proposing production infrastructure changes.

| Risk Profile | Default Autonomy | Allowed Without Human Approval | Requires Human Approval | Fail-Closed Conditions |
| :--- | :--- | :--- | :--- | :--- |
| **Research Assistant** | High read-only autonomy | Browse approved sources, retrieve documents, summarize, compare, cite, ask clarifying questions. | Persistent memory writes, sensitive-source expansion, or paid external lookups. | Unauthorized data access, ungrounded claims presented as verified, or source-policy conflict. |
| **Coding Assistant** | Bounded workspace autonomy | Read files, propose patches, run tests in sandbox, write local draft files when permitted. | Pushes, deployments, credential changes, destructive file operations, production migrations. | Secret exposure, failing tests after mutation, unauthorized repo access, or production-impacting command. |
| **Customer Support Agent** | Bounded action autonomy | Search documentation, draft replies, classify issues, summarize account state. | Refunds, cancellations, account changes, legal commitments, external communication send actions. | Identity mismatch, payment change, policy exception, or regulated support category. |
| **Procurement Agent** | Low mutation autonomy | Compare vendors, extract terms, flag risks, prepare recommendation packets. | Purchase orders, invoice release, contract changes, vendor onboarding, payment execution. | Budget breach, missing approval chain, vendor risk conflict, or contract ambiguity. |
| **Incident Remediation SRE Agent** | High diagnostic / low mutation autonomy | Query logs, inspect metrics, compare deploys, draft runbook steps, recommend rollback. | Restarts, traffic shifts, config changes, data migrations, production rollback. | Security incident, destructive action, uncertain blast radius, or missing operator approval. |

The autonomy boundary should be stored as part of the run manifest. Every tool call, state transition, memory write, and escalation decision must be evaluated against the active boundary version that authorized the run.

## The Agent Loop Lifecycle

The life cycle of an orchestrator run is structured around an iterative control loop designed to enforce validation, grounding, and budget controls at every step.

| Phase | Operational Objective | Input Dependencies | Grounding & Safety Validation | Downstream Handoff |
| :---- | :---- | :---- | :---- | :---- |
| **1. Goal Intake** | Capture user prompt and validate intent. | User query string; request headers. | Reject injections and evaluate semantic compliance. | Target goal object. |
| **2. Scope Resolution** | Resolve user role, tenant permissions, and limits. | Tenant directory; IAM directory. | Restrict access bounds to active user credentials. | Session Security Token. |
| **3. Policy Check** | Verify goal alignment with organizational safety policies. | Global enterprise compliance rules. | Reject requests violating active safety constraints. | Safety Clear Code. |
| **4. State Init** | Instantiate task state tracking objects. | Goal object; Security Token. | Initialize tracking tables using immutable data patterns. | Active Task State. |
| **5. Capability and Plan Selection** | Select the least sufficient capability set and generate initial execution plan steps. | Goal; capability registry; allowed tool list. | Verify capability eligibility, artifact readiness, context cost, authority, and plan fit. | Selected Capability Set and Initial Executable Plan. |
| **6. Budget Assign** | Allocate loop, token, and monetary cost budgets. | Tenant quotas; task risk profile. | Map deterministic ceilings to the task run. | Budget Tracking Token. |
| **7. Tool Eligibility** | Verify tool registration and active user permissions. | Tool registry; active Plan Step. | Intercept and block unauthorized tool calls. | Authorized Tool List. |
| **8. Action Selection** | Select tool and populate parameter arguments. | Plan step; context history. | Match generated arguments against target tool schemas. | Proposed Action Event. |
| **9. Tool Invocation** | Execute the tool call and capture raw payload. | Proposed Action; system secrets. | Enforce execution timeouts and catch runtime errors. | Raw Tool Output Payload. |
| **10. Observation Grounding** | Ingest tool outputs and verify factual grounding. | Raw Tool Payload; system state. | Reject model-hallucinated or assumed tool outcomes. | Grounded Observation. |
| **11. State Update** | Commit observation to the task state. | Grounded Observation; Active State. | Commit updates to the versioned state database. | Updated Task State. |
| **12. Validation Check** | Evaluate step quality against acceptance criteria. | Updated Task State; criteria list. | Score outputs for compliance and semantic accuracy. | Validation Score Card. |
| **13. Reflection Trigger** | Diagnose failures and trigger corrections if needed. | Validation Score Card; state logs. | Limit repair attempts to prevent looping. | Diagnostic Repair Plan. |
| **14. Termination Check** | Evaluate stopping and completion criteria. | Active Task State; Budget Status. | Match progress against termination conditions. | Stop / Continue Code. |
| **15. Escalation Check** | Pause loop and escalate to supervisor if triggered. | Validation failures; budget alarms. | Verify if state warrants immediate human review. | Escalation Event Payload. |
| **16. Final Response** | Compile, format, and return final output. | Validated Task State; target goal. | Ensure output is grounded in recorded observations. | Verified User Response. |
| **17. Memory Write** | Update long-term memory via write gates. | Run Trace; current Memory DB. | Filter out transient failures and assumptions. | Promoted Memory Block. |
| **18. Trace Logging** | Archive the complete execution trace for audits. | Versioned Task State; metric logs. | Write immutable execution records to disk. | Audit Trace Archive. |

### Observation Grounding: Intended, Attempted, Observed, Verified, and Assumed Results

Observation grounding prevents an agent from contaminating task state with actions it merely intended, attempted, or imagined. The orchestrator must distinguish between the model's proposed action, the system's attempted dispatch, the tool's observed response, the validator's verified result, and the committed state update.

```text
+--------------------------------------------------------------------------------
| OBSERVATION GROUNDING LADDER
+--------------------------------------------------------------------------------
|
| 1. Intended
|      The model proposes an action.
|      Example: "Create a database record."
|
| 2. Attempted
|      The orchestrator sends a tool call to the target system.
|      Example: POST /records with validated parameters.
|
| 3. Observed
|      The tool returns raw bytes, an error, a timeout, or an empty response.
|      Example: HTTP 201, HTTP 403, timeout, malformed payload.
|
| 4. Verified
|      The system validates the returned payload against expected state.
|      Example: record exists, ID matches, write confirmed, checksum valid.
|
| 5. Committed
|      The orchestrator updates task state with the verified result.
|      Example: TaskState.records_created += confirmed_record_id.
|
| Prohibited State:
|
|   Assumed
|      The model claims the action succeeded without verified evidence.
|      This state must never be committed.
|
+--------------------------------------------------------------------------------
| Rule:
|   State may be updated only from verified observations, never from intention,
|   attempted dispatch, model confidence, or plausible narrative completion.
+--------------------------------------------------------------------------------
```

| State Label | Meaning | May Update Task State? | Required Handling |
| :--- | :--- | :---: | :--- |
| **Intended** | The model proposes an action or predicts that an action would help. | No | Validate against plan, policy, budget, and tool eligibility. |
| **Attempted** | The orchestrator dispatched the tool call. | No | Record attempt metadata, request ID, tool name, arguments hash, and timeout policy. |
| **Observed** | The tool returned a raw response, error, timeout, or exception. | No | Parse, normalize, and preserve the raw observation. Do not summarize away failure details. |
| **Verified** | The system confirmed the observation satisfies the expected result. | Yes, after validation | Commit only the verified facts, IDs, outputs, or error states. |
| **Committed** | The verified result has been written to structured task state. | Already committed | Include version, timestamp, source, validator ID, and trace pointer. |
| **Assumed** | The model infers success without tool evidence. | Never | Halt, repair, or escalate depending on risk. Treat as a grounding violation. |

Grounding applies equally to successful and failed actions. A timeout, permission denial, malformed response, or empty payload is still a real observation. The task state should record that failure exactly rather than allowing the model to convert it into an implied success.

A safe observation update follows this sequence:

```text
[ Model proposes action ]
      |
      v
[ Orchestrator validates action ]
      |
      v
[ Tool call dispatched ]
      |
      v
[ Raw response captured ]
      |
      v
[ Response parsed and verified ]
      |
      +--> verification failed -> record failure; repair, retry, or escalate
      |
      v
[ Verified result committed to task state ]
```

The model may reason over verified observations. It may not promote intended, attempted, or assumed outcomes into state. This is the core guardrail preventing hallucinated tool success, phantom database writes, imaginary emails, fake deployments, and other delightful little audit-nightmares wearing a trench coat.

## Planning and Decomposition Framework

Dynamic planning is valuable for complex tasks with many dependencies but can introduce unnecessary latency and high token costs when applied to simple tasks. Orchestrators must structure planning as a managed process with distinct checkpoints:

| Lifecycle Phase | Core Architectural Function | System Boundary Check | Failure Mode Mitigation |
| :---- | :---- | :---- | :---- |
| **Plan Generation** | Outline execution steps sequentially. | Ensure all proposed tools are active and licensed. | Use highly capable models to avoid logical gaps. |
| **Plan Validation** | Verify steps against access scopes and budgets. | Check validation rules before dispatching tools. | Reject plan if step cost projections exceed limits. |
| **Plan Execution** | Run tools sequentially as outlined. | Verify user session permissions for every tool call. | Cache progress at each step to support state recovery. |
| **Plan Repair** | Adjust plan steps when tools return exceptions. | Limit plan revisions to prevent infinite loops. | Inject precise error messages into the planning prompt. |
| **Plan Abandonment** | Halt execution if assumptions are invalidated. | Compare task cost to remaining budget. | Stop execution and prompt the user for clarification. |
| **Subtask Creation** | Break complex goals into smaller subtasks. | Track subtask dependencies using DAG structures. | Require clear completion criteria for every subtask. |
| **Dependency Tracking** | Track prerequisite steps and outputs. | Block child steps from running until parents finish. | Keep a dependency map in the structured task state. |
| **Recursive Depth** | Limit nested child task creation. | Restrict the depth of subtasks (`D <= 2`). | Reject subtask creation if depth limits are violated. |

## Capability Selection and Progressive Disclosure

Capability selection is a context-compilation decision, not an excuse to paste the entire competence catalog into every run. The orchestrator should select the least sufficient competence assembly for the outcome, load only the material required for the present phase, and preserve evidence of what it considered, selected, omitted, and invoked. Selection changes model-visible context; invocation may also consume budget or expose executable reach. Both belong inside the autonomy boundary and run trace.

| Need Discovered at Runtime | Least Sufficient Response | Why a Larger Assembly Is Not Yet Justified |
| :--- | :--- | :--- |
| The base model can complete the task under the existing prompt and evidence contract. | Use the direct model path. | Additional procedural context adds cost and interference without a demonstrated gap. |
| The task needs a reusable method, fine distinctions, examples, or domain procedure. | Load the relevant skill. | A complete product architecture is unnecessary when one bounded procedural package satisfies the outcome. |
| The task follows stable, known sequencing and guard conditions. | Use a deterministic workflow, loading skills only at the nodes that need them. | An open agent loop adds path variance without adding useful discretion. |
| The task requires current facts, deterministic computation, or external state. | Authorize the narrowest fitting tool through its contract. | More model reasoning cannot substitute for observed external state or verified execution. |
| A separable subproblem can produce independent evidence, parallel latency reduction, or specialist review. | Delegate to a bounded worker under a contract. | Another agent is overhead unless its expected information or reliability gain exceeds coordination cost. |
| The promised outcome requires a coherent, installable, testable, supportable, and distributable competence product. | Route through the fitting deployed Augment, then resolve its least-sufficient runtime components. | A loose skill, prompt, persona, or plugin container cannot satisfy a product-level outcome contract by itself. |

Selection first filters candidates by deterministic eligibility: active authority, source and package trust, runtime compatibility, declared dependencies, version policy, data boundary, tool reach, and static readiness. Only eligible candidates may be considered for model-mediated fit judgment. Fit may consider outcome relevance, evidence strength, context cost, latency, risk, and expected marginal value; production traces should expose stable reason codes without disclosing proprietary selection or composition machinery.

### Progressive Disclosure Pipeline

Progressive disclosure keeps procedural competence available without paying its full context cost or expanding its attack surface on every turn.

```text
[ Registry descriptor ]
          |
          v
[ Deterministic eligibility check ]
          |
          v
[ Select least sufficient Skill, workflow, tool path, worker, or Augment runtime component ]
          |
          v
[ Load canonical operating instructions ]
          |
          v
[ Load only task-relevant references, examples, and assets ]
          |
          v
[ Authorize executable dependencies and tools separately ]
          |
          v
[ Invoke -> observe -> verify -> record behavioral evidence ]
```

An Augment's complete distribution is not its prompt. Operator documentation, installers, manifests, support assets, tests, host adapters, and inactive skills remain outside model context until their actual function requires them. Progressive disclosure compiles the runtime-facing subset while the full Augment remains the governed product and custody boundary.

### Host Qualification Subset for Capability-Bearing Artifacts

Capability claims must name the state actually observed. The following host qualification states are ordered evidence thresholds for capability-bearing artifacts, not interchangeable synonyms for "active." They are a shared subset, not a complete Skill-package or Augment-product lifecycle; packaging, eligibility, selection and loading, documentation, delivery, publication, and observed value remain separately claimable states in the [public architecture crosswalk](https://github.com/Stunspot/stunspots-guide-to-ai-systems/blob/main/docs/agents-skills-augments-tools-and-capabilities.md#state-claims-must-stay-separate). For an Augment, the subset applies to its declared product version and entry path; "loaded" never means that the complete product architecture entered model context.

| State | Required Evidence | Claim Permitted |
| :--- | :--- | :--- |
| **Created** | A canonical Skill, Augment release manifest, runtime component, workflow, or supporting artifact exists in source custody. | The artifact has been authored. No host behavior is implied. |
| **Installed** | The artifact was placed in the intended host or distribution location with its required files. | The artifact is present on that host. Discovery and execution are not implied. |
| **Discoverable** | The intended host or registry enumerates the artifact through its supported discovery path. | The host can find the artifact. Selection or invocation is not implied. |
| **Statically ready** | Manifest, schema, links, dependencies, paths, hashes, and declared package checks pass. | The artifact satisfies declared static prerequisites. Runtime behavior is not implied. |
| **Invoked** | A trace proves that the host selected and loaded or executed the artifact's declared entry path in a real run. | The artifact participated in that observed run. Correct behavior is not implied. |
| **Behaviorally healthy** | Representative acceptance tests or production evidence show the invoked artifact meeting its outcome, boundary, and failure-handling contract. | The capability is qualified for the tested host, version, conditions, and evidence scope. |

Created is not installed. Installed is not discoverable. Discoverable is not statically ready. Statically ready is not invoked. Invoked is not behaviorally healthy. A healthy claim remains bounded to the host, adapter, model, version, task family, and failure conditions that were actually exercised.

The run trace should record candidate identifiers and versions, deterministic eligibility results, the selected capability-bearing artifact set, model-visible artifacts and hashes, disclosure-stage token cost, invoked tools or workers, and links to behavioral evidence. It should not emit proprietary selection machinery merely to make the trace look impressively transparent.

## The Reflection Trigger Model

Reflection must be used as a targeted diagnostic tool, not an automatic step appended to every turn. Unchecked reflection leads to "navel-gazing" loops where the model consumes high volumes of tokens to critique minor syntactic points without improving output correctness.

| Target Diagnostic Condition | Trigger Source | Key Operational Question | Bounding & Limits | Over-Reflection Mitigation |
| :---- | :---- | :---- | :---- | :---- |
| **Tool Invocation Failure** | Tool exception; malformed arguments. | *Which specific parameter violated the schema?* | Maximum of 2 consecutive repair attempts. | Inject compiler or schema errors directly into the context. |
| **Low Confidence Validation** | Output scorer drops below threshold. | *Which acceptance criterion was not satisfied?* | Max 1 reflection pass before escalation. | Freeze state; route to user with clear error highlighting. |
| **Conflict Detection** | Divergent tool outcomes; contradictory sources. | *Which source has the higher credential authority?* | Max 1 cross-check pass. | Halt execution and flag the conflict to the operator. |
| **Context Bloat Warning** | Ingested history exceeds 80% limit. | *What is the minimal summary of our progress?* | Run 1 context compression pass. | Discard historical details and retain only active state. |
| **Plan Divergence** | Action outcomes contradict task goal. | *Does the active plan still lead to the user's goal?* | No auto-reflection; force escalation. | Stop execution and display the drift log to the user. |

## Agentic Workflow Graph Model

Open-ended loops are powerful but introduce high variance and unconstrained execution risk. Enterprise agentic systems should run inside compiled workflow graphs or state machines where transitions are explicit, guarded, logged, and recoverable.

A workflow graph does not eliminate model reasoning. It constrains where that reasoning may occur and which transitions are legal after each state.

```text
+--------------------------------------------------------------------------------
| AGENTIC WORKFLOW GRAPH MODEL
+--------------------------------------------------------------------------------
|
| [ Goal Intake ]
|      |
|      v
| [ Classify Intent ]
|      |
|      v
| [ Resolve Scope / Identity / Policy ]
|      |
|      v
| [ Initialize Task State and Budgets ]
|      |
|      v
| [ Resolve Eligible Capabilities / Load Minimum Context ]
|      |
|      +--> no ready capability -> [ Degrade, Ask User, or Terminate ]
|      |
|      v
| [ Plan Node ]
|      |
|      v
| [ Plan Validation ]
|      |
|      +--> invalid / unsafe / over budget -> [ Escalate or Terminate ]
|      |
|      v
| [ Action Selection ]
|      |
|      v
| [ Tool Eligibility and Argument Validation ]
|      |
|      +--> missing info ---------------------> [ Ask User ]
|      |                                           |
|      |                                           v
|      |                                      [ Resume Scope or Plan ]
|      |
|      +--> unauthorized / high risk ---------> [ Human Approval / Escalation ]
|      |                                           |
|      |                                           +--> approved -> [ Action Selection ]
|      |                                           |
|      |                                           +--> rejected -> [ Terminate ]
|      |
|      v
| [ Tool Invocation ]
|      |
|      v
| [ Observation Capture ]
|      |
|      v
| [ Observation Verification ]
|      |
|      +--> verification failed -> [ Repair Node ]
|      |                              |
|      |                              +--> repair budget available -> [ Plan Node ]
|      |                              |
|      |                              +--> repair budget exhausted -> [ Escalate or Terminate ]
|      |
|      v
| [ State Update ]
|      |
|      v
| [ Completion / Termination Check ]
|      |
|      +--> incomplete and budget available -> [ Plan Node ]
|      |
|      +--> source conflict / low confidence -> [ Escalate ]
|      |
|      +--> complete -------------------------> [ Finalize ]
|                                                |
|                                                v
|                                           [ Terminate ]
|
+--------------------------------------------------------------------------------
| Rule:
|   Successful completion routes to Finalize, not Escalate. Escalation is an
|   abnormal or review-required path, not the normal completion path.
+--------------------------------------------------------------------------------
```

The graph components are defined as follows:

| Graph Component | System Role | Allowable Transitions | Guard Conditions |
| :--- | :--- | :--- | :--- |
| **Goal Intake** | Capture user request and convert it into a structured goal object. | Goal Intake -> Classify Intent | Request must be parseable and within platform policy. |
| **Classify Intent** | Determine task class, risk level, modality, and required capability. | Classify -> Scope | Classification must meet confidence threshold or route to clarification. |
| **Scope Resolution** | Resolve tenant, identity, permissions, data boundaries, and allowed tools. | Scope -> State Init; Scope -> Terminate | Active user/session token must be valid. |
| **State Init** | Create task state, trace envelope, budget vector, and autonomy boundary. | State Init -> Capability Resolution | Run manifest must be created successfully. |
| **Capability Resolution** | Filter candidates, select the least sufficient capability set, and load the minimum required procedural context. | Capability Resolution -> Plan; Ask User; Terminate | Every selected artifact must be eligible, versioned, statically ready, within context budget, and allowed by the active boundary. |
| **Plan Node** | Draft or update an execution plan. | Plan -> Plan Validation | Plan must be represented as structured steps, not freeform intention. |
| **Plan Validation** | Validate plan against scope, budgets, tools, policy, and risk. | Plan Validation -> Action Selection; Escalate; Terminate | Every step must map to an allowed graph edge and budget envelope. |
| **Action Selection** | Select the next action from the validated plan. | Action Selection -> Tool Eligibility | Selected action must match current state and step dependency rules. |
| **Tool Eligibility** | Confirm tool registration, permission, schema, cost, and side-effect class. | Tool Eligibility -> Tool Invocation; Ask User; Human Approval; Terminate | Tool must be allowed for the active user, tenant, and autonomy boundary. |
| **Tool Invocation** | Execute the approved tool call. | Tool Invocation -> Observation Capture | Tool execution must occur through the orchestrator, never directly from the model. |
| **Observation Capture** | Preserve raw tool output, error, timeout, or exception. | Observation Capture -> Observation Verification | Raw observation must be stored before interpretation. |
| **Observation Verification** | Validate returned payload against expected state and acceptance criteria. | Verify -> State Update; Repair; Escalate; Terminate | Only verified observations may update task state. |
| **Repair Node** | Attempt bounded correction after validation or tool failure. | Repair -> Plan; Escalate; Terminate | Repair count, retry count, and budget must remain within limits. |
| **Ask User** | Request missing information or disambiguation. | Ask User -> Scope; Ask User -> Plan; Ask User -> Terminate | Execution must suspend until user input is received. |
| **Human Approval / Escalation** | Route state to a human, safer model, or review queue. | Escalate -> Action Selection; Escalate -> Finalize; Escalate -> Terminate | Approval or rejection must be recorded in the trace. |
| **State Update** | Commit verified observation to versioned task state. | State Update -> Completion Check | Update must be transactional and trace-linked. |
| **Completion / Termination Check** | Determine whether the goal is complete, incomplete, blocked, or unsafe. | Check -> Plan; Finalize; Escalate; Terminate | Stopping condition must be explicit and externally verifiable. |
| **Finalize** | Compile validated output from task state and verified observations. | Finalize -> Terminate | Final response must be grounded in committed state. |
| **Terminate** | Close run, release resources, write trace, and emit terminal status. | End of run | Resources must be released and terminal code recorded. |

### Graph Compilation and State Transitions

Before execution, the graph layout is compiled and validated. The compiled graph becomes immutable for the duration of the run. The model may choose among allowed transitions but may not inject new states, rewrite guard logic, bypass validators, or mutate terminal behavior at runtime.

```text
+--------------------------------------------------------------------------------
| GRAPH COMPILATION CHECKPOINT
+--------------------------------------------------------------------------------
|
| 1. Verify every node has at least one legal outgoing transition,
|    except terminal nodes.
|
| 2. Verify every non-terminal cycle has an exit condition,
|    retry limit, budget limit, or escalation path.
|
| 3. Verify every edge has a deterministic guard.
|
| 4. Verify every tool-capable node has permission, schema,
|    budget, timeout, and observation-verification rules.
|
| 5. Verify every halt, failure, budget-exhaustion, and escalation
|    path can reach a terminal node.
|
| 6. Verify every selectable skill, Augment runtime component, workflow, and worker role has
|    version, provenance, eligibility, readiness, and disclosure rules.
|
| 7. Verify every terminal node writes trace, status, resource-release,
|    and final-state metadata.
|
+--------------------------------------------------------------------------------
| Compilation rule:
|   A workflow graph is valid only when success, failure, cancellation,
|   escalation, and budget exhaustion all have explicit terminal paths.
+--------------------------------------------------------------------------------
```

At each transition, the orchestrator writes a versioned checkpoint to durable state storage. This allows interrupted workflows to resume safely, replay deterministically, or terminate with a complete trace rather than leaving a half-imagined ghost-process rattling chains in the scheduler.

## Multi-Agent Delegation, Information Flow, and Synthesis

Multi-agent execution is a coordination choice, not a badge of sophistication. Adding a worker introduces another context, inference bill, failure surface, state boundary, and synthesis obligation. The parent orchestrator should delegate only when the subtask is separable and the expected gain in information, latency, or independent challenge exceeds those costs.

Several common multi-agent topology patterns have distinct operational characteristics:

| Pattern | Structure | Strength | Primary Risk | Best Fit |
| :--- | :--- | :--- | :--- | :--- |
| **Planner-Executor** | A stronger planner drafts steps; a cheaper executor performs bounded actions. | Reduces cost and isolates planning from execution. | Plan drift if environment changes mid-run. | Code tasks, research plans, controlled tool workflows. |
| **Supervisor-Worker** | A central supervisor routes tasks to specialized workers. | Restricts worker blast radius and tool access. | Supervisor bottleneck or routing failure. | Enterprise agents with domain-specific subagents. |
| **State-Machine Agent** | Model decisions occur only inside predefined graph nodes. | Strongest operational predictability. | Less flexible under novel tasks. | Production workflows with compliance or reliability constraints. |
| **Blackboard / Shared Workspace** | Agents coordinate through shared task state. | Good for parallel subproblem solving. | State corruption, duplicate work, coordination loops. | Research or sandboxed exploration with strong budgets. |
| **Specialist Swarm** | Peer agents communicate or spawn subtasks. | Maximum flexibility and coverage. | Runaway token spend, inconsistent state, circular delegation. | Experimental environments, not default production paths. |

The least-autonomous graph that can complete the task should be preferred. A static workflow graph with two guarded model calls is usually superior to a majestic swarm of tiny bureaucrats burning tokens in a circle.

### The Information-Gain Test

Before creating a worker, the orchestrator should estimate whether delegation can change the result or its delivery in a useful way:

```text
Expected Marginal Value of Worker =
    expected information gain
  + expected latency reduction from safe parallelism
  + expected value of genuinely independent challenge
  - inference and tool cost
  - coordination and state-transfer cost
  - parent synthesis and verification cost
  - correlated or common-cause failure risk
```

The estimate may be qualitative for one-off work and calibrated from traces for repeated workflows. Delegation is justified when the result is expected to be positive, the subtask has a crisp return contract, and concurrency will not violate dependency, authority, or side-effect constraints. A second worker receiving the same prompt, model, evidence, tools, and evaluator is replication, not independent verification; agreement may measure shared bias rather than truth.

Useful delegation patterns include searching genuinely disjoint source regions, executing independent deterministic checks, developing alternative hypotheses from separately controlled evidence, performing bounded specialist work, or challenging a draft with an evaluator whose inputs and incentives are not identical to the author's. Decomposition that merely turns one coherent thought into five context handoffs should remain local.

### Delegation Contract

A parent never delegates by sending a vague request and hoping the child inherits the right parts of reality. Every worker or subagent receives an explicit contract:

| Contract Field | Required Meaning |
| :--- | :--- |
| **Delegation and Parent IDs** | Stable identifiers connecting the worker run to its parent, mission, trace, and cancellation tree. |
| **Objective and Deliverable** | The bounded question to resolve and the exact form of the returned evidence packet or artifact. |
| **Scope and Exclusions** | Included systems, files, sources, time range, and explicitly prohibited work. |
| **Authority and Side Effects** | Allowed observations, tools, writes, credentials, approvals, and external consequences. Authority not granted remains prohibited. |
| **Input and Evidence Boundary** | Supplied state, authoritative sources, uncertainty, freshness, and claims the worker must not treat as established. |
| **State Custody** | Whether the worker has isolated state, parent-mediated state, or access to a governed shared workspace; identifies write ownership and merge rules. |
| **Budget and Deadline** | Token, tool, cost, time, retry, side-effect, and recursive-delegation limits. |
| **Acceptance and Verification** | Conditions the output must satisfy and which checks the worker may perform versus which require a separate verifier or parent. |
| **Stop, Cancel, and Escalate Conditions** | Completion boundary, invalidating evidence, permission limits, cancellation behavior, and exact route for blocked or risky work. |
| **Return Provenance** | Sources, observations, tool results, artifact hashes, unresolved contradictions, negative findings, and confidence boundaries accompanying the result. |
| **Synthesis Owner** | The parent or designated integrator accountable for reconciling the result with other state and producing the final claim or action. |

Delegation transfers bounded work, not final responsibility. The parent remains accountable for whether the subtask should have been delegated, whether the returned evidence satisfies the contract, how conflicts are resolved, and what reaches committed task state.

### Isolated, Parent-Mediated, and Shared State

| State Pattern | Default Use | Required Controls | Primary Risk |
| :--- | :--- | :--- | :--- |
| **Isolated Worker State** | Default for independent research, drafting, challenge, and specialist subtasks. | Minimal input packet, separate scratchpad, immutable parent snapshot, bounded return packet. | Missing context or duplicated work if the contract is incomplete. |
| **Parent-Mediated Exchange** | Preferred for most coordinated work. Workers return provenance-bearing packets; the parent decides what enters shared task state. | Stable handoff schema, versioned parent state, conflict checks, one synthesis owner. | Parent bottleneck and synthesis error. |
| **Governed Shared Workspace** | Only when workers must coordinate on interdependent state in near real time. | System-owned schema, append-only observations, explicit field ownership, optimistic concurrency or locks, leases, idempotency keys, and versioned merges. | State corruption, feedback loops, and one worker laundering another's assumption into apparent consensus. |
| **Direct Peer Messaging** | Exceptional low-risk coordination where the graph explicitly permits it. | Bounded message routes, hop limits, provenance retention, no authority inheritance, and parent-visible trace. | Circular delegation, hidden state, and uncontrolled context growth. |

Scratchpads are never shared truth. A worker may expose a structured finding, source, observation, question, or proposed state delta; another worker must not consume private deliberation as evidence. Shared state accepts verified observations and versioned proposals, not freeform confidence.

### Concurrency, Cancellation, and Late Results

Parallel work must execute against a dependency graph and concurrency budget. The orchestrator assigns each worker a lease, deadline, cancellation token, maximum recursive depth, and permitted commit surface. Workers that share a dependency should not race to mutate it. Mutating actions require idempotency and, where relevant, compensating or reconciliation paths.

Cancellation propagates from parent to descendants unless a separately authorized cleanup obligation requires bounded continuation. A cancelled worker loses permission to start new side effects. Results arriving after cancellation, deadline, superseding state, or mission completion are marked late and quarantined from automatic synthesis; the parent may inspect them, but they cannot silently overwrite current state. Resource release and terminal trace are mandatory for cancelled as well as successful workers.

### Synthesis and Common-Cause Failure

Worker outputs are provenance-bearing evidence packets, not votes. The synthesis owner compares claims to sources, authority, freshness, verification status, and the parent acceptance criteria. Contradictions remain visible until resolved; majority agreement does not erase a better-grounded minority result. Negative findings and failed searches are retained when they constrain the final conclusion.

Common-cause failure occurs when supposedly independent workers share the cause of error: the same ambiguous instructions, model family, retrieved corpus, parser, tool, stale state snapshot, evaluator, or hidden assumption. Diversity earns confidence only when it changes a causal dependency relevant to the failure under investigation. Multi-agent evaluation must therefore record not merely worker count, but worker provenance, shared dependencies, unique evidence contribution, conflicts, and which findings changed the synthesized result.

The parent should measure the realized value of delegation after the run: accepted new evidence, defects caught, useful alternatives produced, critical-path latency saved, additional cost incurred, synthesis effort, and failures introduced. Repeated worker patterns that do not improve accepted outcomes should be collapsed into a cheaper single-agent or deterministic path.

## Loop Budgets, Tool Budgets, and SRE Timeout Policies

Operational budget enforcement is the primary defense against runaway agentic behavior. A loop budget is not a post-hoc billing report. It is an active control signal that determines whether an agent may continue, compress context, downgrade capability, request approval, or terminate.

Agentic budgets must be modeled as a vector, not a single scalar, because tokens, tool calls, dollars, wall-clock time, retries, memory writes, and side effects are different resource dimensions. They can be converted into dollars for cost accounting, but the orchestrator should still enforce each dimension independently.

Let an agent run `R` be assigned a budget vector:

```text
B = {
  input_tokens_max,
  output_tokens_max,
  capability_context_tokens_max,
  capability_invocations_max,
  tool_calls_max,
  external_api_calls_max,
  worker_spawns_max,
  concurrent_workers_max,
  wall_clock_seconds_max,
  inference_cost_usd_max,
  retry_count_max,
  reflection_passes_max,
  context_tokens_max,
  memory_writes_max,
  side_effects_max
}
```

At step `t`, the orchestrator tracks observed consumption:

```text
U_t = {
  input_tokens_used,
  output_tokens_used,
  capability_context_tokens_used,
  capability_invocations_used,
  tool_calls_used,
  external_api_calls_used,
  worker_spawns_used,
  concurrent_workers_peak,
  wall_clock_seconds_used,
  inference_cost_usd_used,
  retry_count_used,
  reflection_passes_used,
  context_tokens_used,
  memory_writes_used,
  side_effects_used
}
```

Remaining budget is computed per dimension:

```text
R_t[d] = B[d] - U_t[d]
```

The run must halt, degrade, compress, or escalate when any required budget dimension is exhausted:

```text
TerminateOrEscalate if exists d such that R_t[d] <= 0
```

### Scalar Cost Accounting

For business reporting, budget dimensions may also be scalarized into a common monetary cost estimate:

```text
Cost_t =
  input_tokens_used  * price_per_input_token
+ output_tokens_used * price_per_output_token
+ tool_calls_used    * price_per_tool_call
+ api_calls_used     * price_per_external_api_call
+ gpu_seconds_used   * price_per_gpu_second
+ human_review_used  * price_per_review_unit
```

Scalar cost is useful for billing and cost-per-success analysis. It must not replace independent hard caps on safety-critical dimensions such as side effects, memory writes, wall-clock time, or privileged tool calls.

### Progressive Interval Estimation

To prevent agents from spending resources on hopeless trajectories, the orchestrator should run a Progressive Interval Estimation protocol. At each step, the system estimates the remaining resource cost required to complete the task.

```text
PIE_t[d] = [L_t[d], U_t[d]]
```

Where:

| Symbol | Meaning |
| :--- | :--- |
| `L_t[d]` | Lower-bound estimate for remaining cost in dimension `d`. |
| `U_t[d]` | Upper-bound estimate for remaining cost in dimension `d`. |
| `R_t[d]` | Remaining budget in dimension `d`. |

The orchestrator should stop or escalate when the remaining budget is below the lower-bound estimated completion cost:

```text
EarlyStop if exists d such that R_t[d] < L_t[d]
```

For example, if a task has only two tool calls remaining but the lower-bound estimate requires at least four more tool calls, the loop should not continue pretending optimism is a scheduling policy.

### Budget Cap Matrix

The following caps are illustrative policy defaults. Real values must be calibrated by model price, tenant tier, task criticality, data sensitivity, latency SLO, and expected business value.

| Budget Type | Unit | Research Assistant | Code Workspace | Incident SRE Agent | Enforcement Owner |
| :--- | :--- | ---: | ---: | ---: | :--- |
| **Step Budget** | Completed graph transitions | 15 | 30 | 10 | Orchestrator state machine |
| **Tool-Call Budget** | Tool invocations | 30 | 50 | 15 | Tool gateway / policy interceptor |
| **External API Budget** | Paid or networked calls | 5 | 10 | 2 | API gateway and tool proxy |
| **Input Token Budget** | Input tokens per run | 200,000 | 400,000 | 100,000 | Gateway and context compiler |
| **Output Token Budget** | Output tokens per run | 30,000 | 60,000 | 15,000 | Model router / gateway |
| **Capability Context Budget** | Skill or Augment-component runtime tokens loaded | 30,000 | 60,000 | 20,000 | Capability resolver and context compiler |
| **Capability Invocation Budget** | Skill, workflow, or Augment-component invocations | 5 | 8 | 4 | Capability resolver and orchestrator |
| **Wall-Clock Budget** | Seconds | 300 | 600 | 120 | Orchestrator timeout controller |
| **Inference Cost Budget** | USD | `$2.00` | `$5.00` | `$1.00` | Billing and quota controller |
| **Retry Budget** | Consecutive attempts | 3 | 5 | 2 | Circuit breaker and retry policy |
| **Reflection Budget** | Diagnostic passes | 1 | 2 | 1 | Orchestrator |
| **Worker Spawn Budget** | Child worker runs | 4 | 4 | 2 | Delegation controller |
| **Concurrency Budget** | Simultaneously active workers | 2 | 3 | 2 | Scheduler and run coordinator |
| **Context Growth Budget** | Active context tokens | 100,000 | 200,000 | 50,000 | Context compiler |
| **Memory-Write Budget** | Persistent writes | 2 | 5 | 0 | Memory write gate |
| **Side-Effect Budget** | Mutating actions | 0 | 2 local workspace mutations | 0 | Tool policy layer and sandbox |

### SRE Timeout and Circuit-Breaker Policies

Budget enforcement should occur at multiple layers so no single model instruction, tool bug, or gateway failure can create an unbounded loop.

| Control | Trigger | Enforcement Action | Recovery Path |
| :--- | :--- | :--- | :--- |
| **Wall-Clock Timeout** | Run exceeds allowed duration. | Terminates the run, releases resources, and records timeout state. | Return partial result or escalation packet. |
| **Repeated Tool Call Breaker** | Same tool and argument hash repeats beyond threshold. | Blocks additional identical calls. | Enter repair, ask user, or escalate. |
| **Retry Storm Breaker** | Repeated transient failures or client retries. | Applies exponential backoff with jitter and caps retries. | Resume only after cooldown or operator approval. |
| **Budget Exhaustion Gate** | Any budget vector dimension reaches zero. | Stops execution before next model or tool call. | Return budget-exhausted status or request budget approval. |
| **Context Pressure Gate** | Active context exceeds configured threshold. | Runs compression node or halts if compression is unsafe. | Resume with compressed state and trace pointer. |
| **Privileged Action Gate** | Proposed write, financial action, communication, or infrastructure mutation. | Suspends execution pending approval. | Continue after approval or terminate on rejection. |
| **Safety Circuit Breaker** | Injection, unauthorized access, data leakage, or policy breach. | Fails closed and preserves trace. | Security review, policy update, or user-facing denial. |

Budget doctrine:

```text
The model may estimate cost.
The orchestrator measures cost.
The gateway enforces cost.
The trace records cost.
The user or supervisor approves budget expansion.
```

## Scratchpads, Memory, and State Governance

Uncontrolled state growth is a primary driver of agentic degradation. As an agent loop executes, raw tool outputs, intermediate plans, reflection notes, partial failures, and validation critiques accumulate. Without governance, this material bloats context, contaminates memory, increases latency, and encourages the model to reuse stale or unverified assumptions.

Agentic systems must separate memory by tenure, authority, mutability, and audit purpose.

```text
+--------------------------------------------------------------------------------
| STATE GOVERNANCE PLATFORM
+--------------------------------------------------------------------------------
|
| Ephemeral Scratchpad
|   - step-local working notes
|   - model-readable and model-writable
|   - discarded or compressed after step transition
|
| Structured Task State
|   - machine-readable run state
|   - system-owned, model-readable
|   - versioned after each verified transition
|
| Retrieved Evidence
|   - source-grounded contextual material
|   - read-only to the model
|   - scoped by permission, freshness, and task relevance
|
| Tool Observations
|   - raw and parsed tool results
|   - system-owned, append-only
|   - never editable by the model
|
| Persistent Memory
|   - long-term user or organizational memory
|   - write-gated after verification
|   - not directly writable by active model loops
|
| Execution Trace / Audit Record
|   - immutable chronological run record
|   - read-only after write
|   - used for replay, audit, incident response, and evaluation
|
+--------------------------------------------------------------------------------
| Rule:
|   Scratchpads help the model think. Task state tells the system what is true.
|   Tool observations prove what happened. Audit traces preserve why it happened.
+--------------------------------------------------------------------------------
```

| Memory / State Category | Tenure and Lifespan | Access Permissions | Storage Medium | Update Rules |
| :--- | :--- | :--- | :--- | :--- |
| **Ephemeral Scratchpad** | Step-local; expires at step transition or compression boundary. | Model read/write; system may inspect and discard. | Runtime context or local cache. | May contain working notes, but cannot be treated as ground truth. |
| **Structured Task State** | Active run lifespan. | System read/write; model read; model proposes changes indirectly. | Redis, PostgreSQL, durable checkpointer. | Updated only through validated state transitions using immutable schema versions. |
| **Retrieved Evidence** | Step-level or run-level depending on source tenure. | Model read-only. | Context cache, retrieval packet store. | Must retain source ID, timestamp, permission scope, and freshness metadata. |
| **Tool Observations** | Step-level during run; archived after termination. | System append-only; model read-only after parsing. | Versioned run log. | Ingested directly from tool APIs; records success, failure, timeout, and raw payload pointer. |
| **Persistent Memory** | Long-term across sessions. | System write-gated; model read through retrieval; model cannot directly write. | Vector DB, relational DB, document store. | Writes require post-run verification, source support, and tenure metadata. |
| **Execution Trace** | Permanent or retention-policy-bound. | Append-only during run; read-only after termination. | Secure trace store. | Captures prompts, model versions, tool calls, observations, state transitions, budgets, and terminal code. |
| **Audit Record** | Permanent for regulated workflows. | Compliance/SRE/security read-only. | WORM or tamper-evident storage. | Captures approval events, policy versions, exception records, and accountability boundaries. |

### State Contamination and Context Compression

State contamination occurs when an agent references stale observations, unverified assumptions, discarded scratchpad notes, or failed tool attempts as if they were verified facts. The orchestrator prevents this through state-tenure rules and compression gates.

When active context usage exceeds a configured threshold, such as 80% of the model context limit, the system should pause execution and run a compression node.

A safe compression node must preserve:

| Must Preserve | Reason |
| :--- | :--- |
| Active goal and acceptance criteria | Prevents goal drift. |
| Current plan and dependency state | Allows execution to resume correctly. |
| Verified observations | Maintains factual grounding. |
| Open questions and blocked steps | Prevents premature completion. |
| Budget state | Prevents hidden overruns. |
| Tool-call IDs and trace pointers | Preserves replayability. |
| Escalation and approval state | Prevents bypassing human gates. |

A compression node must discard or demote:

| Should Discard or Demote | Reason |
| :--- | :--- |
| Raw deliberation drafts | They are not durable state. |
| Failed plans superseded by verified state | Prevents stale plan reuse. |
| Redundant tool outputs already summarized into verified observations | Reduces context bloat. |
| Unsupported model assumptions | Prevents memory poisoning. |
| Low-value reflection chatter | Avoids over-reflection loops. |

Compression is not memory promotion. Compression summarizes active run state; persistent memory promotion requires separate verification gates after the run.

## Tool Selection Policy Model

The orchestrator, not the model, is the authority governing tool dispatch. The model may propose a tool and draft arguments, but the system must validate eligibility, permissions, schemas, budgets, risk class, and side-effect boundaries before execution.

```text
+--------------------------------------------------------------------------------
| TOOL SELECTION POLICY MODEL
+--------------------------------------------------------------------------------
|
| [ Model proposes tool call ]
|      |
|      v
| [ Tool Registry Lookup ]
|      |
|      +--> tool not registered -> [ Block / Repair / Ask User ]
|      |
|      v
| [ Schema Validation and Argument Normalization ]
|      |
|      +--> malformed args -> [ Repair Attempt or Clarification ]
|      |
|      v
| [ Security and Permission Check ]
|      |
|      +--> unauthorized -> [ Fail Closed or Escalate ]
|      |
|      v
| [ Budget and Rate-Limit Check ]
|      |
|      +--> over budget -> [ Terminate, Defer, or Request Approval ]
|      |
|      v
| [ Side-Effect Risk Classification ]
|      |
|      +--> read-only / low risk -> [ Dispatch ]
|      |
|      +--> write / financial / external comms / infra -> [ Human Approval Gate ]
|                                                        |
|                                                        +--> approved -> [ Dispatch ]
|                                                        |
|                                                        +--> rejected -> [ Terminate or Revise ]
|      |
|      v
| [ Tool Dispatch ]
|      |
|      v
| [ Observation Capture and Verification ]
|
+--------------------------------------------------------------------------------
| Rule:
|   Tool failure does not always mean immediate hard stop. The response depends
|   on risk: repair low-risk schema issues, ask for missing inputs, degrade when
|   safe, and fail closed for unauthorized or high-impact actions.
+--------------------------------------------------------------------------------
```

The system evaluates tool eligibility through a policy matrix.

| Tool Category | Allowed Actions | Permission Scope | Side-Effect Risk | Validation and Grounding Check | Default Approval Policy |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Read-Only Lookup** | Search documentation, logs, public sources, or approved internal indexes. | Active user or tenant read scope. | None to low. | Verify source metadata, permission scope, and freshness. | No human approval unless sensitive source expansion is requested. |
| **Retrieval Vectors** | Query corporate vector databases or evidence stores. | Active session and corpus permission scope. | None. | Verify document IDs, access policy, retrieval timestamp, and citation packet. | No human approval for authorized read-only retrieval. |
| **Live API Lookups** | Fetch active prices, order status, exchange rates, tickets, or inventory. | Authorized API key and user entitlement. | Low to moderate depending on endpoint. | Parse returned payload against schema and preserve raw observation. | No approval for read-only calls; approval for state-changing calls. |
| **Calculators / Code Sandbox** | Execute arithmetic, deterministic scripts, tests, parsers, or local transformations. | Local sandbox. | Low unless writing files or executing untrusted code. | Capture code, inputs, outputs, errors, and runtime limits. | No approval for read-only sandbox execution; approval for file mutation if policy requires. |
| **File System** | Read workspace files, propose edits, write local diagnostic artifacts. | Workspace sandbox. | Moderate. | Verify path allowlist, diff, file signatures, and post-write state. | Approval required for destructive, broad, or nonlocal writes. |
| **Database Queries** | Query approved schemas or write gated records. | Read-only or scoped write connection. | None for read-only; high for writes. | SQL allowlist, row-level security, transaction log, and post-action verification. | Writes require approval unless explicitly preauthorized. |
| **Email / Calendar** | Draft messages, inspect schedules, create draft events, propose replies. | User session scope. | High for external communication. | Verify recipients, content, timing, and user intent. | Human approval required before sending or creating external commitments. |
| **Procurement / Payment API** | Compare vendors, prepare purchase requests, inspect invoices. | Secure billing or procurement scope. | High financial risk. | Validate amount, vendor, approval chain, contract terms, and budget. | Human or supervisor approval required before execution. |
| **Infrastructure Tools** | Inspect metrics, logs, deploy state, or propose remediation. | SRE diagnostic scope. | High for mutations. | Verify blast radius, command target, rollback path, and approval record. | Mutating actions require operator approval. |
| **Review Queues** | Route tasks to manual inspection, approval, compliance, or escalation queues. | System workflow scope. | Low direct side-effect; may affect process latency. | Log reason, target queue, severity, and evidence packet. | No approval required to request review. |

### Cognitive Emulation vs. Explicit Tool Execution

Models can perform simple reasoning directly, but they are unreliable substitutes for deterministic systems when precision, external state, auditability, or side effects matter. The orchestrator must decide when a model may answer from reasoning and when it must call a tool.

| Task Type | Direct Model Reasoning Acceptable? | Tool Required? | Reason |
| :--- | :---: | :---: | :--- |
| **Low-stakes arithmetic estimate** | Yes | No | Approximation is acceptable and no external state is involved. |
| **Exact arithmetic, finance, engineering, or compliance calculation** | No | Yes | Precision and replayability are required. |
| **Current external fact lookup** | No | Yes | External state may have changed. |
| **Database or account status** | No | Yes | Must reflect authoritative system state. |
| **Code execution or test result** | No | Yes | Generated claims must be verified by execution. |
| **Tool availability or API result** | No | Yes | The model cannot infer whether an external call succeeded. |
| **High-stakes recommendation** | Limited | Usually | Requires source grounding, validation, and often review. |
| **Creative drafting or summarization from provided context** | Yes | No, unless source retrieval is needed | The task is generative and low side-effect. |

The rule is not “the model must never calculate.” The rule is stricter and more useful:

```text
Use model reasoning for low-risk synthesis.
Use tools for precision, current facts, external state, code execution,
financial or legal implications, audit requirements, and side effects.
```

This prevents cognitive emulation from masquerading as verified action. A model may suggest that a database update should happen. Only the tool can prove that it did.

## Termination and Escalation Framework

An agentic loop must never rely on the model's internal judgment as the sole stopping mechanism. Termination and escalation are programmatic contracts that determine when a run succeeds, pauses, degrades, requests help, fails closed, or releases resources.

Every agent run should terminate through an explicit terminal code.

| Termination Code | Classification | Trigger | Required Orchestrator Action |
| :--- | :--- | :--- | :--- |
| **SUCCESS** | Normal completion | Output meets goal, validation, grounding, and safety criteria. | Finalize response, close task state, release resources, and write trace. |
| **PARTIAL_SUCCESS** | Graceful degradation | Primary goal achieved but secondary actions failed, timed out, or were unavailable. | Return completed work, disclose limitations, record unresolved items, and close or defer remainder. |
| **IMPOSSIBLE** | Explicit handback | Required condition cannot be satisfied with available tools, data, authority, or budget. | Stop and explain the blocking condition. |
| **MISSING_INFO** | Explicit handback | Required input fields or choices are absent. | Suspend loop and ask user or operator for specific missing information. |
| **AMBIGUOUS_INTENT** | Explicit handback | User goal maps to multiple conflicting plans or risk classes. | Request clarification or route to human review. |
| **CONFIRM_REQUIRED** | Human approval | Proposed action requires approval due to write, cost, communication, or risk. | Suspend execution and present approval packet. |
| **REVIEW_REQUIRED** | Human review | Workflow is regulated, low-confidence, disputed, or policy-sensitive. | Route state, evidence, and recommendation to review queue. |
| **BUDGET_EXHAUSTED** | System intercept | Any required budget dimension reaches zero. | Stop before next model/tool call and record budget state. |
| **TIMEOUT** | System intercept | Wall-clock duration exceeds configured limit. | Terminate run, release resources, and return timeout status or escalation packet. |
| **VALIDATION_FAIL** | Quality halt | Output, observation, schema, or action result fails validation after allowed repair attempts. | Stop, repair once if allowed, or escalate based on risk. |
| **LOW_CONFIDENCE** | Quality halt | Scorer or verifier falls below configured confidence threshold. | Suspend autonomous execution and route to safer model, user, or human review. |
| **SOURCE_CONFLICT** | Validation halt | Retrieved or observed sources directly conflict on task-critical facts. | Freeze affected claim, preserve evidence, and request review or additional source resolution. |
| **REPEATED_FAILURE** | Resilience halt | Tool calls, plan repair, or retries fail beyond configured limits. | Trip circuit breaker and return failure or escalation packet. |
| **PERMISSION_DENIED** | Security guard | Requested tool, data, action, or state write exceeds active permission scope. | Block action; continue only if safe alternative exists. Escalate repeated or suspicious attempts. |
| **UNSAFE_DETECTION** | Safety guard | Injection, exfiltration, unsafe content, unauthorized mutation, or policy breach is detected. | Fail closed for high-severity cases; preserve trace and route to security review when warranted. |
| **UNAVAILABLE_DEP** | Dependency failure | Required tool, database, provider, or service is unavailable. | Use safe degraded mode when possible; otherwise stop and report dependency failure. |
| **USER_CANCEL** | Explicit cancellation | User or operator aborts the run. | Halt execution, release resources, record cancellation, and preserve trace. |

### Escalation Routing Model

```text
+--------------------------------------------------------------------------------
| ESCALATION ROUTING MODEL
+--------------------------------------------------------------------------------
|
| [ Trigger Detected ]
|      |
|      v
| [ Classify Trigger ]
|      |
|      +--> Safety / security / unauthorized action
|      |       |
|      |       v
|      |   [ Fail Closed ]
|      |       preserve trace | block action | notify security if severity warrants
|      |
|      +--> Write / purchase / communication / infrastructure mutation
|      |       |
|      |       v
|      |   [ Human Approval Gate ]
|      |       render action packet | await approval | continue or terminate
|      |
|      +--> Missing information / ambiguous intent
|      |       |
|      |       v
|      |   [ Ask User / Operator ]
|      |       suspend run | request specific input | resume after answer
|      |
|      +--> Low confidence / source conflict / validation uncertainty
|      |       |
|      |       v
|      |   [ Review Queue or Safer Model ]
|      |       preserve evidence | route to specialist | continue only after validation
|      |
|      +--> Dependency outage / capacity constraint
|              |
|              v
|          [ Degraded Mode / Safe Fallback ]
|              downgrade | defer | cached-safe response | clean unavailable status
|
+--------------------------------------------------------------------------------
| Rule:
|   Escalation is not failure. It is controlled transfer of decision authority
|   from the autonomous loop to a safer actor, policy, or execution path.
+--------------------------------------------------------------------------------
```

### Escalation Trigger Matrix

| Failure / Risk State | Severity | Target Escalation Endpoint | System Recovery Action |
| :--- | :--- | :--- | :--- |
| **High-Impact Mutation** | High | User or operator confirmation gate | Suspend execution; render proposed action, parameters, blast radius, and rollback path. |
| **Financial Commitment** | High | Manager or procurement approval queue | Freeze action until budget and approval chain are confirmed. |
| **External Communication** | Moderate to high | User approval gate | Draft only; send only after explicit approval. |
| **Missing Input Data** | Low | User clarification | Pause loop and request specific missing field. |
| **Ambiguous Goal** | Low to moderate | User or supervisor clarification | Present candidate interpretations and await selection. |
| **Low Scorer Confidence** | Moderate | Specialist model or review queue | Route state to stronger verifier or human reviewer. |
| **Tool Failure Exceptions** | Moderate | Local repair path or dependency fallback | Retry within budget, switch equivalent tool, or return degraded status. |
| **Budget Limit Reached** | Moderate to high | Budget approval queue | Freeze run and require explicit budget release. |
| **Database or Provider Outage** | Moderate to high | SRE or degraded-mode controller | Switch to read-only backup, fallback provider, cached-safe response, or unavailable status. |
| **Security Guard Breach** | High | Security Operations Center | Kill or suspend run, preserve trace, revoke credentials only for confirmed compromise. |
| **Repeated Permission Denial** | Moderate to high | Security or compliance review | Block further privileged attempts and inspect trace for prompt injection or abuse. |

Termination doctrine:

```text
Every loop must have a finish line.
Every failure must have a terminal path.
Every escalation must identify who receives authority next.
Every terminal state must release resources and write trace.
```

## Failure Modes and Agentic Pathologies

Agentic systems introduce failure surfaces that do not exist in traditional request-response software. The system can fail not only by producing a wrong answer, but by taking the wrong path, calling the wrong tool, spending too much, escalating too late, writing bad memory, or refusing to stop.

| Pathology Family | Observed Symptom | Underlying Root Cause | Telemetry Indicator | Immediate Containment | Long-Term Architectural Remedy |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Runaway Loops** | System repeats identical planning or repair steps. | Vague termination rules, missing exit edge, or parser failure. | Repeated transition hashes; step count exceeds plan bound. | Force terminal state and preserve trace. | Compile graph loops with hard step caps and explicit exits. |
| **Tool Spam** | Tool-call frequency spikes. | Aggressive triggers, weak tool-selection policy, or reflection loop. | Tool calls per run/minute exceed threshold. | Suspend tool access for run; enter repair or terminate. | Enforce tool budgets, duplicate-call detection, and policy gates. |
| **Plan / Goal Drift** | Plan strays from user goal or acceptance criteria. | Broad planning prompt, stale context, or unbounded decomposition. | Semantic distance from goal increases across plan revisions. | Pause and rerun plan validation. | Anchor plan to structured goal object and compiled graph nodes. |
| **Context Bloat** | Latency rises; model ignores instructions or loses key facts. | Raw outputs, drafts, and reflections appended without compression. | Context usage exceeds threshold; retrieval omissions rise. | Run compression node or halt if unsafe. | Govern scratchpad lifecycle and preserve only active verified state. |
| **Memory Poisoning** | Later steps cite inaccurate or unsupported facts. | Unverified observations or assumptions committed to memory. | Memory entries lack source support or validator ID. | Quarantine memory write; reload from verified trace. | Route persistent memory writes through post-run verification gates. |
| **Hallucinated Observation** | Model claims a tool ran or succeeded when it did not. | Model bypasses tool return parser or infers success. | Tool registry shows no matching invocation or no verified result. | Halt loop and mark grounding violation. | Separate intended, attempted, observed, verified, and committed states. |
| **Premature Termination** | Loop stops before goal is complete. | Weak completion check or model-declared success without evidence. | Terminal code conflicts with failed validation state. | Reopen run only through orchestrator; resume from checkpoint. | Require verified acceptance criteria before SUCCESS. |
| **Refusal to Stop** | Loop continues after success or terminal condition. | Reflection loop ignores completion state or graph lacks terminal edge. | Step count rises after success criteria already met. | Force Finalize -> Terminate transition. | Independent completion validator and hard terminal guards. |
| **Over-Reflection** | High token spend on minor critique without state improvement. | Reflection invoked automatically after every step. | Reflection tokens high; state delta near zero. | Skip reflection and continue or terminate. | Trigger reflection only on specific diagnostic conditions. |
| **Redundant Decomposition** | Duplicate subtasks appear in plan. | Missing dependency map or subtask signature tracking. | Identical subtask hashes in active plan. | Merge duplicates and update dependency tree. | Limit recursive decomposition depth and require unique subtask IDs. |
| **Duplicate Actions** | Identical API requests sent repeatedly. | Missing transaction locks, idempotency keys, or retry controls. | Matching API call signatures within short interval. | Block duplicates and inspect run state. | Enforce idempotency keys and duplicate-dispatch guards. |
| **Budget Blowout** | Token, tool, or dollar spend spikes. | Unbounded loop, retry storm, or missing budget enforcement. | Cost exceeds run budget or projected completion cost. | Terminate or freeze pending approval. | Enforce vector budgets and progressive interval estimation. |
| **Stale State** | Agent plans from outdated observations. | Missing cache invalidation or state-tenure rules. | State timestamp lags latest tool observation. | Invalidate active state and rerun lookup. | Bind state entries to source tenure, timestamp, and authority. |
| **Permission Creep** | Model attempts unauthorized tools or data access. | Broad credentials exposed to model context or weak policy gate. | Permission denial events, tool mismatch, suspicious escalation attempts. | Block action and inspect for injection. | Use least-privilege credentials and active user session scope. |
| **Tool Overreach** | Complex or costly APIs used for simple tasks. | Missing deterministic path or weak tool-use heuristic. | High-cost tool used for low-risk lookup or calculation. | Reject tool call and route to local deterministic method. | Add least-tool policy and cheap deterministic alternatives. |
| **Coordination Failure** | Peer workers stall waiting for each other. | Circular dependencies or missing blackboard state rules. | Workflow graph state unchanged while workers remain active. | Terminate or collapse to supervisor path. | Enforce static DAGs, dependency tracking, and supervisor arbitration. |
| **Capability Overload** | The run loads many plausible skills, references, or Augment components and performs worse as context expands. | Discovery is treated as permission to load; no least-sufficient selection or disclosure budget. | Capability-context tokens rise while accepted outcome and state delta remain flat. | Unload nonessential material and resume from a clean checkpoint. | Separate discovery, selection, loading, and invocation; enforce progressive disclosure budgets. |
| **Phantom Readiness** | An installed or visible capability is reported as active or production-ready despite never being invoked or tested. | Lifecycle states collapsed into one optimistic label. | Readiness claim lacks host discovery trace, invocation trace, or behavioral evidence. | Downgrade the claim to the last observed lifecycle state. | Require created, installed, discoverable, statically ready, invoked, and behaviorally healthy evidence separately. |
| **Augment Fragmentation** | A product promise depends on disconnected prompts, persona files, undocumented tools, or host-specific steps that cannot be installed and operated coherently. | An Augment is treated as a loose collection rather than a governed outcome architecture. | Missing canonical custody, package manifest, host adapter, support path, or end-to-end acceptance evidence. | Freeze distribution claims and identify the broken product boundary. | Govern the complete Augment lifecycle across competence, runtime, evidence, packaging, support, and distribution. |
| **Common-Cause Consensus** | Multiple workers agree confidently on the same wrong conclusion. | Workers share the same ambiguous prompt, model, evidence source, parser, tool, or evaluator. | High agreement with low source diversity or identical dependency lineage. | Preserve disagreement tests and seek a genuinely independent observation or method. | Track causal dependencies and qualify independence rather than counting agents. |
| **Orphaned Worker** | Child execution continues after parent cancellation, deadline, or terminal success. | Cancellation does not propagate or worker leases are unenforced. | Active worker trace under a terminal parent; late writes or side effects. | Revoke new actions, cancel descendants, quarantine late results, and reconcile side effects. | Use hierarchical cancellation tokens, leases, deadlines, and idempotent commit guards. |
| **Synthesis Laundering** | An unsupported worker claim enters final state without its provenance, conflict, or uncertainty. | Parent treats worker output as authority or majority vote. | Final claim lacks source pointer, verification status, or synthesis decision record. | Remove the claim from committed state and reconstruct from evidence packets. | Make the parent synthesis owner preserve lineage and resolve claims by evidence quality. |
| **Validator Retry Storm** | Outputs repeatedly fail schema or safety checks and trigger retries. | Bad prompt contract, incompatible model, or over-strict validator. | Retry count, validator CPU, and latency spike together. | Cap retries and fail closed or escalate. | Add schema-specialized route and validator regression tests. |
| **Human-Review Queue Saturation** | Runs pile up waiting for approvals. | Too many workflows route to human gates or approval policy is too broad. | Review queue age and pending count exceed threshold. | Defer low-priority reviews and fail closed for high-risk expired approvals. | Calibrate approval thresholds and add specialized reviewer queues. |
| **Memory-Write Poisoning** | Bad long-term memory persists across sessions. | Weak memory promotion gate or unsupported summary. | Future runs retrieve low-grounding memory entry. | Quarantine memory block and rebuild from trace. | Require evidence-backed memory writes with expiration and source links. |
| **Tool Credential Expiry** | Valid plan fails because tool auth expires mid-run. | Long-running workflow outlives credential TTL. | 401/403 tool errors after previous success. | Refresh token through approved path or pause run. | Bind credential tenure to run duration and renew safely before expiry. |
| **Observation Parser Drift** | Tool output is misread after API/schema changes. | Parser version no longer matches tool response. | Parse errors, missing fields, or wrong normalized state. | Halt affected tool path and preserve raw payload. | Version tool schemas and test parsers against provider changes. |
| **Idempotency Failure** | Retry performs side effect multiple times. | Missing idempotency keys or transaction locks. | Duplicate external records, charges, messages, or writes. | Stop retries and reconcile external state. | Require idempotency keys for all mutating tools. |
| **Escalation Bypass** | High-risk action proceeds without approval. | Tool risk misclassification or policy guard missing. | Mutating action lacks approval trace. | Revoke action path and open incident. | Make approval state a required transition guard. |

Pathology doctrine:

```text
A wrong final answer is only one failure mode.
A wrong trajectory, wrong tool, wrong state write, wrong escalation,
or wrong budget decision can be just as damaging.
```

## Agent Evaluation and Observability Guidance

Evaluating agentic systems is different from scoring traditional request-response engines. The final answer matters, but so does the path taken to reach it. A run can produce an acceptable final answer while wasting budget, calling unauthorized tools, skipping validation, contaminating memory, or narrowly avoiding a dangerous action.

Agent evaluation must therefore measure both end-state quality and trajectory quality.

### Agent Run Trace Requirements

Every run must produce an immutable Agent Run Trace. This trace is the foundation for debugging, regression testing, compliance replay, incident response, and cost-per-success analysis.

| Trace Field | Purpose |
| :--- | :--- |
| `run_id` | Stable identifier for the full agent run. |
| `tenant_id` / `user_scope` | Binds execution to authority, quota, and audit context. |
| `goal_object` | Captures the structured target the agent was trying to satisfy. |
| `autonomy_boundary_version` | Records which decision rights were active. |
| `workflow_graph_version` | Identifies the compiled graph used for transitions. |
| `capability_registry_version` | Identifies the discoverable capability-and-evidence registry and deterministic eligibility policy used for the run. |
| `capability_selection` | Records candidate IDs and versions, eligibility reason codes, selected skills, workflows, Augment runtime components, loaded artifacts and hashes, and disclosure cost. |
| `model_versions` | Records planner, executor, verifier, and routing model versions. |
| `prompt_template_versions` | Supports replay and prompt-regression analysis. |
| `tool_registry_version` | Identifies which tools and schemas were available. |
| `state_checkpoints` | Captures task state after each verified transition. |
| `tool_calls` | Records tool name, arguments hash, request ID, result status, and observation pointer. |
| `delegation_records` | Captures worker contracts, parent-child lineage, authority, state pattern, budgets, cancellation tree, and returned evidence packets. |
| `synthesis_record` | Preserves which worker findings were accepted, rejected, conflicted, or superseded and the evidence basis for each decision. |
| `budget_vector` | Tracks tokens, cost, calls, retries, time, context, and memory writes. |
| `validation_results` | Records schema, safety, grounding, and acceptance checks. |
| `escalation_events` | Captures approval requests, human decisions, and review outcomes. |
| `terminal_code` | Explains how and why the run ended. |

### Trajectory Evaluation vs. End-State Scans

End-state scans alone are insufficient. A final answer may be correct even though the agent:

* exceeded budget
* called redundant tools
* used stale observations
* skipped a required approval
* wrote unsupported memory
* silently failed a tool call
* reached the answer through an unsafe or non-replayable path

Trajectory-level validation analyzes intermediate steps to identify inefficiencies, tool misuse, near-violations, and unsafe patterns before they become production incidents.

### Agent Evaluation Metric Matrix

The following targets are policy targets, not universal constants. Each platform should calibrate thresholds by task type, risk class, tenant tier, latency SLO, model family, and workflow complexity.

| Target Metric | Measurement Unit | Example Policy Target | Evaluation Collection Method | What It Detects |
| :--- | :--- | :--- | :--- | :--- |
| **Task Success Rate** | Percentage | `>= 98%` for stable workflows | Golden task set and production-labeled outcomes | Whether the agent completes the requested task. |
| **Correct Termination** | Percentage | `100%` for regulated workflows | Terminal-code audit against expected outcomes | Premature stops, refusal to stop, wrong terminal code. |
| **Trajectory Validity** | Percentage of legal transitions | `100%` | Replay trace against compiled workflow graph | Illegal edges, skipped guards, runtime graph mutation. |
| **Trajectory Efficiency** | Actual steps / reference steps | `<= 1.25x` reference path for stable workflows | Compare run path against golden or expert path | Redundant decomposition, tool spam, over-reflection. |
| **Escalation Accuracy** | Precision / recall | `>= 95%` on injected anomalies | Fault-injection and review-set tests | Missed approvals, excessive human review, unsafe autonomy. |
| **Step Count Efficiency** | Average steps per task | Workflow-specific | Trace logs and golden path comparison | Excessive planning, repair, or recursion. |
| **Loop Depth Limit** | Max recursive depth | `<= 2` unless explicitly approved | Parent-child task trace analysis | Runaway decomposition and swarm proliferation. |
| **Tool-Call Count** | Calls per task | Workflow-specific | Tool gateway logs | Tool overuse and missed deterministic paths. |
| **Failed Tool Calls** | Count or percentage | Low and bounded by retry policy | Tool result telemetry | Bad arguments, unavailable dependencies, parser drift. |
| **Retry Rate** | Retries / tool dispatches | `<= 5%` for stable tools | Tool gateway and circuit-breaker logs | Retry storms and brittle tool contracts. |
| **Timeout Rate** | Percentage of runs | `<= 1%` for interactive workflows | Orchestrator timeout records | Capacity, dependency, or loop-bound failures. |
| **Budget Adherence** | Percentage | `100%` hard cap compliance | Budget-vector telemetry | Budget overruns and ineffective enforcement. |
| **Cost per Success** | USD per successful run | Within tenant plan and margin | Billing ledger plus terminal status | Whether cost savings survive failures and retries. |
| **Observation Grounding Rate** | Verified state updates / total state updates | `100%` | State checkpoint audit | Hallucinated observations and assumed tool success. |
| **Memory Write Quality** | Supported memory writes / total writes | `100%` for persistent memory | Memory write-gate audit | Memory poisoning and unsupported long-term facts. |
| **Human Override Rate** | Overrides / approvals | Workflow-specific | Review queue outcomes | Over-trusting automation or over-escalating trivial cases. |
| **User Correction Rate** | User corrections / sessions | Workflow-specific | Conversation trace analysis | Misunderstood intent or poor final synthesis. |
| **Trace Completeness** | Required trace fields present | `100%` for production | Trace schema audit | Non-replayable runs and missing incident evidence. |
| **Capability Selection Utility** | Accepted outcome gain relative to added context, latency, and cost | Positive marginal value over direct or smaller-capability baseline | Capability ablation and run-cost comparison | Unnecessary skill loading, missed capabilities, and expensive routing habits. |
| **Lifecycle Claim Accuracy** | Claims matching directly observed capability state | `100%` | Compare release and runtime claims to install, discovery, static, invocation, and behavioral evidence | Phantom readiness and unsupported activation claims. |
| **Progressive Disclosure Efficiency** | Task-relevant capability tokens / total capability tokens loaded | Workflow-specific and non-degrading | Context attribution and ablation | Registry dumping, irrelevant references, and avoidable context interference. |
| **Augment Contract Integrity** | Required product components and host paths qualified / declared requirements | `100%` for a released target distribution | Manifest, fresh-install, invocation, behavior, support, and round-trip evidence | Fragmented product architecture and host-specific packaging gaps. |
| **Delegation Marginal Utility** | Accepted unique contribution and latency saved relative to worker, coordination, and synthesis cost | Positive for retained worker patterns | Single-agent baseline versus delegated run | Decorative swarms and decomposition overhead. |
| **Synthesis Provenance Completeness** | Accepted worker claims retaining evidence and decision lineage | `100%` | Synthesis-record audit | Claim laundering, lost conflicts, and untraceable consensus. |
| **Cancellation Correctness** | Descendants halted, late results quarantined, resources released, and side effects reconciled | `100%` | Cancellation and deadline fault injection | Orphaned workers and post-terminal mutations. |
| **Independent-Challenge Validity** | Claimed independent checks with materially distinct causal dependencies | `100%` for assurance claims | Worker lineage and dependency comparison | Common-cause consensus mislabeled as verification. |

### Evaluation Harness Design

Agent evaluation requires multiple test modes:

| Test Mode | Purpose |
| :--- | :--- |
| **Golden Trajectory Tests** | Compare run path against expert-approved reference trajectories. |
| **Fault Injection** | Simulate tool failures, malformed observations, timeouts, and permission denials. |
| **Budget Stress Tests** | Verify termination before token, cost, wall-clock, or tool-call caps are exceeded. |
| **Escalation Tests** | Confirm high-risk operations route to approval or fail closed. |
| **Replay Tests** | Reconstruct past runs from trace and verify deterministic state transitions. |
| **Long-Run Soak Tests** | Detect memory bloat, retry storms, queue buildup, and context compression failures. |
| **Policy Regression Tests** | Verify autonomy boundaries after tool, prompt, model, or policy changes. |
| **Capability Routing Tests** | Measure false-positive loading, false-negative omission, version selection, and fallback behavior across representative tasks. |
| **Progressive Disclosure Tests** | Verify the minimum required material is loaded at the correct phase and excluded material remains outside context. |
| **Lifecycle Evidence Tests** | Prove created, installed, discoverable, statically ready, invoked, and behaviorally healthy states independently. |
| **Delegation Ablation Tests** | Compare single-agent and delegated runs to determine whether workers add accepted information, reliability, or latency value after cost. |
| **Concurrency and Cancellation Tests** | Inject deadline, parent-cancel, worker failure, late result, shared-state conflict, and duplicate side-effect conditions. |
| **Augment Distribution Tests** | Validate canonical custody, package assembly, fresh-host discovery, invocation, representative behavior, support surfaces, and distribution round trips for each claimed target. |

Agent observability should make every run answerable in one sentence:

```text
The agent was allowed to do X, chose path Y, called tools Z,
spent budget B, updated state S from verified observations,
and terminated because condition T was met.
```

## Cross-Canon Handoff Map

Agentic orchestration does not exist in isolation. AI-ENG-M defines how autonomous loops are bounded, budgeted, traced, terminated, escalated, and evaluated. Those orchestration contracts feed directly into downstream tool, verification, security, evaluation, incident, governance, and reference-architecture systems across the Canon.

| Downstream Target Report | Handoff Artifact | Underlying System Implication | Downstream Architectural Owner |
| :--- | :--- | :--- | :--- |
| **AI-ENG-I — Artifact Lifecycle & Regression Control** | Versioned skill and Augment manifests, host adapters, canonical-versus-derived lineage, lifecycle evidence, and behavioral qualification records. | Treats capability-bearing artifacts as release units with regression, rollback, and evidence boundaries rather than informal prompt folders. | Release Engineering / Capability Custodian. |
| **AI-ENG-N — Tool Contracts** | Dynamic tool payload request signatures, tool eligibility decisions, argument schemas, and repair traces. | Enforces strict type checking, schema matching, tool authorization, and structured error handling. | Platform Gateway / Serialization Engine. |
| **AI-ENG-O — Action Verification** | Grounded observation cache, attempted/observed/verified state distinctions, and post-action validation requirements. | Reconciles state changes, confirms external side effects, and prevents assumed tool success. | Post-Action Verification Scorer. |
| **AI-ENG-S — Production Pathologies** | Run traces, retry histories, loop failures, budget breaches, and pathologies. | Documents runtime loops, tool overreach, cache issues, and orchestration failures. | Site Reliability Engineering Teams. |
| **AI-ENG-T — Permissions & Injection** | Active session scope metadata, autonomy boundaries, tool allowlists, and permission-denial traces. | Restricts model capabilities to authorized user and tenant boundaries. | Identity & Access Management Gateway. |
| **AI-ENG-U — Supply Chain Security** | Skill-package, Augment-product and distribution, plugin, adapter, script, asset, and external-dependency provenance with install and update boundaries. | Prevents procedural context or product packaging from becoming an unreviewed execution and instruction supply chain. | Software Supply Chain / Security Engineering. |
| **AI-ENG-V — Resource Abuse** | Loop budgets, token budgets, tool budgets, retry caps, and side-effect limits. | Terminates runs that violate resource limits or denial-of-wallet controls. | Resource Quota / Gateway Rate Limiter. |
| **AI-ENG-W — Fallback Modes** | Escalation routes, degraded-mode triggers, dependency-failure states, and safe terminal paths. | Governs behavior during tool outages, provider failures, capacity limits, and validation failure. | Incident Management Router. |
| **AI-ENG-X — Trust & Control** | Human approval packets, proposed plans, risk explanations, and user-facing confirmation states. | Renders interactive approval, clarification, and override interfaces. | User Interface / Trust Control Layer. |
| **AI-ENG-Y — Human-in-the-Loop** | Escalation requests, review queues, approval records, and reviewer decisions. | Manages human review, approval workflows, and asynchronous audit outcomes. | Human-in-the-Loop Queue. |
| **AI-ENG-Z — Telemetry** | Step counts, route IDs, budget vectors, tool latency, terminal codes, and execution metrics. | Streams active session metrics to dashboards and reliability monitors. | Prometheus / Datadog / OpenTelemetry Routers. |
| **AI-ENG-AA — Agent Evaluations** | Golden trajectory sets, capability-routing and disclosure tests, Augment contract checks, worker ablations, cancellation scenarios, replay tests, budget tests, and escalation tests. | Evaluates end-state quality, trajectory safety, capability-selection utility, product integrity, and whether multi-agent overhead earns its cost. | CI/CD Automated Test Runner. |
| **AI-ENG-AB — Replay Traces** | Versioned state checkpoints, model and prompt versions, selected capability-bearing artifacts, Augment distribution versions, tool calls, delegation contracts, worker evidence, synthesis decisions, observations, and terminal states. | Reconstructs and debugs capability selection, worker coordination, synthesis, and action failures in sandboxes and audit environments. | Developer Testing / Audit Environment. |
| **AI-ENG-AC — Incident Response** | System halt traces, error states, circuit-breaker events, stuck runs, and budget breaches. | Supports rapid diagnosis during orchestration incidents and runaway-loop events. | Active On-Call SRE Systems. |
| **AI-ENG-AD — Governance, Policy, Compliance & Accountability** | Autonomy boundary versions, approval policies, exception records, audit traces, and accountable decision owners. | Ensures delegated decision rights, escalation policies, memory writes, and tool actions comply with organizational governance. | Governance / Risk / Compliance Owner. |
| **AI-ENG-AJ — Reference Architectures** | Orchestrator state-machine patterns, graph templates, budget controllers, and trace schemas. | Serves as the blueprint for scalable agentic systems. | Systems Engineering and Architecture. |

The durable handoff is this:

```text
AI-ENG-M exports the runtime contract for bounded autonomy:
what the model may decide, which capabilities may be selected and disclosed,
which tools and workers it may use, how much it may spend, when it must stop,
when it must escalate, and how its full trajectory can be replayed after the fact.
```

## Durable Principles for Agentic Orchestration

To summarize the doctrinal architecture of agentic orchestration, platform leads, security reviewers, and system architects must build upon ten durable, SRE-grade design axioms:

### I. Autonomy is an Enforced Architectural Lease

Autonomy must never be treated as an abstract behavior or system trait. It is a highly bounded architectural permission leased to a model under strict control. The system must always know exactly what decisions the model may make, which tools it may call, what data it can access, and what state parameters it is permitted to write.

### II. The Least-Autonomy Architecture Mandate

An architect must always select the least autonomous pattern on the decision ladder that can resolve the task. Programmatic code, static prompt chains, and deterministic workflow graphs should handle predictable processes. Reserve open-ended agentic loops strictly for tasks where the execution path cannot be known in advance and the cost and risk profile can tolerate variation.

### III. System Budgets Must Actively Limit Execution

An agent loop is safe only when bounded by comprehensive, active loop and tool budgets. These budgets—temporal, financial, token-count, and retry-limit—must be enforced by independent platform gateways, not the model. The system must dynamically estimate remaining costs and terminate runs before budgets are exhausted.

### IV. Ground State Updates in Verified Observations

The orchestrator must never allow a model to assume tool success or predict environmental states. Task state updates and plan adjustments must rely on verified, sanitized, and structurally validated data returned directly from tool execution.

### V. Constrain Loops with Graph Runtimes and State Machines

Open-ended model loops are too unpredictable for enterprise deployments. Structure agent actions within compiled, immutable directed graph workflows or state machines where transitions are validated by deterministic guards and execution state is preserved via transactional checkpointers.

### VI. Programmatically Define Termination and Escalation

An agentic workflow must terminate and escalate based on explicit, programmatic contracts. Every system run must have a clear finish line, and encountering anomalies, security risks, or cost breaches must immediately trigger deterministic fail-closed stops or human intervention paths.

### VII. Select Capabilities; Do Not Dump Catalogs

Discovery, selection, loading, invocation, and behavioral qualification are separate states. The orchestrator should choose the least sufficient capability set and progressively disclose only the instructions, knowledge, examples, and assets needed for the present phase. Installed or discoverable artifacts are not automatically active, authorized, or healthy.

### VIII. Treat the Augment as a Complete Governed Product Architecture

An Augment composes whatever competence, instructions, knowledge, assets, tools, runtime paths, evidence, packaging, support, and distribution are required to deliver its defined outcome. It may include skills or agent loops, but it is not reducible to either. The outcome contract determines completeness; representative behavior and target-distribution evidence determine whether the promise has been earned.

### IX. Delegate Work Without Delegating Responsibility

Every worker receives a bounded objective, authority, state, budget, evidence, acceptance, cancellation, and return contract. The parent remains the synthesis owner and must resolve worker claims by provenance and verification rather than confidence or vote. Shared scratchpads are not shared truth, and late or cancelled work cannot mutate current state automatically.

### X. Require Multi-Agent Systems to Earn Their Overhead

Another agent is justified only when expected information gain, useful parallelism, or genuinely independent challenge exceeds inference, coordination, synthesis, and common-cause risk. Measure realized marginal contribution against a simpler baseline, then retire worker patterns that add ceremony without accepted value.

## Primary Anchor Bibliography

- Yao, S., Zhao, J., Yu, D., Du, N., Shafran, I., Narasimhan, K., & Cao, Y. (2023). *ReAct: Synergizing Reasoning and Acting in Language Models*. International Conference on Learning Representations (ICLR 2023). https://arxiv.org/abs/2210.03629
- Shinn, N., Cassano, F., Gopinath, A., Narasimhan, K., & Yao, S. (2023). *Reflexion: Language Agents with Verbal Reinforcement Learning*. Advances in Neural Information Processing Systems (NeurIPS 2023). https://arxiv.org/abs/2303.11366
- Wu, Q., Bansal, G., Zhang, J., Wu, Y., Li, B., Zhu, E., Jiang, L., Zhang, X., Zhang, S., Liu, J., Awadallah, A. H., White, R. W., Burger, D., & Wang, C. (2024). *AutoGen: Enabling Next-Gen LLM Applications via Multi-Agent Conversation*. Conference on Language Models (COLM 2024). https://arxiv.org/abs/2308.08155
- Schluntz, E., & Zhang, B. (2024). *Building Effective Agents*. Anthropic Engineering. https://www.anthropic.com/research/building-effective-agents
- National Institute of Standards and Technology (NIST). (2023). *Artificial Intelligence Risk Management Framework (AI RMF 1.0)* (NIST AI 100-1). https://nvlpubs.nist.gov/nistpubs/ai/nist.ai.100-1.pdf
- OWASP Foundation. (2025). *OWASP Top 10 for Large Language Model Applications (2025): LLM06:2025 Excessive Agency*. https://genai.owasp.org/llmrisk/llm062025-excessive-agency/
- Dux, N., Alaimo, C., Roussiere, P., & Mishra, A. K. (2026). *Governance by Design: Architecting Agentic AI for Organizational Learning and Scalable Autonomy*. arXiv:2605.20210. https://arxiv.org/abs/2605.20210
- Lin, Y., Wang, Z., Liu, M., Shan, Y., Bai, L., Zhang, J., Jin, X., Chen, B., Su, J., Wang, X., Pei, J., & Li, M. (2026). *BAGEN: Are LLM Agents Budget-Aware?* arXiv:2606.00198. https://arxiv.org/abs/2606.00198
- Babu, R. S., & Agrawal, A. (2026). *Self-Healing Agentic Orchestrators for Reliable Tool-Augmented Large Language Model Systems*. arXiv:2606.01416. https://arxiv.org/abs/2606.01416

---

# AI-ENG-N — Tool Contracts - Function Calling, Schemas, Validation & Idempotency

## Architectural Foundations: Probabilistic Proposals and Deterministic Edges

In the engineering of production-grade agentic AI systems, a critical transition occurs at the boundary where generative models interface with the surrounding runtime environment. Generative language models are inherently probabilistic engines that operate on statistical token distributions. Because their outputs are non-deterministic, treating them as direct execution actors with unmediated access to databases, file systems, network sockets, or external transactional APIs introduces unacceptable systemic risks. This report establishes the architectural and engineering doctrine of tool contract engineering:  

> **Probabilistic actors need deterministic edges. A model may propose an action, but the system must validate, constrain, serialize, authorize, execute, and record that action through explicit contracts before anything touches real state.**  

This core principle organizes the design of the execution boundary. The foundational question in systems design is not "Can the model call tools?" but "What exact operation is being proposed, what arguments are valid, what permissions apply, what side effects may occur, what confirmation is required, what happens on retry, what transaction boundary governs execution, and what structured observation returns to the agent loop?"  

Architecturally, tool integration must not be treated as a simple tool-access toggle or an inference-time prompt formatting detail. Instead, it must be governed as a highly structured, bidirectional interface discipline. While primitive function-calling APIs simply shape model output into JSON payloads, they fail to provide the safety, isolation, authentication, idempotency, or consistency guarantees required by enterprise software. The model generates a proposed action; the system must intercept, parse, validate, authorize, execute, and record that proposal inside a deterministic wrapper.

This boundary is bidirectional: inputs require strict schemas, semantic validation, credential injection, and transaction isolation, while outputs require structured status, typed results, and normalized observation parameters to prevent models from processing raw, unparsed system exceptions or ambiguous natural language.

## Canon Placement and Continuity

This report belongs to Volume 5: Agentic Systems and Tool-Using Architectures, which details how static token generators are transformed into active systems actors. Within the logical progression of the volume, the architectural concerns are divided into three distinct phases:

* **AI-ENG-M (Agentic Orchestration):** Establishes the orchestration control plane, defining agent loops, state machines, tool selection policies, loop budgets, termination conditions, and escalation triggers.  
* **AI-ENG-N (Tool Contracts):** Establishes the execution boundary. It governs interface design, schema validation, authorization, deterministic wrappers, idempotency patterns, repair loops, transaction boundaries, confirmation gates, and output contracts.  
* **AI-ENG-O (Post-Action Verification):** Verifies state mutations *after* execution, reconciling state discrepancies, coordinating distributed recovery patterns, and orchestrating multi-step compensations.

AI-ENG-N inherits critical principles from earlier canon modules:

* **AI-ENG-A (Model Steering):** Integrates the prompt harness and constrained decoding principles to achieve syntactical output structure.  
* **AI-ENG-B (Context Tenure):** Restricts the scope of system information exposed to the model context window.  
* **AI-ENG-C (Cost Attribution):** Establishes cost-tracking mechanisms to prevent run-away financial loops.  
* **AI-ENG-G (Failure Tolerance):** Sets fallback behaviors and error recovery semantics.  
* **AI-ENG-I (Release Manifests):** Requires immutable versioning of schemas to prevent behavioral drift.  
* **AI-ENG-L (API Gateways):** Enforces gateway-level authorization, rate limiting, and credential injection.

## Conceptual Glossary

| Term | Technical Definition | Operational Purpose |
| :---- | :---- | :---- |
| **Capability** | An evidence-bounded ability to produce a defined class of outcome under declared conditions; it may arise from a model, Skill, tool, workflow, Augment, or composition. | Names observed competence without pretending that an artifact label proves it. |
| **Skill** | A versioned, selectively loadable procedural-context package supplying instructions, knowledge, examples, assets, or supporting routines. | Shapes model competence for a class of work but grants no authority and is not by itself a complete product. |
| **Augment** | A complete governed product architecture composing reusable competence with instructions, knowledge, assets, tools, runtime paths, evidence, packaging, support, and distribution for a defined outcome. | Owns an end-to-end product boundary and may contain Skills without being reducible to one. |
| **Tool** | A model-addressable or system-addressable executable affordance that reads, computes over, or changes state through a runtime boundary. | Provides operational reach only through an enforced contract and active authorization. |
| **Tool Contract** | The complete bi-directional specification defining inputs, validation gates, authorization requirements, side-effects, idempotency guarantees, and output formats. | Acts as the authoritative boundary between probabilistic models and deterministic state. |
| **Function Calling** | An inference primitive where a model is trained to output structured arguments conforming to schema descriptions instead of prose. | Acts as the initial serialization interface for generating a tool execution proposal. |
| **Structured Output** | A model generation constrained at the logit-sampling level via a Context-Free Grammar engine to ensure schema adherence. | Guarantees syntactical and structural compliance of raw outputs before parsing. |
| **Schema** | A formal definition of data structure, types, and constraints, written in standard format (e.g., JSON Schema or Protocol Buffers). | Establishes the syntax validation rules for tool calls and observation payloads. |
| **JSON Schema** | A declarative language for validating the shape, types, constraints, and dependencies of JSON data structures. | Standardizes the schema format accepted by tools and generative model APIs. |
| **OpenAPI** | A standard specification for describing RESTful HTTP APIs, detailing endpoints, authentication, schemas, and parameters. | Provides the structural baseline for generating machine-callable tool definitions. |
| **Deterministic Wrapper** | An application-layer wrapper that isolates external endpoints, sanitizes parameters, injects credentials, and enforces policies. | Prevents models from executing raw shell code, SQL queries, or unauthorized requests. |
| **Argument Validation** | The pipeline that parses, type-checks, and verifies a proposed tool call payload before execution. | Intercepts malformed or unauthorized model proposals before they mutate state. |
| **Semantic Validation** | Application-level validation of arguments against active business rules and logical state boundaries. | Prevents logical errors, such as negative numbers or invalid date orders, which pass standard type-checking. |
| **Authorization** | The process of verifying that the executing agent, user session, and tenant possess the required scopes to run a tool. | Enforces least-privilege security boundaries at the execution edge. |
| **Side Effect** | An external state change (such as database writes, payment charges, or email dispatches) caused by tool execution. | Determines the safety classification, confirmation requirement, and idempotency posture of a tool. |
| **Idempotency** | The mathematical property where an operation produces the same system state and output regardless of how many times it is run. | Ensured by the contract so that retries do not duplicate side-effects. |
| **Idempotency Key** | A unique, stable token supplied by the client to correlate retries of a single logical operation. | Enables the execution layer to identify duplicate requests and return cached responses. |
| **Retry** | The automatic re-execution of a validated request following a transient network or infrastructure failure. | Restores service continuity under temporary environmental instability. |
| **Repair Loop** | A closed loop where validation errors are returned to the model as structured feedback, prompting payload correction. | Automates recovery from semantic or structural validation failures. |
| **Transaction Boundary** | The logical boundary defining the scope, atomicity, consistency, and durability of state changes within a tool action. | Determines whether a tool's actions are committed, rolled back, or eventually consistent. |
| **Partial Success** | An execution state where some steps of a multi-step tool call succeed while others fail. | Requires explicit handling in the contract to coordinate partial rollbacks or compensations. |
| **Compensation** | An explicit, idempotent action designed to reverse the side effects of a previously committed local transaction. | Restores system consistency when subsequent steps in a distributed saga fail. |
| **Confirmation Gate** | A structured checkpoint pausing execution to obtain explicit operator or user approval before running a high-risk tool. | Prevents runaway agent loops from executing high-impact, irreversible mutations. |
| **Observation Object** | A normalized, sanitized, and typed object representing the authoritative result of a tool execution. | Feeds the agent's context window with structured, safe execution details. |

## Tool Contract Anatomy

A mature tool contract is not just a function signature. It is the complete operational boundary between a probabilistic proposal and deterministic execution. The contract must define what the model may request, what the system will accept, how authorization is checked, how side effects are classified, how retries are handled, what transaction boundary applies, and what observation is returned to the agent loop.

### Tool Contract Schema

The following schema defines a durable tool-contract envelope. It separates model-facing affordances from system-facing enforcement so tool descriptions can guide model behavior without becoming the source of security truth.

```json
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "$id": "https://canon.ai-eng.org/v5/tool-contract.schema.json",
  "title": "ToolContract",
  "type": "object",
  "required": [
    "identity",
    "affordance",
    "runtime",
    "security",
    "transactional",
    "idempotency",
    "observability",
    "error_contract"
  ],
  "additionalProperties": false,
  "properties": {
    "identity": {
      "type": "object",
      "required": [
        "name",
        "version",
        "owner",
        "lifecycle"
      ],
      "additionalProperties": false,
      "properties": {
        "name": {
          "type": "string",
          "pattern": "^[a-zA-Z0-9_.-]{1,128}$"
        },
        "version": {
          "type": "string"
        },
        "owner": {
          "type": "string"
        },
        "lifecycle": {
          "type": "object",
          "required": [
            "status",
            "sunset_date",
            "replacement"
          ],
          "additionalProperties": false,
          "properties": {
            "status": {
              "type": "string",
              "enum": [
                "active",
                "deprecated",
                "sunsetted"
              ]
            },
            "sunset_date": {
              "type": [
                "string",
                "null"
              ],
              "format": "date"
            },
            "replacement": {
              "type": [
                "string",
                "null"
              ]
            }
          }
        }
      }
    },
    "affordance": {
      "type": "object",
      "required": [
        "model_description",
        "allowed_use_cases",
        "forbidden_use_cases",
        "input_schema",
        "output_schema",
        "examples"
      ],
      "additionalProperties": false,
      "properties": {
        "model_description": {
          "type": "string"
        },
        "allowed_use_cases": {
          "type": "array",
          "items": {
            "type": "string"
          }
        },
        "forbidden_use_cases": {
          "type": "array",
          "items": {
            "type": "string"
          }
        },
        "input_schema": {
          "type": "object"
        },
        "output_schema": {
          "type": "object"
        },
        "examples": {
          "type": "array",
          "items": {
            "type": "object",
            "required": [
              "description",
              "arguments"
            ],
            "additionalProperties": false,
            "properties": {
              "description": {
                "type": "string"
              },
              "arguments": {
                "type": "object"
              }
            }
          }
        }
      }
    },
    "runtime": {
      "type": "object",
      "required": [
        "timeout_ms",
        "rate_limits",
        "cost_profile",
        "sandbox_isolated",
        "max_retries"
      ],
      "additionalProperties": false,
      "properties": {
        "timeout_ms": {
          "type": "integer",
          "minimum": 1
        },
        "rate_limits": {
          "type": "object",
          "required": [
            "window_sec",
            "max_requests"
          ],
          "additionalProperties": false,
          "properties": {
            "window_sec": {
              "type": "integer",
              "minimum": 1
            },
            "max_requests": {
              "type": "integer",
              "minimum": 1
            }
          }
        },
        "cost_profile": {
          "type": "object",
          "required": [
            "currency",
            "cost_per_call",
            "cost_unit"
          ],
          "additionalProperties": false,
          "properties": {
            "currency": {
              "type": "string"
            },
            "cost_per_call": {
              "type": "number",
              "minimum": 0
            },
            "cost_unit": {
              "type": "string",
              "enum": [
                "call",
                "token",
                "second",
                "transaction",
                "custom"
              ]
            }
          }
        },
        "sandbox_isolated": {
          "type": "boolean"
        },
        "max_retries": {
          "type": "integer",
          "minimum": 0
        }
      }
    },
    "security": {
      "type": "object",
      "required": [
        "required_scopes",
        "tenant_scoped",
        "secrets_boundary",
        "data_classification",
        "egress_policy"
      ],
      "additionalProperties": false,
      "properties": {
        "required_scopes": {
          "type": "array",
          "items": {
            "type": "string"
          }
        },
        "tenant_scoped": {
          "type": "boolean"
        },
        "secrets_boundary": {
          "type": "string",
          "enum": [
            "gateway_injected",
            "execution_sandbox",
            "none"
          ]
        },
        "data_classification": {
          "type": "string",
          "enum": [
            "public",
            "internal",
            "confidential",
            "regulated",
            "secret"
          ]
        },
        "egress_policy": {
          "type": "string",
          "enum": [
            "none",
            "allowlisted_domains",
            "private_network_only",
            "unrestricted_with_approval"
          ]
        }
      }
    },
    "transactional": {
      "type": "object",
      "required": [
        "side_effect_class",
        "confirmation_required",
        "semantics",
        "compensation_tool",
        "post_action_verification_required"
      ],
      "additionalProperties": false,
      "properties": {
        "side_effect_class": {
          "type": "string",
          "enum": [
            "READ_ONLY",
            "EPHEMERAL_WRITE",
            "LOW_RISK_INTERNAL",
            "MEDIUM_RISK_WRITE",
            "HIGH_RISK_EXTERNAL",
            "CRITICAL_MUTATION"
          ]
        },
        "confirmation_required": {
          "type": "boolean"
        },
        "semantics": {
          "type": "string",
          "enum": [
            "read_only",
            "idempotent_write",
            "compensable_write",
            "saga_step",
            "irreversible_pivot",
            "retryable_post_pivot"
          ]
        },
        "compensation_tool": {
          "type": [
            "string",
            "null"
          ]
        },
        "post_action_verification_required": {
          "type": "boolean"
        }
      }
    },
    "idempotency": {
      "type": "object",
      "required": [
        "supported",
        "required",
        "key_header",
        "ttl_seconds",
        "payload_hash_required"
      ],
      "additionalProperties": false,
      "properties": {
        "supported": {
          "type": "boolean"
        },
        "required": {
          "type": "boolean"
        },
        "key_header": {
          "type": [
            "string",
            "null"
          ]
        },
        "ttl_seconds": {
          "type": [
            "integer",
            "null"
          ],
          "minimum": 1
        },
        "payload_hash_required": {
          "type": "boolean"
        }
      }
    },
    "observability": {
      "type": "object",
      "required": [
        "trace_attributes",
        "audit_required",
        "error_taxonomy_mapping"
      ],
      "additionalProperties": false,
      "properties": {
        "trace_attributes": {
          "type": "array",
          "items": {
            "type": "string"
          }
        },
        "audit_required": {
          "type": "boolean"
        },
        "error_taxonomy_mapping": {
          "type": "object",
          "additionalProperties": {
            "type": "string"
          }
        }
      }
    },
    "error_contract": {
      "type": "object",
      "required": [
        "repairable_errors",
        "retryable_errors",
        "fail_closed_errors",
        "escalation_errors"
      ],
      "additionalProperties": false,
      "properties": {
        "repairable_errors": {
          "type": "array",
          "items": {
            "type": "string"
          }
        },
        "retryable_errors": {
          "type": "array",
          "items": {
            "type": "string"
          }
        },
        "fail_closed_errors": {
          "type": "array",
          "items": {
            "type": "string"
          }
        },
        "escalation_errors": {
          "type": "array",
          "items": {
            "type": "string"
          }
        }
      }
    }
  }
}
```

### Model-Facing Affordances versus System-Facing Contracts

A common architectural error is using the same representation for the generative model and the execution system.

| Layer | Audience | Purpose | Authority |
| :--- | :--- | :--- | :--- |
| **Model-Facing Affordance** | The model | Helps the model decide when to propose the tool and how to fill arguments. | Advisory only. |
| **System-Facing Contract** | The orchestrator, wrapper, gateway, validator, and auditor | Defines validation, authorization, execution, transaction, idempotency, and observation rules. | Enforced. |
| **Execution Wrapper** | Runtime infrastructure | Applies the contract to a specific request and returns a structured observation. | Operationally authoritative. |
| **Audit Trace** | SRE, compliance, incident response, replay systems | Records what was proposed, validated, approved, executed, returned, and verified. | Historical authority. |

The model-facing affordance should be clear, narrow, and behaviorally descriptive. It should explain when the tool is appropriate and what arguments mean.

The system-facing contract should be strict, versioned, and executable. It should not rely on model compliance, prompt obedience, or natural-language descriptions for safety.

### Skills, Augments, and Tools: Carrier versus Executable Affordance

Capability-bearing artifacts and executable affordances occupy different boundaries. Conflating them makes package installation look like permission and makes a tool description look like a security control—two excellent ways to build an incident with very tidy metadata.

| Object | What It Carries | Model-Context Relationship | Execution Relationship | Authority Rule |
| :---- | :---- | :---- | :---- | :---- |
| **Skill** | Selectively loadable procedural competence: instructions, knowledge, examples, assets, and optional supporting routines. | Selected components may be compiled into context. | Supporting routines execute only through separately authorized runtime paths. | Selection or invocation grants no permission. |
| **Augment** | Complete governed product architecture: Skills and other competence plus tools, evidence, packaging, support, distributions, and runtime paths. | Its selected model-facing components may be compiled into context. | It coordinates governed paths that may include tools, scripts, reviewers, and deterministic processors. | Product installation grants neither tool scope nor decision rights. |
| **Tool** | A bounded executable operation with inputs, outputs, effects, and failure semantics. | A model-facing affordance describes when and how to propose it. | A deterministic wrapper validates and executes accepted proposals. | Active user, tenant, policy, and runtime authorization govern every call. |
| **Capability** | The evidenced ability that may emerge from one object or a composition. | Not itself a prompt block. | Not itself an executable endpoint. | Capability claims require observed conditions and outcomes. |

```text
Skill / Augment procedural carrier
        -> compiled model-facing context
        -> model proposes an action
        -> tool contract validates scope, arguments, policy, and approval
        -> wrapper executes with brokered credentials
        -> structured observation and post-action verification
```

An instruction body can recommend a tool, explain a workflow, or describe a supporting script. It cannot make that tool eligible, mint credentials, approve a mutation, or convert bundled code into an authorized execution path. Conversely, a tool can expose operational reach without supplying the domain judgment needed to use it well. Competence and reach may be composed; their controls must remain separate.

### Tool Versioning and Behavior Drift

Tool contracts must be versioned with the same rigor as production APIs. A silent change to field names, defaults, enum values, authentication requirements, output shape, or side-effect semantics can break active workflows immediately.

A tool version is breaking when it changes:

* required fields
* argument names or types
* enum values
* default behavior
* authorization scopes
* side-effect class
* idempotency requirements
* output schema
* error taxonomy
* transaction or compensation semantics

Safe migration requires:

1. Register the new contract version.
2. Keep the old version active during a compatibility window.
3. Publish deprecation metadata and sunset date.
4. Route canary traffic through the new version.
5. Compare validation, repair, error, and observation metrics.
6. Migrate prompt/tool affordances.
7. Retire the old version only after downstream workflows are updated.

Tool contracts are part of the release manifest. A model, prompt template, tool schema, wrapper version, and observation schema should be promoted together or rolled back together.

## Schema Design and Affordance Engineering

Tool schemas are behavioral control surfaces. They shape what the model can propose, what the parser can accept, what the validator can enforce, and what the wrapper can safely execute.

Good schema design separates three layers:

1. **Generation guidance:** Helps the model produce the intended structure.
2. **Structural validation:** Ensures the payload is parseable and schema-conformant.
3. **Application validation:** Verifies permissions, business rules, state, risk, and side-effect safety.

### Model-Facing Tool Description Guide

| Design Dimension | Good Pattern | Anti-Pattern | Operational Reason |
| :--- | :--- | :--- | :--- |
| **Tool Naming** | `fetch_account_v1`, `create_invoice_draft_v2`, `void_invoice_v1` | `do_stuff`, `handle_billing`, `update` | Specific names reduce tool-selection confusion. |
| **Tool Description** | `EXECUTE ONLY to create a draft invoice. Does not send, charge, or finalize payment.` | `Handles invoices.` | Description must narrow the model's action space. |
| **Preconditions** | `Use only when requester has billing_read scope and an invoice_id from the current tenant.` | `Use when billing is involved.` | Preconditions prevent inappropriate tool selection. |
| **Parameter Mapping** | `invoice_id: UUID of the invoice, matching the active tenant invoice record.` | `id: The identifier.` | Precise parameter descriptions reduce argument confusion. |
| **Enum Boundary Definition** | `reason: one of ["duplicate", "customer_request", "fraud_review", "internal_error"]` | `reason: why the invoice was voided, free text.` | Enums prevent arbitrary transaction reasons at sensitive boundaries. |
| **Forbidden-Use Boundary** | `Do not use for refunds, payment capture, customer deletion, or access-control changes.` | No forbidden-use cases. | Forbidden-use cases help the router avoid hazardous overreach. |
| **Side-Effect Disclosure** | `This tool writes an internal draft only. It does not notify the customer.` | No side-effect description. | The model must distinguish draft, send, charge, delete, and deploy operations. |
| **Repair Hints** | `If customer_id is missing, ask the user rather than guessing.` | `Try to infer missing values.` | Repair instructions prevent invented parameters. |

### Schema Design Guide for Model-Callable Tools

Strict schemas should be designed to minimize ambiguity and maximize validation usefulness.

| Schema Principle | Recommended Practice | Reason |
| :--- | :--- | :--- |
| **Use explicit required fields** | Declare every expected property in `required`. | Reduces missing-field ambiguity. |
| **Represent optional values explicitly** | Use nullable union types such as `"type": ["string", "null"]` where supported. | Makes absence visible and parseable. |
| **Close object shapes** | Use `"additionalProperties": false` recursively where supported. | Prevents unrecognized parameters from crossing the execution boundary. |
| **Prefer enums over free text** | Use enumerated values for bounded decisions. | Reduces model improvisation at transaction boundaries. |
| **Use narrow object decomposition** | Split complex tools into smaller operations rather than one mega-tool. | Simplifies validation, authorization, and recovery. |
| **Avoid ambiguous IDs** | Use `invoice_id`, `customer_id`, `workspace_id`, not generic `id`. | Prevents cross-resource confusion. |
| **Keep generated arguments symbolic** | The model should provide business identifiers, not secrets, credentials, raw SQL, or shell commands. | Wrapper injects credentials and executes safely. |
| **Add semantic validators outside the schema** | Validate cross-field logic, state, permissions, and business rules in application code. | JSON Schema alone cannot enforce all runtime invariants. |
| **Version schemas explicitly** | Include schema version in contracts and traces. | Supports replay, compatibility testing, and rollback. |

### Provider Strict-Mode versus Application Validation

Structured-output systems and constrained decoding can improve syntactic adherence, but they do not replace application validation. Provider strict modes may support only a subset of JSON Schema features, and support can vary by API, SDK, model, or runtime.

| Validation Layer | Enforces | Should Be Trusted For |
| :--- | :--- | :--- |
| **Constrained Decoding / Structured Output** | Syntactic structure, object shape, required keys, and sometimes enum-like constraints. | Making malformed JSON less likely. |
| **Schema Parser** | Full local schema validation as implemented by the platform. | Catching unsupported or malformed generated payloads. |
| **Application Validator** | Business rules, state rules, permissions, tenant boundaries, numerical limits, and cross-field relationships. | Determining whether execution is allowed. |
| **Policy / Authorization Layer** | User identity, tenant scope, data residency, action risk, and approval requirements. | Enforcing security and governance. |
| **Post-Action Verifier** | Whether the external world actually changed as intended. | Confirming side effects after execution. |

A schema can make a payload well-formed. It cannot prove that the action is authorized, safe, current, affordable, or correct. That is the wrapper's job.

## The Argument Validation Pipeline

Before a model's proposed tool invocation reaches an execution engine, it must pass through deterministic validation gates. These gates convert a probabilistic proposal into an authorized execution request or a structured rejection.

```text
+--------------------------------------------------------------------------------
| ARGUMENT VALIDATION PIPELINE
+--------------------------------------------------------------------------------
|
| [ Model Tool Proposal ]
|      |
|      v
| [ 1. Syntactic Parse Gate ]
|      +--> failure: SYNTACTIC_PARSE_FAIL
|      |
|      v
| [ 2. Structural Schema Gate ]
|      +--> failure: STRUCTURAL_VIOLATION
|      |
|      v
| [ 3. Type Checking Gate ]
|      +--> failure: TYPE_MISMATCH
|      |
|      v
| [ 4. Range and Constraint Gate ]
|      +--> failure: OUT_OF_BOUNDS
|      |
|      v
| [ 5. Semantic Logic Gate ]
|      +--> failure: SEMANTIC_INVALIDITY
|      |
|      v
| [ 6. IAM / Tenant Scope Gate ]
|      +--> failure: PERMISSION_DENIED
|      |
|      v
| [ 7. Policy and Risk Gate ]
|      +--> failure: POLICY_VIOLATION
|      |
|      v
| [ 8. State Consistency Gate ]
|      +--> failure: STALE_STATE
|      |
|      v
| [ 9. Confirmation Gate ]
|      +--> pending: CONFIRMATION_MISSING
|      |
|      v
| [ 10. Budget and Rate-Limit Gate ]
|      +--> failure: BUDGET_EXHAUSTED or RATE_LIMITED
|      |
|      v
| [ Validated Execution Request ]
|
+--------------------------------------------------------------------------------
| Rule:
|   Execution begins only after parse, schema, semantic, permission, policy,
|   state, confirmation, and budget gates have passed.
+--------------------------------------------------------------------------------
```

| Pipeline Gate | Execution Activity | Target Exception | Standard Response |
| :--- | :--- | :--- | :--- |
| **Syntactic Parse** | Parse raw generated text into structured JSON or tool-call object. | `SYNTACTIC_PARSE_FAIL` | Reject execution and return parse error to repair loop if repair budget remains. |
| **Structural Schema** | Validate object shape, required fields, unknown fields, arrays, and nested objects. | `STRUCTURAL_VIOLATION` | Return missing, extra, or malformed fields to repair loop. |
| **Type Checking** | Verify primitive and compound types. | `TYPE_MISMATCH` | Return expected/actual type map to repair loop. |
| **Range and Constraint** | Enforce local numerical, string, enum, date, and cardinality limits. | `OUT_OF_BOUNDS` | Return bounded correction hint; do not execute. |
| **Semantic Logic** | Evaluate cross-field rules and business invariants. | `SEMANTIC_INVALIDITY` | Block action; ask model/user to re-evaluate inputs or route to clarification. |
| **IAM / Tenant Scope** | Verify active user, tenant, role, and tool scopes. | `PERMISSION_DENIED` | Block the tool call. Escalate only for suspicious, repeated, or high-risk attempts. |
| **Policy and Risk** | Check safety, compliance, data residency, side-effect class, and governance rules. | `POLICY_VIOLATION` | Fail closed for high-risk actions; otherwise return policy-safe explanation or escalation path. |
| **State Consistency** | Verify target resource exists, is current, unlocked, and in valid state. | `STALE_STATE` | Refresh authoritative state and ask the agent to re-plan. |
| **Confirmation** | Verify required approval token for high-impact action. | `CONFIRMATION_MISSING` | Suspend execution and render confirmation packet. |
| **Budget and Rate Limit** | Check loop budget, tool budget, cost cap, retry cap, and endpoint rate limits. | `BUDGET_EXHAUSTED` / `RATE_LIMITED` | Stop, defer, back off, or request budget approval depending on policy. |

Validation outcomes should produce structured feedback, not raw exception dumps. The feedback object should include:

```json
{
  "validation_status": "failed",
  "error_code": "TYPE_MISMATCH",
  "repairable": true,
  "retryable": false,
  "field_errors": [
    {
      "field": "invoice_id",
      "expected": "string UUID",
      "actual": "integer",
      "message": "invoice_id must be the invoice UUID from the active tenant scope."
    }
  ],
  "next_action": "repair_arguments"
}
```

The pipeline should never allow the model to “explain around” a failed gate. A failed gate blocks execution until a valid repair, approval, state refresh, fallback, or terminal decision occurs.

## Deterministic Wrapper Architecture

The deterministic wrapper is the secure execution boundary between the model and real systems. It receives a model-proposed action, validates the proposal, injects credentials outside the model context, enforces policy, executes the operation, normalizes the result, and emits trace evidence.

The wrapper is not a helper library. It is the enforcement point.

```text
+--------------------------------------------------------------------------------
| DETERMINISTIC WRAPPER ARCHITECTURE
+--------------------------------------------------------------------------------
|
| [ Probabilistic Model Loop ]
|      |
|      | proposes structured tool call
|      v
| [ Tool Proposal Envelope ]
|      |
|      v
| +-----------------------------+
| | 1. Parser                   |
| | raw output -> call object   |
| +-------------+---------------+
|               |
|               v
| +-----------------------------+
| | 2. Schema Validator         |
| | structure, types, fields    |
| +-------------+---------------+
|               |
|               v
| +-----------------------------+
| | 3. Semantic Validator       |
| | business and state logic    |
| +-------------+---------------+
|               |
|               v
| +-----------------------------+
| | 4. IAM / Tenant Checker     |
| | scopes, roles, boundaries   |
| +-------------+---------------+
|               |
|               v
| +-----------------------------+
| | 5. Policy Interceptor       |
| | risk, compliance, budgets   |
| +-------------+---------------+
|               |
|               v
| +-----------------------------+
| | 6. Confirmation Gate        |
| | approval token if required  |
| +-------------+---------------+
|               |
|               v
| +-----------------------------+
| | 7. Idempotency Manager      |
| | duplicate and replay guard  |
| +-------------+---------------+
|               |
|               v
| +-----------------------------+
| | 8. Transaction Manager      |
| | local tx, saga, compensation|
| +-------------+---------------+
|               |
|               v
| +-----------------------------+
| | 9. Executor                 |
| | API, DB, queue, sandbox RPC |
| +-------------+---------------+
|               |
|               v
| +-----------------------------+
| | 10. Output Normalizer       |
| | typed observation object    |
| +-------------+---------------+
|               |
|               v
| +-----------------------------+
| | 11. Trace Logger            |
| | span, audit, replay record  |
| +-------------+---------------+
|               |
|               v
| [ Normalized Observation ]
|      |
|      v
| [ Agent Loop Receives Verified Observation ]
|
+--------------------------------------------------------------------------------
| Rule:
|   The model proposes. The wrapper validates, authorizes, executes, records,
|   and returns a structured observation.
+--------------------------------------------------------------------------------
```

### Wrapper Components and Responsibilities

| Component | Responsibility | Failure Behavior |
| :--- | :--- | :--- |
| **Parser** | Converts model output into a structured call object. | Returns `SYNTACTIC_PARSE_FAIL`; no execution. |
| **Schema Validator** | Validates object shape, required fields, and types. | Returns repairable schema error. |
| **Semantic Validator** | Checks business rules and cross-field constraints. | Blocks action and requests re-plan or clarification. |
| **IAM / Tenant Checker** | Verifies user, tenant, role, and tool scopes. | Blocks action; escalates only if suspicious or severe. |
| **Policy Interceptor** | Applies compliance, risk, data-residency, and budget rules. | Fails closed or routes to review depending on risk. |
| **Confirmation Gate** | Requires explicit approval for high-risk actions. | Suspends execution until approval or rejection. |
| **Idempotency Manager** | Prevents duplicate side effects under retries. | Returns cached response, conflict, or in-progress status. |
| **Transaction Manager** | Defines local transaction, saga, compensation, or retry boundary. | Rolls back, compensates, or records partial success. |
| **Executor** | Performs API call, database operation, queue dispatch, or sandbox execution. | Captures raw result, timeout, or exception. |
| **Output Normalizer** | Converts raw result into typed observation object. | Returns observation-normalization error if parsing fails. |
| **Trace Logger** | Emits OpenTelemetry spans, audit logs, and replay metadata. | Preserves audit-critical trace before returning. |

### Credentials and Token Isolation

Raw secrets, API keys, OAuth tokens, database passwords, private certificates, and service credentials must never appear in model context or tool arguments.

The model should generate symbolic identifiers:

```json
{
  "tool": "fetch_invoice_v1",
  "arguments": {
    "tenant_id": "tenant_123",
    "invoice_id": "inv_456"
  }
}
```

The wrapper resolves credentials outside the model's view:

```text
symbolic identifiers -> policy check -> vault lookup -> scoped credential injection -> execution
```

Credential rules:

* The model never sees raw secrets.
* The wrapper injects credentials only after authorization passes.
* Credentials are scoped to the active user, tenant, and tool.
* Credentials should expire quickly and be bound to the run or call.
* Trace records should store credential reference IDs, not secret values.
* Tool outputs must be scrubbed before returning to the model.

Credential isolation is not optional. It is the difference between tool use and giving a stochastic parrot a root password with vibes-based supervision.

## Side-Effect Classification and Control

Tools must be classified by their side-effect profile, reversibility, external visibility, cost exposure, and required approval posture. Side-effect classification determines which gates must fire before execution and how the system handles retries, failures, compensation, and audit.

### Side-Effect Classification Model

| Side-Effect Class | Definition | Required Gates | Idempotency Posture | Confirmation Policy | Example |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **READ_ONLY** | Retrieves data or performs calculation without intended state mutation. | Parse, schema, type, permission, policy, budget, rate limit. | Not required for correctness, but request de-duplication and caching may still be useful. | No confirmation unless sensitive data scope expands. | Fetch account status, search docs, calculate tax estimate. |
| **EPHEMERAL_WRITE** | Writes temporary or sandbox-local state that is not externally visible. | Parse, schema, type, permission, sandbox, budget. | Recommended when retries may duplicate files, logs, or workspace artifacts. | Usually not required. | Write temp file, create local diagnostic artifact. |
| **LOW_RISK_INTERNAL** | Updates non-customer-visible internal state with limited blast radius. | All validation gates plus state consistency and trace logging. | Required for mutating operations. | Usually not required unless policy says otherwise. | Add internal tag, create draft ticket note. |
| **MEDIUM_RISK_WRITE** | Modifies operational state or internal workflow state that may affect users or teams. | All validation gates, state consistency, idempotency, audit trace, rollback or compensation plan. | Mandatory. | Conditional on risk, tenant policy, or workflow stage. | Create support ticket, update internal CRM field. |
| **HIGH_RISK_EXTERNAL** | Sends external communications, changes user-visible records, or schedules commitments. | All gates plus confirmation, audit, idempotency, and post-action verification. | Strictly mandatory. | Mandatory user or operator confirmation. | Send email, change customer profile, schedule customer event. |
| **CRITICAL_MUTATION** | Moves money, changes access control, deploys code, deletes data, or alters security posture. | All gates plus dual control, compliance review, compensation or rollback plan, and incident-grade trace. | Strictly mandatory with durable persistence. | Mandatory multi-party or privileged operator approval. | Charge card, transfer funds, grant admin role, deploy production change. |

### Read-Only Does Not Mean Risk-Free

Read-only tools are safer than mutating tools, but they are not automatically harmless.

Read-only calls can still:

* expose sensitive data
* violate tenant boundaries
* hit costly provider APIs
* trigger rate limits
* reveal externally observable access patterns
* return poisoned or prompt-injected content
* leak regulated data into model context
* overload retrieval or database systems

For that reason, read-only tools still require permission, policy, rate-limit, budget, and observation-normalization controls.

### Side-Effect and Loop Budgets

Side-effect class must influence loop budgets. A run that is allowed thirty read-only lookups should not automatically be allowed thirty email sends, invoice changes, or database writes.

| Budget Dimension | Applies To | Example Control |
| :--- | :--- | :--- |
| **Read Budget** | Retrieval, lookup, search, calculation. | Limit queries per run and per tenant. |
| **Write Budget** | Internal state changes and workspace mutations. | Limit commits and require trace IDs. |
| **External Action Budget** | Emails, tickets, calendar updates, provider calls. | Require approval and idempotency keys. |
| **Financial Budget** | Payments, purchases, API charges, paid tools. | Enforce dollar caps and approval thresholds. |
| **Critical Mutation Budget** | Access control, production deploys, destructive actions. | Default zero unless explicitly authorized. |

The orchestrator should treat side effects as budgeted action classes, not incidental tool behavior. A model should never discover that it has mutation authority by trying it and seeing what happens. That is not exploration. That is an incident report warming up.

## Idempotency, Retry Dynamics, and Repair Loops

Retries are unavoidable in distributed systems. Network calls time out, providers return transient errors, clients reconnect, queues redeliver messages, and workers crash. Because tool calls may mutate real state, every side-effecting operation must define how duplicate attempts are detected and handled.

### Idempotency Key Architecture

An idempotency key identifies one logical operation across retries. It must be unique, stable across retries, scoped to the tenant and operation, and bound to a payload hash so the same key cannot be reused for a different request.

A safe key can be derived as:

```text
IdempotencyKey = SHA256(
  workflow_id,
  run_id,
  tenant_id,
  user_id,
  tool_name,
  tool_version,
  logical_operation_id,
  payload_hash
)
```

Where:

| Field | Purpose |
| :--- | :--- |
| `workflow_id` | Binds key to the parent workflow. |
| `run_id` | Binds key to a specific agent run. |
| `tenant_id` | Prevents cross-tenant key collision. |
| `user_id` | Binds operation to active principal. |
| `tool_name` / `tool_version` | Prevents reuse across different contracts. |
| `logical_operation_id` | Identifies the intended business action. |
| `payload_hash` | Prevents same key from authorizing different arguments. |

### Idempotency State Model

An idempotency record should track the lifecycle of the logical operation:

| Status | Meaning | Duplicate Request Behavior |
| :--- | :--- | :--- |
| **PENDING** | Operation has been reserved but not completed. | Return `409 CONCURRENT_REQUEST_IN_PROGRESS` or retry-after. |
| **COMPLETED** | Operation succeeded and response is cached. | Return cached response. |
| **FAILED_RETRYABLE** | Attempt failed before committing side effect. | Allow retry with same key and same payload hash. |
| **FAILED_FINAL** | Attempt failed in a way that must not be retried automatically. | Return stored failure and require repair or escalation. |
| **COMPENSATED** | Operation committed but later compensation completed. | Return compensated state and require post-action verification. |
| **EXPIRED** | Key expired according to retention policy. | Treat according to contract: reject, rebuild from ledger, or require new operation ID. |

### Relational Co-Location and TOCTOU Mitigation

A common failure mode is the Time-of-Check to Time-of-Use race. If the wrapper checks a cache, executes a side effect, and only later records the result, concurrent retries can duplicate the side effect.

For critical mutations, the local idempotency record and local business state should be coordinated in the same durable transactional store whenever possible. For external provider calls that cannot be included in the local database transaction, the wrapper must also pass the idempotency key to the external provider when supported and reconcile the final state through post-action verification.

A local idempotency table can be modeled as:

```sql
CREATE TABLE idempotency_keys (
    tenant_id BIGINT NOT NULL,
    idempotency_key TEXT NOT NULL,
    request_hash BYTEA NOT NULL,
    status TEXT NOT NULL CHECK (
        status IN (
            'PENDING',
            'COMPLETED',
            'FAILED_RETRYABLE',
            'FAILED_FINAL',
            'COMPENSATED',
            'EXPIRED'
        )
    ),
    response_status INTEGER,
    response_body JSONB,
    error_code TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    completed_at TIMESTAMPTZ,
    expires_at TIMESTAMPTZ NOT NULL,
    PRIMARY KEY (tenant_id, idempotency_key)
);

CREATE INDEX idempotency_keys_expires_idx
ON idempotency_keys (expires_at)
WHERE status IN ('PENDING', 'COMPLETED', 'FAILED_RETRYABLE');
```

A safe execution flow is:

```text
1. Compute payload_hash from canonicalized request arguments.

2. Begin local transaction.

3. SELECT idempotency record FOR UPDATE.

4. If record exists:
     - If request_hash differs:
         return SIGNATURE_MISMATCH.
     - If status is COMPLETED:
         return cached response.
     - If status is PENDING:
         return CONCURRENT_REQUEST_IN_PROGRESS.
     - If status is FAILED_FINAL:
         return stored failure.
     - If status is FAILED_RETRYABLE:
         continue only if retry policy permits.

5. If record does not exist:
     - INSERT record with status PENDING.

6. Commit local reservation.

7. Execute side effect with same idempotency key where supported.

8. Capture raw result, timeout, or exception.

9. Begin update transaction.

10. Store final status:
      - COMPLETED if operation succeeded.
      - FAILED_RETRYABLE if no side effect committed and retry is safe.
      - FAILED_FINAL if retry is unsafe.
      - COMPENSATED if compensation completed.

11. Commit update.

12. Return normalized observation object.
```

This pattern avoids the false comfort of “we checked Redis, therefore we are safe.” Caches are useful. They are not a transaction boundary for critical mutations.

### Retries versus Repair Loops

Retries and repairs solve different problems and must not be conflated.

| Mechanism | Problem Type | Payload Changes? | Example | Control |
| :--- | :--- | :---: | :--- | :--- |
| **Retry** | Transient environmental failure. | No | Timeout, 503, connection reset, temporary rate limit. | Same payload, same idempotency key, exponential backoff with jitter. |
| **Repair Loop** | Invalid model proposal. | Yes | Missing field, wrong type, invalid enum, semantic mismatch. | New proposal after structured validation feedback. |
| **Re-plan** | Tool result changes task state or reveals goal infeasibility. | Usually yes | Resource no longer exists, source conflict, permission missing. | Return to planner with verified observation. |
| **Escalation** | Automated continuation is unsafe or uncertain. | No autonomous execution. | Confirmation needed, budget exhausted, critical mutation. | Human, safer model, or fail-closed path. |

Retry backoff should use jitter:

```text
wait_time = base_time * 2^attempt + random_jitter
```

Repair loops must be bounded:

| Repair Control | Purpose |
| :--- | :--- |
| **Maximum repair attempts** | Prevents infinite argument correction loops. |
| **Input fingerprinting** | Detects repeated identical bad payloads. |
| **Error fingerprinting** | Detects repeated identical validation failures. |
| **Repair budget** | Prevents token spend from growing without progress. |
| **Escalation threshold** | Moves persistent failures to human review or terminal state. |

A repair loop should stop when the model produces the same invalid argument signature twice, consumes the repair budget, or triggers a non-repairable error such as `PERMISSION_DENIED`, `POLICY_VIOLATION`, or `SIGNATURE_MISMATCH`.

## Transaction Boundaries and Eventual Consistency

Tool contracts rarely execute inside a single local ACID database transaction. Once a workflow crosses service boundaries, external SaaS APIs, payment rails, or asynchronous message queues, atomicity gives way to explicit transaction boundaries and eventual consistency. Every mutating tool contract must declare which transactional pattern governs its side effects (`transactional.semantics` in the Tool Contract Schema).

| Transactional Semantic | Atomicity Scope | Failure Handling Strategy | Typical Use Case |
| :--- | :--- | :--- | :--- |
| **`read_only`** | None (no intended mutation). | Safe to retry with backoff; still subject to ACL, rate-limit, and budget controls. | Account lookup, policy check, retrieval query. |
| **`idempotent_write`** | Local single-resource write with idempotency key. | Retry with identical idempotency key and payload hash until terminal status is observed. | Upsert tag, update draft metadata, store cache entry. |
| **`compensable_write`** | Local commit that can be logically reversed by a paired compensating tool. | Execute registered `compensation_tool` in reverse order if a downstream step fails before the pivot. | Reserve inventory, create draft invoice, allocate temporary workspace. |
| **`saga_step`** | Multi-service workflow step coordinated via an explicit saga orchestrator or transactional outbox. | Track step state in a durable saga journal; drive backward compensation before pivot or forward recovery after pivot. | Order provisioning, ticket + billing + notification workflows. |
| **`irreversible_pivot`** | Point-of-no-return external commitment that cannot be cleanly undone. | Strongest confirmation gate, strict idempotency, and mandatory pre-flight verification before execution. | Capture payment, send external email, execute production deploy, revoke access. |
| **`retryable_post_pivot`** | Downstream step following a committed pivot transaction. | Never roll back across the pivot; retry idempotently via forward recovery until eventual consistency converges. | Post-payment receipt dispatch, ledger reconciliation entry, downstream index sync. |

### Outbox, Saga Orchestration, and Compensation Discipline

For multi-step mutations spanning independent systems, two-phase commit (2PC) across third-party APIs is unavailable or operationally prohibitive. Instead, wrappers should pair a local transactional outbox (recording intent, idempotency key, and saga step status atomically with local state) with explicit saga orchestration:

* **Pre-Pivot Steps:** Every mutating step executed prior to the pivot transaction must declare an idempotent `compensation_tool` in its contract. Compensation is a new forward business transaction that semantically offsets the earlier commit; it is not an atomic rollback and must preserve both events in the audit trail.
* **The Pivot Transaction:** Workflows should sequence irreversible actions as late as possible and gate them with human confirmation, fresh state checks, and durable idempotency reservations.
* **Post-Pivot Steps:** Once the pivot commits, remaining steps must be retryable and idempotent so the system converges through forward recovery rather than leaving partial state stranded.
* **Handoff to Post-Action Verification:** A tool wrapper owns enforcing the transaction boundary during invocation; **AI-ENG-O (Action Verification)** owns authoritative read-after-write verification, discrepancy classification, and recovery execution whenever actual external state diverges from the contract's expected outcome.

## Confirmation Gates and Human-in-the-Loop Orchestration

Confirmation gates transfer decision authority from the autonomous loop to a human, operator, supervisor, compliance process, or multi-party approval mechanism. A confirmation gate is required when the model proposes an action whose side effects exceed the autonomy boundary.

### Confirmation Gate Pattern Library

| Pattern Name | Triggering Criteria | User Experience Model | Target System Action |
| :--- | :--- | :--- | :--- |
| **User Consent** | Accessing personal directories, private repositories, customer metadata, or sensitive read scopes. | Authorization card showing exact resource, scope, duration, and requesting workflow. | Issue scoped approval token or reject access. |
| **Operator Review** | Medium-risk writes, internal workflow mutations, or ambiguous business consequences. | Supervisor dashboard showing proposed action, payload, before/after state, and evidence. | Hold execution until approval or rejection. |
| **Dual Control / M-of-N** | Money movement, access-control changes, destructive database operations, production deployment. | Multi-approver workflow with role checks and cryptographic or logged approval events. | Proceed only after required approvals are collected. |
| **Compliance Gate** | Legal commitment, regulated data movement, cross-border transfer, policy exception. | Policy review packet with justification, data class, jurisdiction, and accountable owner. | Block transaction until compliance approval. |
| **Async Review Queue** | High-volume actions that can wait for batch approval. | Queue with sorting, expiry, sampling, and bulk review controls. | Hold actions in pending table until approved or expired. |

### Consent Theater versus Payload Inspection

Consent theater occurs when the user is shown a generic prompt such as:

```text
The agent wants to run charge_card. Proceed?
```

That is not meaningful approval. A secure confirmation gate must show the concrete payload, expected consequence, risk class, and rejection outcome.

A useful confirmation packet includes:

| Field | Purpose |
| :--- | :--- |
| **Action name** | Identifies the tool and contract version. |
| **Plain-language consequence** | Explains what will happen if approved. |
| **Concrete arguments** | Shows exact target IDs, amount, recipients, dates, or resources. |
| **Before state** | Shows current authoritative state when available. |
| **After state** | Shows expected state after successful execution. |
| **Idempotency fingerprint** | Allows duplicate detection and audit linkage. |
| **Risk class** | Explains why approval is required. |
| **Approval expiry** | Prevents stale approvals from authorizing later actions. |
| **Approver identity** | Records who approved or rejected the action. |
| **Rollback / compensation status** | States whether the action can be reversed. |
| **Rejection path** | Explains what happens if approval is denied. |
| **Trace ID** | Links confirmation to replay and audit records. |

Example confirmation card:

```text
+--------------------------------------------------------------------------------
| CONFIRMATION REQUEST REQUIRED
+--------------------------------------------------------------------------------
|
| Action:
|   Charge Customer Card
|
| Tool:
|   charge_customer_card_v2
|
| Target Account:
|   cust_9921_beta
|
| Amount:
|   $4,999.00 USD
|
| Before State:
|   invoice inv_1007 is open and unpaid
|
| Expected After State:
|   invoice inv_1007 is marked paid if charge succeeds
|
| Idempotency Fingerprint:
|   f2a8...3b1a
|
| Risk Class:
|   CRITICAL_MUTATION
|
| Compensation:
|   Refund may be possible, but original charge is externally visible
|
| Approval Expires:
|   10 minutes after creation
|
| If Rejected:
|   The run will terminate with CONFIRM_REQUIRED_REJECTED
|
| Trace:
|   trace_abc123
|
+--------------------------------------------------------------------------------
```

### Approval Tokens

Approval should produce a structured token that the wrapper can verify.

```json
{
  "approval_id": "appr_123",
  "trace_id": "trace_abc123",
  "tool_name": "charge_customer_card_v2",
  "tool_version": "2.1.0",
  "payload_hash": "sha256:f2a8...",
  "approver_id": "user_456",
  "approved_at": "2026-06-13T15:30:00Z",
  "expires_at": "2026-06-13T15:40:00Z",
  "approval_scope": "single_execution",
  "decision": "approved"
}
```

The wrapper must reject approval tokens that are expired, scoped to a different payload hash, issued by an unauthorized approver, reused outside policy, or detached from the active trace.

## Output Contracts and Observation Quality

Tool executions must return normalized observation objects, not raw logs, ambiguous prose, database stack traces, or provider-specific error blobs. The observation object is the authoritative execution result that the agent loop may use for subsequent reasoning.

The output contract must distinguish:

* tool identity
* execution metadata
* status
* normalized result data
* structured errors
* warnings
* verification hints
* trace and audit pointers

### Observation Object Schema

```json
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "$id": "https://canon.ai-eng.org/v5/observation.schema.json",
  "title": "ObservationObject",
  "type": "object",
  "required": [
    "tool_identity",
    "execution_metadata",
    "status",
    "result_payload",
    "verification"
  ],
  "additionalProperties": false,
  "properties": {
    "tool_identity": {
      "type": "object",
      "required": [
        "name",
        "version",
        "call_id"
      ],
      "additionalProperties": false,
      "properties": {
        "name": {
          "type": "string"
        },
        "version": {
          "type": "string"
        },
        "call_id": {
          "type": "string"
        }
      }
    },
    "execution_metadata": {
      "type": "object",
      "required": [
        "timestamp",
        "latency_ms",
        "idempotency_hit",
        "trace_id",
        "attempt_number"
      ],
      "additionalProperties": false,
      "properties": {
        "timestamp": {
          "type": "string",
          "format": "date-time"
        },
        "latency_ms": {
          "type": "integer",
          "minimum": 0
        },
        "idempotency_hit": {
          "type": "boolean"
        },
        "trace_id": {
          "type": "string"
        },
        "attempt_number": {
          "type": "integer",
          "minimum": 1
        }
      }
    },
    "status": {
      "type": "object",
      "required": [
        "code",
        "is_error",
        "taxonomy_class",
        "retryable",
        "repairable",
        "requires_approval",
        "fail_closed"
      ],
      "additionalProperties": false,
      "properties": {
        "code": {
          "type": "integer"
        },
        "is_error": {
          "type": "boolean"
        },
        "taxonomy_class": {
          "type": "string",
          "enum": [
            "SUCCESS",
            "PARTIAL_SUCCESS",
            "SYNTACTIC_PARSE_FAIL",
            "STRUCTURAL_VIOLATION",
            "TYPE_MISMATCH",
            "OUT_OF_BOUNDS",
            "SEMANTIC_INVALIDITY",
            "PERMISSION_DENIED",
            "POLICY_VIOLATION",
            "STALE_STATE",
            "CONFIRMATION_MISSING",
            "BUDGET_EXHAUSTED",
            "RATE_LIMITED",
            "TIMEOUT",
            "IDEMPOTENCY_CONFLICT",
            "SIGNATURE_MISMATCH",
            "DEPENDENCY_UNAVAILABLE",
            "OBSERVATION_NORMALIZATION_FAIL",
            "COMPENSATION_REQUIRED",
            "COMPENSATION_FAILED",
            "UNKNOWN_ERROR"
          ]
        },
        "retryable": {
          "type": "boolean"
        },
        "repairable": {
          "type": "boolean"
        },
        "requires_approval": {
          "type": "boolean"
        },
        "fail_closed": {
          "type": "boolean"
        }
      }
    },
    "result_payload": {
      "type": "object",
      "required": [
        "data",
        "errors",
        "warnings"
      ],
      "additionalProperties": false,
      "properties": {
        "data": {
          "type": [
            "object",
            "null"
          ]
        },
        "errors": {
          "type": "array",
          "items": {
            "type": "object",
            "required": [
              "field",
              "message",
              "code"
            ],
            "additionalProperties": false,
            "properties": {
              "field": {
                "type": [
                  "string",
                  "null"
                ]
              },
              "message": {
                "type": "string"
              },
              "code": {
                "type": "string"
              }
            }
          }
        },
        "warnings": {
          "type": "array",
          "items": {
            "type": "string"
          }
        }
      }
    },
    "verification": {
      "type": "object",
      "required": [
        "post_action_verification_required",
        "target_state_reference",
        "expected_state",
        "delay_seconds"
      ],
      "additionalProperties": false,
      "properties": {
        "post_action_verification_required": {
          "type": "boolean"
        },
        "target_state_reference": {
          "type": [
            "string",
            "null"
          ]
        },
        "expected_state": {
          "type": [
            "object",
            "null"
          ]
        },
        "delay_seconds": {
          "type": "integer",
          "minimum": 0
        }
      }
    }
  }
}
```

### Observation Quality Rules

| Rule | Reason |
| :--- | :--- |
| **Return typed status, not prose.** | The agent should not infer success from vague text. |
| **Preserve raw payload out of context.** | Raw logs may contain secrets, stack traces, or prompt injection. |
| **Normalize errors.** | The orchestrator needs retry/repair/escalation semantics. |
| **Expose verification hints.** | Post-action verification needs target state and expected result. |
| **Include idempotency state.** | Retries need to know whether the result came from a replay. |
| **Include trace ID.** | Every observation must be replayable and auditable. |
| **Separate warnings from errors.** | Partial success and degraded results require clear handling. |

The model should receive the normalized observation object, not the raw provider response. Raw responses can be stored in secure trace storage and referenced by pointer when needed for debugging or audit.

## Safe Execution Pattern Library

To protect internal systems from model-driven execution risks, execution wrappers must implement strict, sandboxed isolation rules:

* **Database Execution Engine:** Raw SQL generated by models must never be executed directly against database engines. Wrappers must use parameterized queries, read/write separation, query allowlists, Row-Level Security (RLS) policies, and query result caps.  
* **File System Wrapper:** File mutation tools must restrict paths using path normalization and chroot directory confinement to prevent directory traversal attacks. Sandboxes must use soft-delete policies rather than permanent removal commands.  
* **Code Execution Sandboxes:** Dynamic code generated by models (e.g., Python scripts) must execute in isolated gRPC micro-containers with strict CPU, memory, and network limits.  
* **Browser and Web Inspection Tools:** Web browsing tools must use a domain allowlist, enforce navigation boundaries, and block Server-Side Request Forgery (SSRF) paths. Form submissions must be gated behind confirmation controls.  
* **Email and Communication Dispatchers:** Outbound communication systems must route drafts to a staging interface first. Real-time dispatches must run verification checks against the recipient database to prevent accidental data leakages.

## Tool Error Taxonomy

When a tool execution fails, the wrapper must map the technical failure into a standardized taxonomy. The taxonomy tells the orchestrator whether the failure is repairable, retryable, approval-gated, fail-closed, or escalation-worthy.

| Technical Error Code | Systemic Definition | Repairable by Model? | Retryable Without Payload Change? | Approval Required? | Standard System Response |
| :--- | :--- | :---: | :---: | :---: | :--- |
| **SYNTACTIC_PARSE_FAIL** | Generated output could not be parsed as valid JSON or tool-call structure. | Yes | No | No | Return parse error to repair loop. |
| **STRUCTURAL_VIOLATION** | Parsed object fails required schema shape or contains unexpected fields. | Yes | No | No | Return missing/extra field map to repair loop. |
| **TYPE_MISMATCH** | Parameter type differs from schema definition. | Yes | No | No | Return expected and actual types. |
| **OUT_OF_BOUNDS** | Value violates numeric, date, string, enum, or cardinality constraints. | Yes | No | No | Return explicit bounds or allowed values. |
| **SEMANTIC_INVALIDITY** | Arguments violate business logic or cross-field rules. | Sometimes | No | Maybe | Ask model to re-plan or ask user for missing/invalid domain facts. |
| **PERMISSION_DENIED** | User, tenant, or agent lacks required scope. | No | No | No | Block action; escalate if repeated, suspicious, or high-risk. |
| **POLICY_VIOLATION** | Action violates safety, compliance, data residency, or governance policy. | No | No | Sometimes | Fail closed or route to compliance review if exceptions are permitted. |
| **STALE_STATE** | Target resource changed since proposal was created. | Yes, after refresh | No | No | Refresh authoritative state and re-plan. |
| **CONFIRMATION_MISSING** | Required approval token is absent, invalid, expired, or mismatched. | No | No | Yes | Pause execution and render confirmation packet. |
| **BUDGET_EXHAUSTED** | Run exceeds token, tool, dollar, wall-clock, retry, or side-effect budget. | No | No | Budget expansion only | Terminate or request budget approval. |
| **RATE_LIMITED** | Tool endpoint or gateway limit is reached. | No | Yes, after delay | No | Back off with jitter or defer. |
| **TIMEOUT** | Tool did not complete inside timeout. | No | Yes, if idempotent | No | Retry with same idempotency key or escalate after retry cap. |
| **DEPENDENCY_UNAVAILABLE** | Required database, provider, queue, or service is down. | No | Yes, after recovery | No | Use fallback, degraded mode, or dependency-failure terminal state. |
| **IDEMPOTENCY_CONFLICT** | Same key is already in progress. | No | Yes, later | No | Return 409-style in-progress observation with retry-after. |
| **SIGNATURE_MISMATCH** | Same idempotency key was reused with different payload hash. | No | No | No | Reject as tampering or client bug; fail closed for mutation. |
| **OBSERVATION_NORMALIZATION_FAIL** | Tool returned data that wrapper could not normalize into observation schema. | No | Maybe | No | Preserve raw payload securely and route to repair or incident handling. |
| **COMPENSATION_REQUIRED** | A later step failed after earlier side effect committed. | No | No | Maybe | Execute compensation tool or route to operator. |
| **COMPENSATION_FAILED** | Attempted compensation failed or produced uncertain state. | No | Maybe | Yes | Escalate to operator and mark state as requiring reconciliation. |
| **UNKNOWN_ERROR** | Failure does not map to known taxonomy. | No | No by default | Maybe | Fail safe, preserve trace, and require classification before retry. |

### Response Vector Model

Every error should produce a response vector:

```json
{
  "error_code": "STALE_STATE",
  "repairable": true,
  "retryable": false,
  "requires_approval": false,
  "fail_closed": false,
  "escalate": false,
  "next_action": "refresh_state_and_replan"
}
```

The orchestrator should not decide from HTTP status alone. A `400` may be repairable, a `409` may be retryable later, a `403` may be ordinary denial or suspicious escalation, and a `200` may still contain a business-level failure. The taxonomy is the contract.

## Tool Contract Failure Mode Map

Tool integrations fail at the boundary between probabilistic proposals and deterministic systems. Robust contracts identify the failure mode, constrain the blast radius, and route the system toward repair, retry, compensation, escalation, or termination.

| Failure Mode | Direct Systemic Cause | Downstream Systemic Impact | Technical Mitigation Strategy |
| :--- | :--- | :--- | :--- |
| **Silent Data Corruption** | Invalid parameter values bypass weak validation. | Corrupted records, bad workflow state, downstream crashes. | Enforce strict schemas, semantic checks, and post-action verification. |
| **Runaway Repair Loops** | Model repeatedly emits invalid arguments after validation errors. | Token spend spikes and tool execution stalls. | Cap repair attempts; fingerprint repeated invalid payloads. |
| **TOCTOU Race Condition** | Check-then-act spans separate cache and execution layers. | Duplicate side effects or inconsistent state. | Use durable idempotency records and transactionally coordinated state. |
| **Unsafe Retries** | Mutating endpoint retried without idempotency key. | Duplicate charges, duplicate emails, duplicate records. | Require idempotency keys for side-effecting operations. |
| **Prompt-Injection Tool Misuse** | Retrieved or user-provided text manipulates tool parameters. | Unauthorized data access, exfiltration, or mutation. | Treat tool arguments as proposals; enforce policy outside model context. |
| **Confirmation Theater** | Approval UI hides concrete payload and consequences. | Users approve actions they do not understand. | Show exact arguments, before/after state, risk class, and rejection path. |
| **Credential Exfiltration** | Secrets appear in prompts, tool args, traces, or model-visible errors. | Compromised systems and unauthorized access. | Keep credentials in wrapper/vault; scrub observations and errors. |
| **Schema Drift Outage** | Backend API changes without contract update. | Tool calls fail or observations become unparseable. | Version contracts and run integration tests before promotion. |
| **Stale Idempotency Record** | PENDING keys never resolve after worker crash. | Legitimate retries blocked indefinitely. | TTL, reconciliation worker, and explicit stuck-key recovery. |
| **Idempotency Payload Mismatch** | Same idempotency key reused with different payload. | Tampering risk or accidental cross-operation collision. | Bind key to payload hash and reject mismatches. |
| **Observation Schema Drift** | Tool output changes but normalizer remains old. | Agent receives missing, wrong, or ambiguous observations. | Version output schemas and test normalizers against provider changes. |
| **Overbroad Tool Affordance** | Tool description covers too many operations. | Model selects powerful tool for weakly related task. | Split tools by side-effect and use narrow descriptions. |
| **Approval Token Replay** | Approval token reused for different payload or after expiry. | Unauthorized delayed or altered action. | Bind approval token to payload hash, trace ID, approver, and expiry. |
| **Tool Output Injection** | Tool result contains instructions targeting the model. | Model follows malicious content from external source. | Mark tool outputs as data, sanitize, and isolate instructions from observations. |
| **Compensation Failure** | Reversal action fails after partial transaction. | System remains in uncertain or inconsistent state. | Escalate to operator, preserve saga journal, and require reconciliation. |
| **Error Taxonomy Collapse** | Wrapper returns generic failure text. | Orchestrator cannot choose retry, repair, fail-closed, or escalation. | Normalize every failure into standard response vector. |
| **Unbounded External Cost** | Tool invokes paid API without budget enforcement. | Denial-of-wallet and runaway vendor spend. | Apply per-tool, per-run, and per-tenant cost limits. |
| **Cross-Tenant Tool Confusion** | Arguments or credentials resolve against wrong tenant. | Data leak or unauthorized mutation. | Bind every call to tenant scope and enforce row-level permissions. |
| **Partial Success Ambiguity** | Multi-step tool returns success despite partial failure. | Agent updates state incorrectly. | Return `PARTIAL_SUCCESS` with completed steps, failed steps, and verification hints. |
| **Missing Post-Action Verification** | Tool response assumed to prove durable external state. | State drift between agent trace and real system. | Require verification handoff for mutating tools. |

Failure-mode doctrine:

```text
A tool contract is successful only when invalid proposals are blocked,
valid actions are executed safely, retries do not duplicate side effects,
and observations tell the agent what actually happened.
```

## Evaluation and Observability Guidance

Tool contract observability must show what the model proposed, what the wrapper accepted, what the system executed, what failed, what was repaired, what was retried, what required approval, and what observation returned to the agent loop.

### Key Telemetry and SRE Metrics

| Metric | Formula | What It Measures |
| :--- | :--- | :--- |
| **First-Pass Schema Valid Rate** | `schema_valid_first_try / total_tool_proposals` | How often the model produces structurally valid tool calls without repair. |
| **Schema-Valid Call Rate** | `schema_valid_calls / total_tool_proposals` | Overall structural adherence after repair attempts. |
| **Semantic-Valid Rate** | `semantic_valid_calls / schema_valid_calls` | How often structurally valid calls also satisfy business logic. |
| **Validation Failure Rate** | `rejected_execution_attempts / total_tool_proposals` | How much proposed tool traffic is blocked before execution. |
| **Repair Success Rate** | `successfully_repaired_calls / triggered_repair_loops` | Whether repair loops actually improve invalid payloads. |
| **Repair Saturation Rate** | `repair_loops_exhausted / triggered_repair_loops` | How often repair loops hit attempt limits. |
| **Unauthorized Proposal Rate** | `permission_denied_proposals / total_tool_proposals` | Whether models are attempting tools outside active scope. |
| **Policy Violation Rate** | `policy_violations / total_tool_proposals` | Frequency of compliance, safety, or governance blocks. |
| **Confirmation Required Rate** | `confirmation_required_calls / mutating_tool_proposals` | How often proposed actions require human approval. |
| **Confirmation Rejection Rate** | `rejected_confirmations / confirmation_requests` | Whether models are proposing actions humans decline. |
| **Confirmation Bypass Attempt Rate** | `missing_or_invalid_approval_tokens / confirmation_required_calls` | Whether execution attempts proceed without valid approval. |
| **Idempotency Replay Rate** | `idempotency_hits / mutating_requests` | Frequency of duplicate request handling. |
| **Idempotency Conflict Rate** | `signature_mismatches / idempotency_key_matches` | Payload mismatch or key misuse. |
| **Retry Success Rate** | `successful_retries / retry_attempts` | Whether transient failure handling is effective. |
| **Unsafe Retry Block Rate** | `blocked_non_idempotent_retries / retry_attempts` | Whether the wrapper blocks dangerous duplicate mutations. |
| **Observation Normalization Failure Rate** | `normalization_failures / tool_executions` | Whether tool outputs match expected observation contracts. |
| **Post-Action Verification Required Rate** | `verification_required_observations / mutating_observations` | How often mutating actions require AI-ENG-O handoff. |
| **Compensation Success Rate** | `successful_compensations / compensation_attempts` | Whether sagas can recover from partial failure. |
| **Tool Cost per Successful Action** | `tool_cost / successful_tool_executions` | Economic efficiency at the tool boundary. |
| **Trace Completeness Rate** | `complete_tool_traces / total_tool_calls` | Whether calls are replayable and auditable. |

### OpenTelemetry and Context Propagation

Every tool call should emit a span linked to the parent model/orchestrator span.

Required span attributes include:

| Attribute | Purpose |
| :--- | :--- |
| `gen_ai.operation.name` | Set to `execute_tool` or equivalent platform convention. |
| `tool.name` | Stable tool contract name. |
| `tool.version` | Tool contract version. |
| `tool.call_id` | Unique call ID. |
| `tool.side_effect_class` | Read-only, write, external, or critical mutation classification. |
| `tool.validation.status` | Passed, failed, repaired, blocked, approval pending. |
| `tool.error_code` | Standard taxonomy code when failure occurs. |
| `tool.retryable` | Whether retry is permitted. |
| `tool.repairable` | Whether model repair is permitted. |
| `tool.idempotency_key_hash` | Hashed idempotency key, never raw sensitive payload. |
| `tool.approval_id` | Approval reference when applicable. |
| `tenant.id` | Tenant scope. |
| `trace.replayable` | Whether required replay fields were captured. |

### Tool Contract Evaluation Harness

Tool contracts should be evaluated in CI and production replay.

| Test Mode | Purpose |
| :--- | :--- |
| **Schema Conformance Tests** | Verify generated tool calls satisfy strict schemas. |
| **Semantic Validation Tests** | Test business logic, cross-field constraints, and state rules. |
| **Permission Boundary Tests** | Confirm unauthorized users, tenants, and agents are blocked. |
| **Approval Gate Tests** | Verify high-risk actions require valid approval tokens. |
| **Idempotency Tests** | Confirm duplicate mutating requests do not duplicate side effects. |
| **Retry Tests** | Simulate timeouts, 503s, and network failures with safe retry behavior. |
| **Repair Loop Tests** | Ensure invalid payloads can be corrected within repair limits. |
| **Observation Contract Tests** | Validate wrapper outputs against observation schema. |
| **Compensation Tests** | Verify compensating actions work after partial failure. |
| **Prompt-Injection Tests** | Ensure tool outputs cannot smuggle instructions into the agent loop. |
| **Schema Drift Tests** | Compare backend API changes against tool contract compatibility. |
| **Replay Tests** | Reconstruct tool calls from trace and verify deterministic decisions. |

A tool contract is production-ready only when it can be validated, observed, replayed, and rolled back. Otherwise it is not a contract. It is a polite suggestion with a JSON hat.

## Cross-Canon Handoff Map

The tool contract boundary described in **AI-ENG-N** serves as a core integration point across the AI Engineering Systems Canon. It converts model-generated action proposals into validated, authorized, idempotent, observable execution events.

| Target Module | Canonical Focus | Operational Handoff Vector |
| :--- | :--- | :--- |
| **AI-ENG-M — Agentic Orchestration** | Loop control, budgets, state machines, termination, escalation. | Receives tool eligibility, validation results, repair-loop outcomes, approval state, and observation objects. |
| **AI-ENG-O — Post-Action Verification** | Verification after mutation. | Receives normalized observations, verification hints, idempotency keys, target state references, and expected state. |
| **AI-ENG-S — Production Pathologies** | Runtime and tool pathologies. | Uses error taxonomy, retry traces, validation failures, and runaway repair-loop metrics. |
| **AI-ENG-T — Security & Trust Boundaries** | Permissions, prompt injection, identity, and trust. | Consumes tool scopes, tenant boundaries, permission denials, and tool-output injection controls. |
| **AI-ENG-U — Tool Servers & Dependency Risk** | Remote tool infrastructure and dependency posture. | Receives transport requirements, server authorization rules, timeout policies, and dependency-failure taxonomy. |
| **AI-ENG-V — Resource Abuse & Cost Management** | Denial-of-wallet, quota, and abuse controls. | Uses per-tool budgets, repair-loop costs, rate limits, retry counts, and external API spend. |
| **AI-ENG-W — Fallback & Degraded Modes** | Fallback chains and degraded execution. | Uses retryable/non-retryable error classes, dependency unavailable states, and safe fallback eligibility. |
| **AI-ENG-X — User Control** | User-facing transparency and control. | Renders confirmation packets, concrete payload inspection, rejection paths, and approval consequences. |
| **AI-ENG-Y — Human-in-the-Loop** | Review and approval workflows. | Receives approval requests, escalation packets, risk class, payload hash, and review trace. |
| **AI-ENG-Z — Telemetry & Observability** | Metrics, traces, dashboards, and runtime visibility. | Receives OpenTelemetry spans, validation metrics, idempotency events, repair-loop outcomes, and tool latency. |
| **AI-ENG-AA — Agentic Evaluation & Benchmarking** | Evaluation of tool use and trajectories. | Uses schema-valid rates, semantic-valid rates, unauthorized proposal rates, repair success, and observation quality metrics. |
| **AI-ENG-AB — Auditability & Replay** | Replayable traces and evidence trails. | Stores tool proposals, validation decisions, approval tokens, idempotency keys, observations, and wrapper versions. |
| **AI-ENG-AC — Incident Response** | Operational response and rollback. | Coordinates incidents involving cascading tool failures, database locks, schema drift, compensation failure, and unsafe retries. |
| **AI-ENG-AD — Governance, Policy, Compliance & Accountability** | Approval policy, delegated authority, regulated actions, and accountability. | Owns tool approval policy, side-effect classes, exception records, contract lifecycle, audit boundaries, and accountable decision owners. |
| **AI-ENG-AJ — Agentic Reference Architectures** | Reference architecture patterns. | Implements wrapper templates, validation classes, transaction patterns, observation schemas, and tool-contract blueprints. |

The durable handoff is this:

```text
AI-ENG-N exports the deterministic execution contract:
what a model may propose, what the system will validate,
who may authorize it, how side effects are controlled,
how retries stay safe, and what observation returns to the loop.
```

## Durable Principles of Tool Contract Architecture

### I. Probabilistic Proposals Require Deterministic Execution Boundaries

Language models must never run unmediated database queries, shell scripts, system commands, payment operations, email sends, or infrastructure mutations. They may propose explicit, schema-bound actions. Deterministic wrappers decide whether those proposals are valid, authorized, affordable, approved, and safe to execute.

### II. Structural Validation Must Occur Before Transactional Execution

Parsing, schema validation, type checks, semantic validation, permission checks, policy checks, state checks, confirmation checks, and budget checks must complete before a mutating action starts. A model-generated payload becomes executable only after the wrapper accepts it.

### III. Side Effects Must Be Classified Before They Are Allowed

Read-only lookup, ephemeral write, internal mutation, external communication, financial transaction, and critical infrastructure change are not the same kind of action. Each side-effect class requires different approval, idempotency, transaction, verification, and audit controls.

### IV. Mutations Require Idempotency Proportional to Risk

Critical mutations require durable idempotency records, payload-hash binding, replay-safe responses, and transactionally coordinated local state. Lower-risk ephemeral writes may use lighter de-duplication patterns, but no mutating tool should be retried blindly.

### V. Credentials Must Be Isolated from the Model Context

API keys, OAuth tokens, database credentials, certificates, and service secrets must remain outside model prompts, tool arguments, and model-visible observations. The model provides symbolic identifiers. The wrapper resolves and injects scoped credentials only after authorization succeeds.

### VI. Confirmation Gates Must Show Concrete Consequences

Human approval is meaningful only when the reviewer sees the exact action, target, arguments, before/after state, risk class, idempotency fingerprint, expiry, and rejection path. Generic consent prompts are not security controls.

### VII. Observations Must Be Structured, Typed, and Safe

Tool outputs must return normalized observation objects rather than raw logs, stack traces, provider blobs, or ambiguous prose. The agent loop should reason from typed statuses, structured data, errors, warnings, and verification hints.

### VIII. Retries, Repairs, Replans, and Escalations Are Different Control Paths

Retries repeat the same payload after transient failure. Repairs create a corrected payload after validation failure. Replans alter the execution path after new state is observed. Escalations transfer authority to a safer actor or policy path. Mixing these paths creates duplicate mutations, runaway loops, and audit confusion.

### IX. Post-Action Verification Completes the Contract

A successful wrapper response does not always prove durable external state. Mutating tools should hand off target state, expected state, idempotency key, and trace metadata to post-action verification. AI-ENG-N governs execution contracts; AI-ENG-O verifies what actually changed.

### X. Tool Contracts Are Release Artifacts

Tool schemas, affordances, wrappers, observation objects, error taxonomies, and approval policies must be versioned, tested, promoted, and rolled back like production APIs. Silent drift at the tool boundary is a production incident waiting for a calendar invite.

## Primary Anchor Bibliography

- Model Context Protocol. (2025). *Model Context Protocol Specification (Revision 2025-11-25)*. https://modelcontextprotocol.io/specification/2025-11-25
- Model Context Protocol. (2025). *Model Context Protocol Security Best Practices and Authorization Guidance*. https://modelcontextprotocol.io/docs/tutorials/security/security_best_practices
- JSON Schema Organization. (2022). *JSON Schema: A Media Type for Describing JSON Documents (Draft 2020-12)*. https://json-schema.org/draft/2020-12/schema
- OpenAPI Initiative. (2024). *OpenAPI Specification v3.1.1*. Linux Foundation. https://spec.openapis.org/oas/v3.1.1.html
- OpenTelemetry. (2026). *Semantic Conventions for Generative AI and Model Context Protocol (MCP)*. Cloud Native Computing Foundation. https://opentelemetry.io/docs/specs/semconv/gen-ai/mcp/
- Dong, Y., Ruan, C. F., Cai, Y., Lai, R., Xu, Z., Zhao, Y., & Chen, T. (2025). *XGrammar: Flexible and Efficient Structured Generation Engine for Large Language Models*. Proceedings of Machine Learning and Systems (MLSys 2025). https://arxiv.org/abs/2411.15100
- Willard, B. T., & Louf, R. (2023). *Efficient Guided Generation for Large Language Models*. arXiv:2307.09702. https://arxiv.org/abs/2307.09702
- Yagubyan, A. (2026). *How Consistent Are LLM Agents? Measuring Behavioral Reproducibility in Multi-Step Tool-Calling Pipelines*. arXiv:2605.28840. https://arxiv.org/abs/2605.28840
- Garcia-Molina, H., & Salem, K. (1987). *Sagas*. Proceedings of the ACM SIGMOD International Conference on Management of Data (SIGMOD '87), 249–259. https://doi.org/10.1145/38713.38742
- Jena, J., & Dalal, S. (2025). *The Idempotency-Key HTTP Header Field* (IETF Internet-Draft `draft-ietf-httpapi-idempotency-key-header`). Internet Engineering Task Force. https://datatracker.ietf.org/doc/draft-ietf-httpapi-idempotency-key-header/
- Leach, B. (2017). *Designing Robust and Predictable APIs with Idempotency*. Stripe Engineering. https://stripe.com/blog/idempotency
- OpenAI. (2025). *Structured Model Outputs Developer Guide*. https://developers.openai.com/api/docs/guides/structured-outputs
- Microsoft Azure Architecture Center. (2025). *Saga Design Pattern*. Microsoft Learn. https://learn.microsoft.com/en-us/azure/architecture/patterns/saga
- Amazon Web Services. (2025). *Saga Patterns*. AWS Prescriptive Guidance. https://docs.aws.amazon.com/prescriptive-guidance/latest/cloud-design-patterns/saga.html

---

# AI-ENG-O — Action Verification - Planning, Execution, Observation & Recovery

The integration of generative artificial intelligence models into distributed computing environments introduces a significant architectural mismatch: the interface between probabilistic, non-deterministic decision engines and rigid, deterministic state machines. In agentic workflows, this mismatch manifests as a systemic vulnerability at the point of action execution. Historically, distributed systems have relied on transport-level or database-level execution acknowledgments (such as an HTTP 200 OK or a write-ahead log commit) as proof of successful state mutation. However, in high-dimensional agentic architectures, an action cannot be deemed complete when the model asserts its completion, or even when the invoking tool returns a successful execution response.  
**An action is not complete when the model says it is complete, or even when the tool returns success. An action is complete only when the system verifies the resulting state against the intended outcome and reconciles any discrepancy.**  
Action verification functions as the central truth-management layer of tool-using AI architectures. It bridges the gap between what an agent believes it has accomplished and what has actually changed within authoritative systems. The fundamental question is not "Did the tool return a success response?" but "Did the intended state change actually occur, in the correct system, to the correct object, under the correct tenant and permission scope, with the expected side effects, no hidden duplicates, no unresolved partial failures, and an auditable recovery path if anything diverged?". Without this verification layer, probabilistic agents operate on ungrounded assumptions, leading to cascade failures, duplicate mutations, or silent data corruptions. This report establishes the architectural specification for verifying planning, execution, observation, and recovery in enterprise-grade agentic environments.

## Canon Placement and Continuity

This report closes **Volume 5: Agentic Systems and Tool-Using Architectures**, whose primary concern is how static generative models are transformed into autonomous actors, and how to make those actions bounded, contract-governed, verified, and recoverable.  
To maintain structural durability within the *AI Engineering Systems Canon*, this report establishes precise interfaces and clear boundaries with preceding and succeeding modules:

* **AI-ENG-M (Agentic Orchestration)** owns the decision-making loop. It determines whether the agent should plan, call a tool, continue, stop, or escalate based on the current context. It manages loop budgets and records raw execution traces.  
* **AI-ENG-N (Tool Contracts)** owns the execution gateway. It determines whether a proposed tool call is syntactically valid, authorized, safe, and idempotent prior to execution. It manages deterministic wrappers, validation schemas, and structural output contracts.  
* **AI-ENG-O (Action Verification)** owns the post-action truth. It determines what actually occurred after execution, whether the agent’s task state can be updated, whether the user can be notified of completion, and the exact recovery path that must execute if reality diverges from the model’s belief.

```text
  +---------------------------------------------------------------------------------+  
  |                            Volume 5 Architectural Boundaries                    |  
  +---------------------------------------------------------------------------------+  
  |  AI-ENG-M: Agentic Orchestration                                                |  
  |  - Decision-making loop                                                         | 
  |  - Plan generation and sub-goal management                                      |  
  |  - Autonomy boundaries and loop budgets                                         |  
  +---------------------------------------------------------------------------------+  
                                         |  
                                         v  
  +---------------------------------------------------------------------------------+  
  |  AI-ENG-N: Tool Contracts                                                       |  
  |  - Parameter validation and deterministic wrappers                              |  
  |  - Security mapping and credentials injection                                   |  
  |  - Idempotency key generation and confirmation gates                            |  
  +---------------------------------------------------------------------------------+  
                                         |  
                                         v  
  +---------------------------------------------------------------------------------+  
  |  AI-ENG-O: Action Verification (Truth-Management Layer)                         |  
  |  - Post-execution state verification and readbacks                              |  
  |  - Discrepancy classification and state reconciliation                          |  
  |  - Rollback, compensation sagas, and forward recovery                           |  
  +---------------------------------------------------------------------------------+
```

Furthermore, this report inherits and extends doctrines from across the broader canon:

* **AI-ENG-B (Context Tenure and State Governance):** Reconciled system states are bound to specific context life spans and strict tenant security scopes to prevent data leakage during multi-turn verification loops.  
* **AI-ENG-C (Cost Attribution and System Margin):** Post-action verification queries and polling loops consume model tokens and API quotas, requiring dedicated margin allocations to protect system throughput.  
* **AI-ENG-I (Release Manifest, Regression Control, and Replay):** Verification strategies, polling rules, and recovery workflows are treated as version-controlled artifacts, validated via replayable execution histories to prevent behavioral regressions.  
* **AI-ENG-L (Serving Observability and Operational Fallback):** Degraded verification states (such as an unreachable database replica) map directly to defined fallback pathways to maintain agent availability without sacrificing correctness.

## Conceptual Glossary

To establish a uniform vocabulary for platform architects, agent engineers, and site reliability engineers (SREs), the fundamental terms of action verification are defined below.

| Term | Technical Definition | Operational Implication |
| :---- | :---- | :---- |
| **Action Verification** | The post-execution discipline that confirms whether a tool mutation produced the correct physical state change. | Prevents the agent from updating its task state or claiming success until state changes are proven. |
| **Intended State** | The desired final state of the target system, derived from the user goal or planning parameters. | Serves as the reference baseline against which actual observations are evaluated. |
| **Requested State** | The specific payload values generated by the model and validated by deterministic tool wrappers. | Represents the operational translation of intent into formal API parameters. |
| **Observed State** | The initial data returned within the tool execution payload or Model Context Protocol (MCP) observation object. | Treated as unverified evidence; cannot modify the believed task state. |
| **Authoritative State** | The ground-truth state retrieved directly from the primary source of record, bypassing replicas and caches. | The final baseline used to confirm execution success. |
| **Believed Task State** | The internal state representation maintained in the agent's orchestrator memory or context window. | Read-only; updated only after authoritative state reconciliation is complete. |
| **Hallucinated Success** | An execution failure where an agent treats an incomplete, failed, or simulated action as fully completed. | Corrupts subsequent planning, audit logs, and user-facing status reports. |
| **Assumed Completion** | A design flaw where an orchestrator treats a successful request dispatch as proof of a committed mutation. | Leads to cascading failures when downstream steps depend on uncommitted state. |
| **Observation Object** | A normalized schema returning execution outputs, isolating the model from raw stack traces. | Simplifies syntax handling but still requires verification appropriate to its action class. |
| **Reconciliation** | The algorithmic evaluation of the verified actual state against the intended state to resolve discrepancies. | Determines whether the action succeeded, failed, or requires recovery. |
| **Read-After-Write Check** | An active query issued to confirm a mutation, designed to bypass replication lag. | Prevents stale reads from causing false-negative verification errors. |
| **Partial Failure** | A state where a multi-step or asynchronous action completes only a subset of its intended mutations. | Must be represented explicitly rather than being flattened into a binary success or failure. |
| **Rollback** | An operation that restores a system to its prior state within a single transactional boundary. | Preferred when available; aborts the active database transaction or restores a local file. |
| **Compensation** | An independent, idempotent transaction that logically reverses the visible effects of a committed transaction. | Used in distributed sagas when atomic rollbacks are technically impossible. |
| **Forward Recovery** | An SRE pattern that continues execution from a partial failure state toward the target goal. | Used when mutations are irreversible or when completing the remaining steps is preferred. |
| **Action Ledger** | An audit-grade, append-only log recording every phase of action execution, verification, and recovery. | Used for compliance, security forensics, and agent regression testing. |
| **Verification Depth** | The level of verification checks required for an action, scaling with its side-effect class. | Balances system latency against operational and security risks. |
| **Recovery Policy** | A deterministic set of rules mapping specific state discrepancies directly to defined recovery actions. | Eliminates unsupervised language model decision-making during failure recovery. |

## The Core Doctrine of Post-Execution Truth

The architectural foundation of action verification is post-execution truth management. Agentic systems must distinguish between what was planned, what was proposed, what was validated, what was attempted, what was observed, what was verified, what was reconciled, and what may safely be reported.

The lifecycle is:

```text
+--------------------------------------------------------------------------------
| POST-EXECUTION TRUTH LIFECYCLE
+--------------------------------------------------------------------------------
|
| [ Planned ]
|      |
|      v
| [ Proposed ]
|      |
|      v
| [ Validated ]
|      |
|      v
| [ Executed / Attempted ]
|      |
|      v
| [ Observed ]
|      |
|      v
| [ Verified ]
|      |
|      v
| [ Reconciled ]
|      |
|      v
| [ Reported ]
|
+--------------------------------------------------------------------------------
| Rule:
|   User-facing success may not outrun reconciliation.
|   Agent task state may not outrun verification.
|   Model belief may not outrun authoritative state.
+--------------------------------------------------------------------------------
```

### Why Every Transition Matters

| Transition | Failure Risk | Verification Requirement |
| :--- | :--- | :--- |
| **Planned -> Proposed** | The plan may be stale, underspecified, unauthorized, or semantically wrong. | Proposal must be derived from current task state and active autonomy boundary. |
| **Proposed -> Validated** | Model-generated arguments may be malformed, missing fields, unauthorized, or unsafe. | Tool contract validation must check syntax, schema, semantics, permissions, policy, budget, and confirmation state. |
| **Validated -> Executed** | A valid request can still fail due to timeouts, locks, dependency outages, rate limits, or worker crashes. | Execution attempt must be logged with idempotency key, trace ID, timeout policy, and wrapper version. |
| **Executed -> Observed** | A tool may return success, partial success, timeout, accepted, pending, or ambiguous result. | Observation must be normalized into a typed object and treated as evidence, not truth. |
| **Observed -> Verified** | The observation may not reflect durable authoritative state. | Verification must query the correct source of record or approved verification endpoint. |
| **Verified -> Reconciled** | Verified state may differ from intended outcome, requested payload, tenant scope, or side-effect expectations. | Reconciliation must evaluate predicates over authoritative state and classify discrepancies. |
| **Reconciled -> Reported** | User-facing status may falsely claim completion, or the agent may continue from a false belief. | Reporting and next-step planning must be grounded only in reconciled state. |

### Observations Are Evidence, Not Reality

Tool observations are structured evidence. They are not automatically authoritative truth.

For example:

* An email service may return `accepted`, but delivery may later bounce, quarantine, or fail.
* A payment processor may return `authorized`, but capture or settlement may remain pending.
* A deployment tool may return a rollout ID, but the rollout may later fail health checks.
* A database wrapper may return success, but a later verification query may reveal a version conflict, trigger failure, or wrong tenant boundary.
* A queue publisher may return accepted, but the downstream consumer may fail or dead-letter the message.

The orchestrator must therefore treat every observation as an intermediate state until verification determines what actually happened.

```text
ObservationObject.status = evidence
AuthoritativeReadback = verification source
ReconciliationResult = task-state update authority
```

### Reporting Invariant

A system may report:

| Verification State | Allowed User-Facing Status |
| :--- | :--- |
| **No execution attempt** | “The action has not been executed.” |
| **Execution attempted, no observation** | “The action was attempted; result is unknown.” |
| **Observation received, not verified** | “The action response was received; verification is pending.” |
| **Verified but not reconciled** | “The system verified current state; reconciliation is in progress.” |
| **Reconciled success** | “The action completed successfully.” |
| **Reconciled partial success** | “The action partially completed; these parts remain unresolved.” |
| **Reconciled failure** | “The action failed; no verified completion occurred.” |
| **Unknown / unverifiable** | “The final state is unknown and requires review.” |

The model must never convert an accepted, pending, timeout, or unverified observation into a completed user-facing success statement.

## Hallucinated Success and Assumed Completion

Hallucinated success is the central execution pathology of tool-using agentic systems. It occurs when a model, orchestrator, wrapper, or user-facing interface treats an intended, attempted, pending, failed, partial, or unverifiable action as successfully completed.

This failure does not always originate in model text generation. It is often an architectural failure: the system failed to separate execution from verification.

| Pattern Code | Pathology | Root Cause | Programmatic Mitigation |
| :--- | :--- | :--- | :--- |
| **HS-01** | **Phantom Execution** | The model claims a tool ran when no physical invocation occurred. | Require orchestrator-owned tool traces for every claimed action. |
| **HS-02** | **Validation Error Collapse** | A validation failure is summarized as a completed action. | Validation failure blocks execution and returns a typed error state. |
| **HS-03** | **Accepted-as-Completed** | An asynchronous `accepted` or `queued` status is treated as final. | Require polling, webhook, readback, or verification endpoint before completion. |
| **HS-04** | **Flattened Partial Success** | A multi-step action succeeds in one subsystem and fails in another, but is reported as complete. | Represent sub-action statuses explicitly and reconcile each required side effect. |
| **HS-05** | **Timeout Blindspot** | A timeout is assumed to mean failure or success without checking durable state. | Use idempotency keys and verification readback before retrying or reporting. |
| **HS-06** | **Uncontrolled Retry Mutation** | Retrying a mutating action creates duplicate side effects. | Enforce idempotency keys, duplicate detection, and payload-hash binding. |
| **HS-07** | **Stale-Replica Confirmation** | Verification reads from a lagging replica and confirms old state. | Use writer/primary reads, commit tokens, LSN checks, or consistency-bound read APIs. |
| **HS-08** | **Stale-Cache Read** | Verification hits an uninvalidated cache and sees pre-action state. | Bypass or invalidate caches during post-action verification. |
| **HS-09** | **Premature Propagation Success** | A tool returns success before downstream propagation completes. | Track pending states and poll until terminal authoritative state is reached. |
| **HS-10** | **Error Summarization Collapse** | A model interprets raw error text as successful completion. | Normalize tool errors into typed observation objects with explicit success flags. |
| **HS-11** | **Outrun Status Reporting** | The UI or agent reports completion before reconciliation finishes. | Lock user-facing success until the action ledger records reconciled success. |
| **HS-12** | **Wrong Target Success** | The action succeeds on the wrong account, tenant, file, region, or resource. | Verify target identity, tenant ID, resource ID, and permission scope during reconciliation. |
| **HS-13** | **Compensation Blindspot** | A compensating action is assumed to have reversed an earlier mutation without verification. | Verify compensation results and record compensated terminal state. |
| **HS-14** | **Unknown State Flattening** | An unverifiable or ambiguous result is collapsed into success or failure. | Preserve `UNKNOWN` / `UNVERIFIABLE` states and route to review or reconciliation. |

From an operational standpoint, hallucinated success corrupts the agent's belief state. Once an agent proceeds from false success, subsequent plans can compound the error: sending follow-up messages, making duplicate charges, skipping required remediation, or writing poisoned memory.

### Completion Rule

```text
A model statement is not completion.
A dispatch attempt is not completion.
An HTTP success code is not completion.
An accepted queue message is not completion.
A normalized observation is not completion.

Completion occurs only when authoritative state satisfies the required
verification predicates and the reconciled result is committed to task state.
```

## State Reconciliation Model

The State Reconciliation Model compares the intended outcome, requested operation, observed response, authoritative state, and believed task state. Its purpose is not to demand raw object equality. Real systems add IDs, timestamps, status transitions, derived fields, audit metadata, version numbers, provider-specific fields, and asynchronous states.

Therefore, action verification should evaluate **predicates over authoritative state**, not simplistic equality between intended state and full system state.

```text
+--------------------------------------------------------------------------------
| STATE RECONCILIATION MODEL
+--------------------------------------------------------------------------------
|
| [ Intended Outcome ]
|   user goal, plan target, expected business result
|        |
|        v
| [ Requested Operation ]
|   validated tool payload, target resource, tenant scope, idempotency key
|        |
|        v
| [ Observed Response ]
|   normalized tool observation: success, accepted, pending, error, timeout
|        |
|        v
| [ Authoritative State ]
|   source-of-record readback, ledger query, delivery status, deployment health
|        |
|        v
| [ Reconciliation Result ]
|   success, partial, mismatch, pending, duplicate, compensated, unknown
|        |
|        v
| [ Believed Task State ]
|   updated only from reconciliation result
|
+--------------------------------------------------------------------------------
| Rule:
|   Authoritative state is evaluated against verification predicates.
|   Believed task state is updated only after reconciliation.
+--------------------------------------------------------------------------------
```

Let:

| Symbol | Meaning |
| :--- | :--- |
| `SI` | Intended outcome. |
| `SR` | Requested operation. |
| `SO` | Observed tool response. |
| `SA` | Authoritative state. |
| `P` | Verification predicate set. |
| `SB` | Believed task state. |
| `RR` | Reconciliation result. |

A successful reconciliation is:

```text
RR = SUCCESS if all p in P evaluate true over SA, SR, SI, and scope metadata.
```

Examples of verification predicates:

```text
SA.resource_id == SR.resource_id
SA.tenant_id == SR.tenant_id
SA.status in allowed_terminal_success_states
SA.amount == SR.amount
SA.currency == SR.currency
SA.version > pre_action_version
SA.actor_id == expected_actor_or_service
SA.idempotency_key == SR.idempotency_key
SA.created_at >= action_execution_time
SA.audit_log contains trace_id
```

### State Layers

| State Layer | Source | Trust Level | Reconciliation Role |
| :--- | :--- | :--- | :--- |
| **Intended Outcome (`SI`)** | User goal, orchestrator plan, acceptance criteria. | Goal authority. | Defines what must become true. |
| **Requested Operation (`SR`)** | Validated tool payload. | Execution proposal authority. | Defines what was actually asked of the tool. |
| **Observed Response (`SO`)** | Tool response or observation object. | Evidence, not truth. | Triggers verification and provides hints. |
| **Authoritative State (`SA`)** | Source-of-record, primary ledger, provider verification endpoint, signed audit record. | Verification authority. | Determines what actually happened. |
| **Believed Task State (`SB`)** | Orchestrator state / agent memory. | Derived state. | May update only from reconciliation result. |

### Observation Trust Ladder

```text
+--------------------------------------------------------------------------------
| OBSERVATION TRUST LADDER
+--------------------------------------------------------------------------------
|
| Level 0: Raw Tool Output
|   stdout, stack traces, provider blobs, raw API errors
|   Status: unsafe for direct model reasoning
|
| Level 1: Normalized Observation
|   typed status, structured errors, trace ID, result payload
|   Status: safe evidence, not verified truth
|
| Level 2: Verified Observation
|   independent readback confirms that an event or resource exists
|   Status: execution likely occurred
|
| Level 3: Reconciled State
|   authoritative state satisfies required predicates
|   Status: safe to update task state
|
| Level 4: Audit-Confirmed State
|   reconciled state is bound to append-only ledger, approval records,
|   idempotency record, policy version, and trace evidence
|   Status: safe for regulated reporting and replay
|
+--------------------------------------------------------------------------------
```

### Discrepancy Classification Model

When authoritative state does not satisfy the predicate set, the reconciliation engine classifies the discrepancy.

| Discrepancy | Definition | Typical Recovery |
| :--- | :--- | :--- |
| **No-Op Success** | Target was already in desired state before the action. | Mark idempotent success if permitted; record no-op. |
| **No-Op Failure** | Requested mutation produced no state change when change was required. | Refresh state, retry if safe, or escalate. |
| **Value Mismatch** | Target changed but fields do not match required predicates. | Repair, compensate, or manual review. |
| **Stale State** | Target version changed between planning and execution. | Refresh and replan. |
| **Partial Application** | Some but not all required sub-actions succeeded. | Compensate, forward recover, or escalate. |
| **Duplicate Side Effect** | More than one side effect exists for one logical operation. | Freeze, reconcile ledger, compensate if possible. |
| **Wrong Target Modified** | Action affected wrong resource, tenant, region, user, or account. | Freeze and trigger security/incident response. |
| **Target Missing** | Resource does not exist or was deleted concurrently. | Replan or fail with missing-target state. |
| **Propagation Delay** | Authoritative commit exists but dependent systems lag. | Keep pending and retry verification. |
| **Unverifiable State** | Target system exposes no reliable verification path. | Hold, escalate, or require human attestation. |
| **Compensation Required** | Committed state must be reversed logically. | Execute compensation tool and verify compensation. |
| **Unknown State** | System cannot determine whether action succeeded. | Preserve unknown state and block duplicate mutation until resolved. |

## Verification Depth by Side-Effect Class

Verification depth should scale with side-effect class, data sensitivity, reversibility, cost, and user impact. Low-risk actions should not require heavyweight reconciliation. Critical mutations should never rely on a single transport success response.

| Side-Effect Class | Required Post-Action Check | Authoritative Verification Source | Fallback Behavior | Latency Tolerance | Human-Review Trigger |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Read-Only Observation** | Confirm request parameters, tenant scope, source identity, and response integrity. | Approved source endpoint, signed response, or permission-scoped read path. | Retry read, use alternate approved source, or return unavailable. | Low, usually synchronous. | Trigger if sensitive data boundary, tenant mismatch, or policy violation is detected. |
| **Ephemeral Write** | Verify sandbox path, file existence, size/hash, and no escape from sandbox. | Sandboxed filesystem monitor or workspace manifest. | Roll back local artifact or mark workspace dirty. | Low, synchronous. | Trigger on sandbox escape, unauthorized path, or destructive operation. |
| **Low-Risk Internal Write** | Read after write from source of record; verify row/object ID, tenant ID, version, actor, and changed fields. | Primary/writer database, authoritative service API, or strongly consistent read endpoint. | Retry verification; do not fall back to stale replica for final success. | Low to moderate. | Trigger after repeated verification mismatch or wrong-tenant detection. |
| **Medium-Risk Operational Write** | Verify before/after diff, workflow status, audit actor, and downstream queue state if applicable. | Application service API, primary database, workflow engine, or event ledger. | Keep pending, retry, compensate, or escalate based on discrepancy. | Moderate. | Trigger on partial success, stale state, or repeated mismatch. |
| **High-Risk External Write** | Verify provider transaction ID, delivery status, recipient/target, amount, idempotency key, and externally visible state. | Third-party ledger, provider verification API, gateway ledger, delivery status endpoint. | Hold pending; do not report success until verified. | Moderate to asynchronous. | Trigger on decline, mismatch, duplicate, unreachable provider, or verification timeout. |
| **Critical Mutation** | Multi-source reconciliation, approval verification, policy version check, audit ledger entry, and post-action verification. | Immutable ledger, security audit trail, consensus system, production controller, or regulated system of record. | Fail closed, hold, freeze affected resources, and require operator review. | Often asynchronous. | Always review before commit or immediately after if emergency break-glass policy was used. |

### Verification Depth Rules

```text
Read-only does not mean no-risk.
Low-risk write does not mean stale replica success.
External write does not mean provider-accepted success.
Critical mutation does not mean "retry and hope."
```

Verification strategy must be defined in the tool contract and recorded in the action ledger. If a tool has no verification path, the system must treat its result as unverifiable and constrain what the agent may claim or do next.

## Post-Action Check Pattern Library

Post-action verification patterns vary by target system. Each pattern defines how the system verifies that the intended result occurred in the correct resource, tenant, region, and authority scope.

### 1. Databases

* **Validation Action:** Issue a read-after-write query against the writer, primary, or strongly consistent read endpoint. When available, use commit tokens, row versions, transaction IDs, or Log Sequence Numbers (LSNs) to avoid stale read ambiguity.
* **Verification Parameters:** Confirm target row exists, tenant ID matches, actor/service ID matches, row version advanced, changed fields satisfy predicates, and audit log contains the trace ID.
* **Failure Indicator:** Missing row, stale version, wrong tenant, mismatched field values, lock timeout, or verification read that cannot guarantee freshness.

### 2. Filesystems

* **Validation Action:** Normalize and resolve the target path, then verify that the resolved path remains inside the allowed sandbox root.
* **Verification Parameters:** Confirm file exists, path is allowlisted, file size matches expected bytes, file hash matches payload, permissions are correct, and no symlink/path traversal escape occurred.
* **Failure Indicator:** Resolved path escapes sandbox, file missing, hash mismatch, unauthorized extension, unexpected permission mode, or destructive operation outside policy.

### 3. Email Services

* **Validation Action:** Query provider status using returned message ID, gateway ID, or idempotency key.
* **Verification Parameters:** Confirm recipient, sender, subject/body hash when appropriate, queued/sent/delivered status, bounce status, suppression-list status, and DKIM/DMARC alignment where available.
* **Failure Indicator:** Bounce, rejection, quarantine, suppression, wrong recipient, duplicate send, or delivery state unknown beyond SLA.

### 4. Calendar Systems

* **Validation Action:** Read the created or updated event by event ID from the authoritative calendar API.
* **Verification Parameters:** Confirm organizer, calendar ID, timezone, start/end time, attendees, recurrence, conferencing link, reminders, and event status.
* **Failure Indicator:** Missing event, wrong timezone, duplicate event, attendee invite failure, permission mismatch, or conflicting booking policy.

### 5. Payments and Refunds

* **Validation Action:** Query payment processor, internal ledger, and idempotency record.
* **Verification Parameters:** Confirm transaction ID, idempotency key, amount, currency, account, status, authorization/capture/refund state, and ledger entry.
* **Failure Indicator:** Decline, duplicate charge, amount mismatch, pending beyond SLA, settlement failure, refund mismatch, or provider/local ledger divergence.

### 6. CRM and Ticketing

* **Validation Action:** Fetch updated record and change history from authoritative CRM/ticketing API.
* **Verification Parameters:** Confirm object ID, tenant/account, field changes, assignee, status, comments, actor ID, workflow ID, and timestamp.
* **Failure Indicator:** Missing field update, wrong assignee, duplicate ticket, record lock, stale state, or missing change-history entry.

### 7. Deployment Pipelines

* **Validation Action:** Query deployment orchestrator, rollout controller, health checks, and error-budget monitor.
* **Verification Parameters:** Confirm artifact SHA, environment, region, rollout stage, health checks, replica readiness, error rate, rollback status, and approval ID.
* **Failure Indicator:** Crash loop, failed readiness, rollback triggered, wrong SHA, partial-region rollout, error-budget burn, or missing deployment approval.

### 8. Procurement Systems

* **Validation Action:** Query procurement register, approval workflow, vendor catalog, and budget ledger.
* **Verification Parameters:** Confirm PO ID, vendor, SKU, amount, currency, approval state, budget allocation, contract terms, and requester authority.
* **Failure Indicator:** Unauthorized vendor/SKU, price mismatch, budget breach, approval missing, duplicate PO, or rejected purchase.

### 9. Browser and Web Automations

* **Validation Action:** Inspect page state after action using selectors, URL assertions, downloaded artifacts, and server-side confirmation when possible.
* **Verification Parameters:** Confirm success page, stable URL, expected DOM element, submitted values, downloaded file hash, and absence of error banner.
* **Failure Indicator:** Selector timeout, CAPTCHA, navigation mismatch, form validation failure, wrong account context, or file hash mismatch.

### 10. Security and Infrastructure

* **Validation Action:** Query IAM, directory, policy engine, audit logs, and live token assertions.
* **Verification Parameters:** Confirm target principal, granted/removed scopes, policy diff, approval ID, actor ID, audit entry, and absence of overbroad wildcard permissions.
* **Failure Indicator:** Privilege escalation, wrong principal, missing audit event, wildcard policy, stale token, or policy mismatch.

### 11. Queue and Event Systems

* **Validation Action:** Confirm message publication, consumer acknowledgement, dead-letter status, and downstream state transition.
* **Verification Parameters:** Confirm topic/queue, message ID, idempotency key, consumer group, processing status, and resulting state.
* **Failure Indicator:** Message stuck, duplicate event, dead-letter, consumer failure, out-of-order processing, or missing downstream mutation.

### 12. Vector Indexing and Search

* **Validation Action:** Query index metadata and perform retrieval test using stable document ID or checksum.
* **Verification Parameters:** Confirm document ID, embedding version, index version, corpus snapshot, permission scope, and retrieval eligibility.
* **Failure Indicator:** Document missing, wrong embedding version, stale index, permission leakage, or retrieval mismatch.

Verification should be specific enough that a downstream auditor can answer: what was changed, where, by whom, under which authority, and how the system proved it.

## Partial Failure Handling Model

Distributed actions rarely fit a simple success/failure binary. A robust agentic architecture must represent intermediate, partial, pending, unknown, compensated, and review-required states explicitly.

### Action State Machine

```text
+--------------------------------------------------------------------------------
| ACTION VERIFICATION STATE MACHINE
+--------------------------------------------------------------------------------
|
| [ Proposed ]
|      |
|      v
| [ Validated ]
|      |
|      v
| [ Executing ]
|      |
|      +--> transport/tool failure before side effect -----> [ Failed ]
|      |
|      +--> accepted but not terminal ----------------------> [ Accepted ]
|      |                                                       |
|      |                                                       v
|      |                                                  [ Pending ]
|      |                                                       |
|      |                                      +----------------+----------------+
|      |                                      |                                 |
|      |                                      v                                 v
|      |                                [ Committed ]                 [ Verification Timeout ]
|      |                                      |                                 |
|      |                                      v                                 v
|      |                              [ Reconciled Success ]           [ Unknown / Review Required ]
|      |
|      +--> authoritative mismatch -------------------------> [ Reconciliation Failed ]
|      |                                                       |
|      |                         +-----------------------------+-----------------------------+
|      |                         |                                                           |
|      |                         v                                                           v
|      |                 [ Compensating ]                                             [ Forward Recovery ]
|      |                         |                                                           |
|      |              +----------+----------+                                     +----------+----------+
|      |              |                     |                                     |                     |
|      |              v                     v                                     v                     v
|      |       [ Compensated ]      [ Compensation Failed ]              [ Reconciled Success ]   [ Review Required ]
|      |
|      +--> multi-step partial commit -----------------------> [ Partially Committed ]
|                                                              |
|                                      +-----------------------+-----------------------+
|                                      |                                               |
|                                      v                                               v
|                                [ Compensating ]                              [ Forward Recovery ]
|
| Terminal states:
|   Reconciled Success
|   Failed
|   Compensated
|   Rolled Back
|   Review Required
|   Abandoned
|
+--------------------------------------------------------------------------------
```

### Technical System States and Transitions

| State | Meaning | Allowed Transitions |
| :--- | :--- | :--- |
| **Proposed** | Model or planner generated an action proposal. | Validated, Failed. |
| **Validated** | Tool contract checks passed. | Executing, Failed, Review Required. |
| **Executing** | Tool call is in flight. | Accepted, Pending, Committed, Failed, Unknown. |
| **Accepted** | Target accepted request but has not completed processing. | Pending, Failed, Unknown. |
| **Pending** | Verification is polling, waiting for webhook, or awaiting eventual consistency. | Committed, Verification Timeout, Failed, Unknown. |
| **Committed** | A side effect appears to have committed in authoritative system. | Reconciled Success, Reconciliation Failed, Partially Committed. |
| **Partially Committed** | Some required sub-actions committed and others did not. | Compensating, Forward Recovery, Review Required. |
| **Reconciled Success** | Authoritative state satisfies verification predicates. | Terminal. |
| **Reconciliation Failed** | Authoritative state does not satisfy intended predicates. | Compensating, Forward Recovery, Review Required, Failed. |
| **Failed** | Execution failed before a committed side effect, or failure is terminal. | Terminal unless retry policy re-enters Proposed/Validated. |
| **Verification Timeout** | Verification did not complete within SLA. | Unknown, Review Required, Compensating, Forward Recovery. |
| **Unknown** | System cannot determine whether action committed. | Review Required, Pending, Reconciliation Failed, Reconciled Success. |
| **Compensating** | System is executing a reversing action. | Compensated, Compensation Failed, Review Required. |
| **Compensated** | Compensation verified successfully. | Terminal recovery state. |
| **Compensation Failed** | Reversing action failed or state remains inconsistent. | Review Required. |
| **Forward Recovery** | System is completing remaining steps after partial/pivot state. | Reconciled Success, Review Required, Failed. |
| **Rolled Back** | Local transaction was aborted before external visibility. | Terminal recovery state. |
| **Review Required** | Automated recovery is unsafe or insufficient. | Terminal until human/operator resolves or reopens. |
| **Abandoned** | Workflow stopped with unresolved discrepancy explicitly recorded. | Terminal failure state. |

### Partial Failure Rule

```text
Committed is not Partially Committed.
Partially Committed is not Success.
Accepted is not Committed.
Unknown is not Failure.
Compensated is not the same as Rolled Back.
```

The state machine must preserve these distinctions because each state implies different user messaging, retry permissions, compensation options, and audit obligations.

## Rollback, Compensation, and Forward Recovery

When verification detects a discrepancy, the system must choose a recovery path based on the transaction boundary, side-effect class, reversibility, idempotency posture, and business risk.

```text
+--------------------------------------------------------------------------------
| RECOVERY STRATEGY MODEL
+--------------------------------------------------------------------------------
|
| [ Verification Discrepancy Detected ]
|      |
|      v
| [ Classify Transaction Boundary ]
|      |
|      +--> local atomic transaction open
|      |       |
|      |       v
|      |   [ Rollback ]
|      |       abort transaction | verify no visible side effect | ledger rolled_back
|      |
|      +--> compensable pre-pivot action
|      |       |
|      |       v
|      |   [ Backward Compensation ]
|      |       run compensation actions in reverse order | verify compensated state
|      |
|      +--> pivot committed / irreversible action
|      |       |
|      |       v
|      |   [ Forward Recovery ]
|      |       complete remaining idempotent steps | reconcile final state
|      |
|      +--> unknown or unverifiable high-impact state
|      |       |
|      |       v
|      |   [ Hold and Escalate ]
|      |       freeze workflow | preserve trace | route to operator
|
+--------------------------------------------------------------------------------
```

### Rollback

Rollback is preferred when the system still controls a local transaction boundary. It restores the prior state before intermediate changes become externally visible.

| Property | Rollback Behavior |
| :--- | :--- |
| Scope | Single database transaction, local filesystem transaction, isolated workspace mutation. |
| Visibility | Intermediate state should not be externally visible. |
| Trigger | Validation failure before commit, local write failure, transaction conflict. |
| Verification | Confirm transaction aborted and target state remains unchanged. |
| Terminal State | `ROLLED_BACK`. |

### Compensation

Compensation is used when a committed side effect cannot be rolled back atomically but can be logically reversed through another action.

| Property | Compensation Behavior |
| :--- | :--- |
| Scope | Distributed services, third-party APIs, microservice sagas, external records. |
| Visibility | Original action may have been visible to other systems. |
| Trigger | Partial failure before pivot, wrong value, canceled workflow, failed downstream step. |
| Verification | Confirm compensation action completed and resulting state is consistent. |
| Terminal State | `COMPENSATED` or `COMPENSATION_FAILED`. |

Compensation is not time travel. It creates a new event that reverses or offsets the prior event. Audits must show both.

### Forward Recovery

Forward recovery is used when rollback or compensation is impossible, unsafe, legally inappropriate, or more harmful than completing the workflow.

| Property | Forward Recovery Behavior |
| :--- | :--- |
| Scope | Post-pivot workflows, settlement systems, deployment pipelines, message queues. |
| Visibility | Prior side effect is committed or externally visible. |
| Trigger | Pivot committed, pending settlement, partial post-pivot failure, eventual consistency delay. |
| Verification | Continue idempotent retryable steps until final predicates hold or review is required. |
| Terminal State | `RECONCILED_SUCCESS` or `REVIEW_REQUIRED`. |

### The Pivot Transaction

The pivot transaction is the point of no return in a saga.

```text
[ Compensable Step 1 ]
      |
      v
[ Compensable Step 2 ]
      |
      v
[ Pivot Transaction ]
      |
      v
[ Retryable Step 3 ]
      |
      v
[ Retryable Step 4 ]
      |
      v
[ Reconciled Success ]
```

| Saga Region | Recovery Strategy |
| :--- | :--- |
| **Before pivot** | Backward compensation is usually available. |
| **At pivot** | Approval, idempotency, and verification must be strongest. |
| **After pivot** | Forward recovery is preferred; remaining steps should be retryable and idempotent. |

### Recovery Strategy Matrix

| Recovery Strategy | State Isolation | Timing | Cost Overhead | Transaction Bounds | Best Fit |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Atomic Rollback** | Strong. Intermediate state not visible. | Synchronous. | Low. | Single transaction boundary. | Database transaction, local sandbox write. |
| **Saga Compensation** | Weak. Intermediate state may be visible. | Usually asynchronous. | Medium. | Distributed services and third-party APIs. | Refund, delete uploaded object, reverse workflow update. |
| **Forward Recovery** | Weak but goal-directed. | Asynchronous or retry-driven. | Low to medium. | Eventually consistent systems. | Settlement, deployment rollout, queue delivery. |
| **Manual Review** | Human-contained. | Asynchronous. | High. | Complex or ambiguous transactions. | Unknown state, failed compensation, high-risk mismatch. |
| **Fail-Closed Hold** | Freezes action path. | Immediate hold, asynchronous resolution. | High throughput impact. | Critical financial/security/infrastructure mutations. | Possible tenant leak, duplicate charge, unauthorized access. |
| **Incident Creation** | Operational containment. | After severe or repeated failure. | High. | Production-critical failures. | Compensation failure, wrong-target mutation, systemic verifier outage. |

## Recovery Decision Tables

Recovery decisions must be deterministic. The model may explain a discrepancy, but recovery policy should map discrepancy type, side-effect class, transaction boundary, and operational condition to a predefined action.

| Discrepancy Type | Verification Finding | Active Operational Condition | Target Recovery Action | Technical Rationale |
| :--- | :--- | :--- | :--- | :--- |
| **Observation / Authority Mismatch** | Tool returned success, but authoritative readback shows old state. | Recent write and consistency delay within threshold. | **Retry Verification** | The state may still be propagating; do not report success yet. |
| **Observation / Authority Mismatch** | Tool returned success, but authoritative readback shows old state. | Read may have hit replica, cache, or stale endpoint. | **Force Primary / Strongly Consistent Read** | Verification must use source-of-record or consistency-bound endpoint. |
| **Observation / Authority Mismatch** | Tool returned success, but authoritative state still mismatches after strong read. | Mutation is reversible or compensable. | **Compensate or Roll Back** | The action did not produce required state. |
| **Observation / Authority Mismatch** | Tool returned success, but authoritative state mismatches after strong read. | Mutation is irreversible or high impact. | **Hold and Escalate** | Automated recovery is unsafe. |
| **Verification Timeout** | Polling or readback timed out. | Action is reversible and no pivot committed. | **Compensate and Stop** | Avoid indefinite pending state. |
| **Verification Timeout** | Polling or readback timed out. | Pivot committed or action irreversible. | **Hold and Escalate** | Unknown final state must not be retried blindly. |
| **Pending Timeout** | Execution timed out; idempotency record remains `PENDING`. | Durable idempotency record exists. | **Poll Durable Idempotency Record** | Prevent duplicate mutation while original attempt may still complete. |
| **Pending Timeout** | Execution timed out; no durable idempotency record exists. | Side-effecting operation. | **Freeze and Reconcile Manually** | Duplicate retry could create additional side effects. |
| **Partial Success** | Some sub-actions succeeded; others failed. | Workflow has not passed pivot. | **Backward Compensation** | Revert completed compensable steps. |
| **Partial Success** | Some sub-actions succeeded; others failed. | Workflow has passed pivot. | **Forward Recovery** | Complete remaining idempotent steps to reach consistency. |
| **Stale State Error** | Target version or ETag does not match requested version. | Optimistic locking failed. | **Refresh and Replan** | Another actor modified state; planner must use current state. |
| **Duplicate Side Effect** | More than one transaction exists for one logical operation. | Financial, security, external communication, or critical mutation. | **Freeze and Alert** | Duplicate execution may require incident handling and compensation. |
| **Duplicate Side Effect** | Duplicate found but operation is idempotent no-op. | Resulting state is equivalent and allowed by contract. | **Record Idempotent Replay** | No additional recovery needed, but trace must record duplicate. |
| **Wrong Target Modified** | Resource tenant, user, region, account, or object ID differs from authorized scope. | Any side-effecting action. | **Freeze and Alarm** | Potential security incident or data boundary violation. |
| **Unverifiable Result** | No reliable verification endpoint exists. | Low-risk or read-only operation. | **Report Unverified / Degraded** | Do not claim verified completion. |
| **Unverifiable Result** | No reliable verification endpoint exists. | High-risk write or critical mutation. | **Hold and Escalate** | High-impact actions require independent verification. |
| **Compensation Failure** | Compensation action failed or produced mismatch. | Any externally visible mutation. | **Manual Review / Incident** | State may remain inconsistent. |
| **Provider Outage** | Authoritative provider unavailable. | Action not yet executed. | **Defer or Fail Cleanly** | Avoid executing into unverifiable outage. |
| **Provider Outage** | Authoritative provider unavailable. | Action already executed or pending. | **Hold Pending and Retry Verification** | Avoid duplicate execution; preserve unknown state. |
| **Policy Version Mismatch** | Action was approved under old policy version. | Policy changed before execution. | **Revalidate Approval** | Approval may no longer authorize the action. |
| **Approval Token Mismatch** | Approval token payload hash does not match execution payload. | Any approval-gated action. | **Fail Closed** | Prevent approval replay or payload substitution. |

### Recovery Selection Rule

```text
Prefer rollback when state is local and uncommitted.
Prefer compensation when prior side effects are reversible.
Prefer forward recovery after pivot or irreversible commit.
Prefer hold-and-escalate when state is unknown, high-impact, or security-sensitive.
Never retry a mutating operation blindly.
```

## Action Ledger and Auditability

The Action Ledger is an append-only record of action intent, execution, verification, reconciliation, and recovery. Runtime traces describe service hops and latency. The Action Ledger describes what changed, what was proven, and how the system decided what to do next.

### Action Ledger Entry Schema

```json
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "$id": "https://canon.ai-eng.org/v5/action-ledger-entry.schema.json",
  "title": "ActionLedgerEntry",
  "type": "object",
  "required": [
    "action_id",
    "workflow_run_id",
    "tenant_id",
    "principal_id",
    "tool_contract",
    "policy_context",
    "side_effect_class",
    "intended_outcome",
    "requested_operation",
    "execution",
    "verification",
    "reconciliation",
    "timestamps",
    "trace"
  ],
  "additionalProperties": false,
  "properties": {
    "action_id": {
      "type": "string"
    },
    "workflow_run_id": {
      "type": "string"
    },
    "tenant_id": {
      "type": "string"
    },
    "principal_id": {
      "type": "string"
    },
    "tool_contract": {
      "type": "object",
      "required": [
        "name",
        "version",
        "schema_version",
        "wrapper_version"
      ],
      "additionalProperties": false,
      "properties": {
        "name": {
          "type": "string"
        },
        "version": {
          "type": "string"
        },
        "schema_version": {
          "type": "string"
        },
        "wrapper_version": {
          "type": "string"
        }
      }
    },
    "policy_context": {
      "type": "object",
      "required": [
        "autonomy_boundary_version",
        "approval_policy_version",
        "verification_policy_version",
        "recovery_policy_version"
      ],
      "additionalProperties": false,
      "properties": {
        "autonomy_boundary_version": {
          "type": "string"
        },
        "approval_policy_version": {
          "type": "string"
        },
        "verification_policy_version": {
          "type": "string"
        },
        "recovery_policy_version": {
          "type": "string"
        }
      }
    },
    "side_effect_class": {
      "type": "string",
      "enum": [
        "READ_ONLY",
        "EPHEMERAL_WRITE",
        "LOW_RISK_INTERNAL",
        "MEDIUM_RISK_WRITE",
        "HIGH_RISK_EXTERNAL",
        "CRITICAL_MUTATION"
      ]
    },
    "idempotency": {
      "type": "object",
      "required": [
        "required",
        "key_hash",
        "request_hash",
        "status"
      ],
      "additionalProperties": false,
      "properties": {
        "required": {
          "type": "boolean"
        },
        "key_hash": {
          "type": [
            "string",
            "null"
          ]
        },
        "request_hash": {
          "type": [
            "string",
            "null"
          ]
        },
        "status": {
          "type": [
            "string",
            "null"
          ],
          "enum": [
            "PENDING",
            "COMPLETED",
            "FAILED_RETRYABLE",
            "FAILED_FINAL",
            "COMPENSATED",
            "EXPIRED",
            null
          ]
        }
      }
    },
    "approval": {
      "type": "object",
      "required": [
        "required",
        "approval_id",
        "approver_id",
        "payload_hash",
        "expires_at"
      ],
      "additionalProperties": false,
      "properties": {
        "required": {
          "type": "boolean"
        },
        "approval_id": {
          "type": [
            "string",
            "null"
          ]
        },
        "approver_id": {
          "type": [
            "string",
            "null"
          ]
        },
        "payload_hash": {
          "type": [
            "string",
            "null"
          ]
        },
        "expires_at": {
          "type": [
            "string",
            "null"
          ],
          "format": "date-time"
        }
      }
    },
    "intended_outcome": {
      "type": "object",
      "required": [
        "target_resource",
        "expected_predicates"
      ],
      "additionalProperties": false,
      "properties": {
        "target_resource": {
          "type": "string"
        },
        "expected_predicates": {
          "type": "array",
          "items": {
            "type": "string"
          }
        }
      }
    },
    "requested_operation": {
      "type": "object",
      "required": [
        "validated_payload_hash",
        "target_resource",
        "operation_kind"
      ],
      "additionalProperties": false,
      "properties": {
        "validated_payload_hash": {
          "type": "string"
        },
        "target_resource": {
          "type": "string"
        },
        "operation_kind": {
          "type": "string"
        }
      }
    },
    "execution": {
      "type": "object",
      "required": [
        "status",
        "observation_pointer",
        "attempt_count"
      ],
      "additionalProperties": false,
      "properties": {
        "status": {
          "type": "string",
          "enum": [
            "NOT_EXECUTED",
            "EXECUTING",
            "ACCEPTED",
            "PENDING",
            "COMMITTED",
            "FAILED",
            "UNKNOWN"
          ]
        },
        "observation_pointer": {
          "type": [
            "string",
            "null"
          ]
        },
        "attempt_count": {
          "type": "integer",
          "minimum": 0
        }
      }
    },
    "verification": {
      "type": "object",
      "required": [
        "status",
        "source",
        "query_pointer",
        "verified_state_pointer"
      ],
      "additionalProperties": false,
      "properties": {
        "status": {
          "type": "string",
          "enum": [
            "NOT_REQUIRED",
            "NOT_STARTED",
            "PENDING",
            "VERIFIED",
            "FAILED",
            "TIMEOUT",
            "UNVERIFIABLE"
          ]
        },
        "source": {
          "type": [
            "string",
            "null"
          ]
        },
        "query_pointer": {
          "type": [
            "string",
            "null"
          ]
        },
        "verified_state_pointer": {
          "type": [
            "string",
            "null"
          ]
        }
      }
    },
    "reconciliation": {
      "type": "object",
      "required": [
        "status",
        "discrepancy_class",
        "recovery_decision"
      ],
      "additionalProperties": false,
      "properties": {
        "status": {
          "type": "string",
          "enum": [
            "NOT_STARTED",
            "RECONCILED_SUCCESS",
            "RECONCILED_PARTIAL",
            "RECONCILED_FAILURE",
            "UNKNOWN",
            "COMPENSATED",
            "ROLLED_BACK",
            "REVIEW_REQUIRED"
          ]
        },
        "discrepancy_class": {
          "type": [
            "string",
            "null"
          ]
        },
        "recovery_decision": {
          "type": [
            "string",
            "null"
          ]
        }
      }
    },
    "recovery": {
      "type": "object",
      "required": [
        "recovery_action_id",
        "compensation_action_id",
        "rollback_action_id",
        "incident_id",
        "review_id"
      ],
      "additionalProperties": false,
      "properties": {
        "recovery_action_id": {
          "type": [
            "string",
            "null"
          ]
        },
        "compensation_action_id": {
          "type": [
            "string",
            "null"
          ]
        },
        "rollback_action_id": {
          "type": [
            "string",
            "null"
          ]
        },
        "incident_id": {
          "type": [
            "string",
            "null"
          ]
        },
        "review_id": {
          "type": [
            "string",
            "null"
          ]
        }
      }
    },
    "timestamps": {
      "type": "object",
      "required": [
        "proposed_at",
        "validated_at",
        "executed_at",
        "verified_at",
        "reconciled_at"
      ],
      "additionalProperties": false,
      "properties": {
        "proposed_at": {
          "type": "string",
          "format": "date-time"
        },
        "validated_at": {
          "type": [
            "string",
            "null"
          ],
          "format": "date-time"
        },
        "executed_at": {
          "type": [
            "string",
            "null"
          ],
          "format": "date-time"
        },
        "verified_at": {
          "type": [
            "string",
            "null"
          ],
          "format": "date-time"
        },
        "reconciled_at": {
          "type": [
            "string",
            "null"
          ],
          "format": "date-time"
        }
      }
    },
    "trace": {
      "type": "object",
      "required": [
        "trace_id",
        "parent_span_id",
        "replay_bundle_id"
      ],
      "additionalProperties": false,
      "properties": {
        "trace_id": {
          "type": "string"
        },
        "parent_span_id": {
          "type": [
            "string",
            "null"
          ]
        },
        "replay_bundle_id": {
          "type": [
            "string",
            "null"
          ]
        }
      }
    }
  }
}
```

### Trace versus Ledger

| Artifact | Purpose | Storage Posture | Typical Consumer |
| :--- | :--- | :--- | :--- |
| **Runtime Trace** | Shows service hops, latency, errors, retries, spans, and dependencies. | High-volume telemetry store. | SRE, performance debugging, incident triage. |
| **Action Ledger** | Shows logical action state, verification proof, reconciliation, approval, and recovery. | Append-only or tamper-evident store. | Audit, compliance, replay, incident review, billing, governance. |

A trace answers: “What services did the request pass through?”

An action ledger answers: “What did the system intend to change, what actually changed, who approved it, how was it verified, and what recovery path executed?”

## Tool-Result Grounding and Agent State Updates

To prevent model belief drift, the orchestrator must separate the model's generation context from verified task state. The model may remember that it proposed or attempted an action. It may not treat that action as complete until reconciliation commits the result.

```text
+--------------------------------------------------------------------------------
| TOOL-RESULT GROUNDING MODEL
+--------------------------------------------------------------------------------
|
| [ Model Execution Context ]
|   "I should charge the card."
|      |
|      v
| [ Tool Proposal ]
|   proposed payload, not state truth
|      |
|      v
| [ Deterministic Wrapper ]
|   validates, authorizes, executes, observes
|      |
|      v
| [ Observation Object ]
|   evidence: success, error, accepted, pending, timeout
|      |
|      v
| [ Verification Layer ]
|   source-of-record readback, provider status, ledger query
|      |
|      v
| [ Reconciliation Result ]
|   success, partial, pending, failed, compensated, unknown
|      |
|      v
| [ Structured Task State ]
|   updated only from reconciliation result
|      |
|      v
| [ Next Model Context ]
|   injected with verified state, not raw self-belief
|
+--------------------------------------------------------------------------------
```

### State Update Rules

| Reconciliation Result | Task State Update | Model Context Injection | User-Facing Status |
| :--- | :--- | :--- | :--- |
| **Success** | Commit verified state and terminal success. | “Verified: action completed; authoritative state is...” | Completion may be reported. |
| **Partial Success** | Commit completed sub-actions and unresolved items. | “Partially verified: completed X; unresolved Y.” | Report partial completion with next steps. |
| **Pending** | Record pending state and verification schedule. | “Action accepted; verification pending.” | Do not claim completion. |
| **Failure** | Record failed state and reason. | “Action failed; no verified mutation occurred.” | Report failure or repair path. |
| **Compensated** | Record original action and verified compensation. | “Action was reversed through compensation.” | Report compensated recovery. |
| **Rolled Back** | Record rollback and unchanged target state. | “Transaction rolled back; no durable mutation.” | Report rollback. |
| **Unknown** | Record unknown state and block unsafe continuation. | “Final state unknown; duplicate action prohibited until reconciliation.” | Report pending review or unknown state. |
| **Review Required** | Freeze autonomous continuation. | “Human/operator review required.” | Report review status. |

### Strict Status Reporting Invariant

```text
If verification is pending, report pending.
If state is unknown, report unknown.
If action partially completed, report partial.
If compensation occurred, report compensated.
If success is reconciled, only then report complete.
```

### Planning Adaptation

After each verification result, the next planning step must be grounded in the reconciled task state.

| Verified State | Required Planning Behavior |
| :--- | :--- |
| **Success** | Continue to next dependent step. |
| **Partial** | Decide whether to compensate, forward recover, ask user, or escalate. |
| **Pending** | Poll, wait, subscribe to webhook, or defer. |
| **Failure** | Repair, retry if safe, or terminate. |
| **Unknown** | Do not retry mutating action blindly; reconcile first. |
| **Wrong Target / Tenant Drift** | Freeze and trigger security/incident path. |
| **Compensation Failed** | Escalate to manual recovery. |

The model's context should contain verified state summaries, trace pointers, and unresolved discrepancies. It should not contain raw logs that invite the model to invent a happy ending. The audit department has enough hobbies already.

## Action Verification Observability and Regression Control

Action verification must be observable, measurable, replayable, and regression-tested. A verification layer that silently fails is worse than no verification layer because it creates false confidence.

### Platform Metrics

| Metric | Formula / Measurement | What It Detects |
| :--- | :--- | :--- |
| **Verification Success Rate** | `verified_success_actions / executed_actions` | How often executed actions reconcile successfully. |
| **Verification Failure Rate** | `verification_failed_actions / executed_actions` | Frequency of authoritative-state mismatch. |
| **Verification Latency** | Time from execution observation to verification result. | Slow readbacks, provider lag, polling delay. |
| **Time to Reconcile** | Time from execution attempt to terminal reconciliation state. | End-to-end truth latency. |
| **Read-After-Write Failure Rate** | `read_after_write_failures / write_actions` | Replica lag, cache issues, writer/read routing bugs. |
| **Discrepancy Rate** | `reconciliation_mismatches / verified_actions` | Mismatch between intended/requested and authoritative state. |
| **Stale-State Rate** | `stale_state_conflicts / write_actions` | Optimistic-lock or concurrent update conflict. |
| **Partial Failure Rate** | `partial_actions / executed_actions` | Distributed transaction fragility. |
| **Pending-Too-Long Rate** | `pending_actions_over_sla / pending_actions` | Stuck async workflows or provider delay. |
| **Unknown-State Rate** | `unknown_state_actions / executed_actions` | Verification blind spots and risky uncertainty. |
| **Duplicate Action Rate** | `duplicate_side_effects / mutating_actions` | Idempotency failure or unsafe retry. |
| **Idempotency Recovery Rate** | `idempotency_replays_resolved / duplicate_attempts` | How well duplicate attempts are handled. |
| **Compensation Rate** | `compensations_started / mutating_actions` | Frequency of compensating recovery. |
| **Compensation Success Rate** | `compensations_verified / compensations_started` | Reliability of reverse actions. |
| **Failed Compensation Rate** | `compensation_failures / compensations_started` | Manual recovery and incident risk. |
| **False Success Escape Rate** | `false_success_reports / executed_actions` | Verification bypass reaching user or downstream planner. |
| **Human Escalation Rate** | `review_required_actions / executed_actions` | Manual review load and automation uncertainty. |
| **Action-Ledger Completeness** | `complete_ledger_entries / actions_requiring_ledger` | Auditability and replay coverage. |
| **Verifier Regression Rate** | Increase in mismatch/failure after verifier release. | Bad verification policy, schema drift, or release bug. |

### Trace Linkage and Context Propagation

Every action should link:

```text
model inference span
  -> tool validation span
    -> deterministic wrapper span
      -> tool execution span
        -> verification span
          -> reconciliation span
            -> recovery span, if needed
```

Required trace attributes include:

| Attribute | Purpose |
| :--- | :--- |
| `action.id` | Stable action identifier. |
| `workflow.run_id` | Parent agent run. |
| `tool.name` / `tool.version` | Tool contract identity. |
| `verification.policy_version` | Verification logic version. |
| `recovery.policy_version` | Recovery decision table version. |
| `side_effect_class` | Verification-depth selector. |
| `idempotency.key_hash` | Duplicate-action correlation. |
| `approval.id` | Approval linkage for gated actions. |
| `reconciliation.status` | Terminal or pending reconciliation state. |
| `discrepancy.class` | Mismatch classification. |
| `ledger.entry_id` | Audit ledger pointer. |

### Regression Control and Release Gates

Verification logic is production logic. Changes to predicates, polling rules, source selection, recovery policy, observation schema, or ledger schema can break agent behavior.

Release gates should include:

| Gate | Purpose |
| :--- | :--- |
| **Trace Replay** | Replay historical actions against new verification logic and compare reconciliation outcomes. |
| **Predicate Diff Review** | Show what verification predicates changed and which actions are affected. |
| **Verification Canary** | Roll out verifier changes to a small route or tenant subset first. |
| **Failure Injection** | Simulate stale reads, timeouts, duplicate actions, wrong-tenant results, and partial commits. |
| **Recovery Drill** | Confirm rollback, compensation, forward recovery, and review escalation paths execute. |
| **Ledger Schema Compatibility Check** | Ensure new ledger entries remain replayable and audit-compatible. |
| **False-Success Guard Test** | Verify user-facing completion cannot occur before reconciliation. |
| **Unknown-State Test** | Confirm unknown states block unsafe duplicate mutation. |

### Release Invariant

```text
No verifier release should promote unless historical trace replay,
canary metrics, failure injection, and ledger compatibility checks pass.
```

Action verification is not a passive logging layer. It is the truth-maintenance system that protects the agent from believing its own press release.

## Cross-Canon Handoff Map

The truth-management patterns established in AI-ENG-O provide critical interfaces across the AI Engineering Systems Canon. AI-ENG-O receives proposed and executed actions from orchestration and tool-contract layers, then returns verified, reconciled state to downstream planning, audit, governance, telemetry, evaluation, fallback, and incident systems.

| Target Document | Directed Asset / Metric | Programmatic Consumer | Downstream System Dependency |
| :--- | :--- | :--- | :--- |
| **AI-ENG-M — Agentic Orchestration** | Reconciled task state, pending states, unknown states, terminal action statuses. | Agent loop controller and planner. | Determines whether the agent may continue, retry, compensate, ask user, or terminate. |
| **AI-ENG-N — Tool Contracts** | Verification requirements, post-action hints, idempotency status, observation quality feedback. | Tool wrapper and contract registry. | Improves contract schemas, output objects, idempotency posture, and execution wrappers. |
| **AI-ENG-S — Production Pathologies** | Verification failure rates, discrepancy classes, false-success escapes, stuck pending actions. | Diagnostic monitors and anomaly detection engines. | Detects production pathologies in action execution and recovery. |
| **AI-ENG-T — Permission Boundaries** | Tenant verification tags, wrong-target mutations, permission-scope mismatches. | Security gateways and containment systems. | Enforces tenant boundaries and detects data leaks or unauthorized mutations. |
| **AI-ENG-U — Dependency Risk** | External provider verification latency, outage state, unreachable verification endpoints. | Dependency monitors and availability engines. | Drives fail-closed holds, degraded modes, and backup gateway policy. |
| **AI-ENG-V — Resource Abuse** | Duplicate-action metrics, polling loops, retry pressure, compensation rates. | Cost trackers and abuse-control systems. | Prevents runaway verification loops, duplicate side effects, and denial-of-wallet patterns. |
| **AI-ENG-W — Fallback & Degraded Modes** | Pending, unknown, unverifiable, and dependency-failure states. | Fallback routers and degraded-mode controllers. | Determines whether to degrade, defer, hold, or fail closed. |
| **AI-ENG-X — Transparent Status** | Verified status, partial status, unknown status, compensation status. | User messaging and status interfaces. | Prevents false user-facing success claims. |
| **AI-ENG-Y — Human Review** | Review-required states, high-risk mismatch packets, compensation failures. | Human review queues and approval systems. | Routes unresolved or risky states to human operators. |
| **AI-ENG-Z — Telemetry** | Verification spans, reconciliation status, discrepancy metrics, ledger completeness. | Observability stack and SRE dashboards. | Powers reliability monitoring and action truth dashboards. |
| **AI-ENG-AA — Agent Evaluations** | Trace replay packages, false-success tests, partial-failure scenarios. | Evaluation harnesses and CI/CD tests. | Tests whether agents behave correctly across real action outcomes. |
| **AI-ENG-AB — Audit & Replay** | Action ledger entries, verification evidence, recovery decisions, policy versions. | Replay engines and audit systems. | Reconstructs execution, verification, and recovery decisions. |
| **AI-ENG-AC — Incident Response** | Compensation failure codes, wrong-target mutations, duplicate side effects, unknown high-risk states. | Incident management and paging systems. | Triggers containment, rollback, escalation, and postmortem workflows. |
| **AI-ENG-AD — Governance, Policy, Compliance & Accountability** | Verification policy versions, approval evidence, audit boundaries, accountability records. | Governance, risk, and compliance owners. | Confirms that action truth, approval, recovery, and reporting comply with organizational policy. |
| **AI-ENG-AJ — Reference Architecture** | End-to-end verification lifecycle, state machine, ledger schema, recovery tables. | Systems development toolkits and SDKs. | Provides implementation templates for production agent platforms. |

The durable handoff is this:

```text
AI-ENG-O exports post-action truth:
what actually happened, how it was verified, whether it reconciled,
what recovery path executed, and what the agent may safely believe next.
```

## Durable Architectural Principles

To ensure reliability across tool-using agent implementations, systems must adhere to the following principles.

### I. Decouple Execution from Verification

An execution response is an acknowledgment of an attempt, not proof of completed state change. The system must treat the observed tool response as evidence. Task state remains locked until verification confirms the resulting authoritative state.

### II. Verify Predicates, Not Naive Equality

Authoritative state rarely equals intended state byte-for-byte. Verification should evaluate explicit predicates over resource ID, tenant scope, status, amount, version, actor, idempotency key, audit trail, and business-specific success conditions.

### III. Bypass Lag and Caches During Verification

Verification reads must use source-of-record, writer/primary, strongly consistent, or approved verification endpoints. Stale replicas and caches can produce false failures or false confirmations.

### IV. Represent Intermediate States Explicitly

Accepted, pending, partial, committed, compensated, rolled back, unknown, and review-required states must be represented explicitly. Flattening these states into success or failure corrupts planning and reporting.

### V. Prevent Duplicate Side Effects with Idempotency

Timeouts and retries must not create duplicate mutations. Side-effecting actions require idempotency posture proportional to risk, and unknown mutating states must block blind retries until reconciled.

### VI. Use Deterministic Recovery Policies

Failure recovery must be driven by policy-defined decision tables mapped to discrepancy classes, transaction boundaries, and side-effect classes. The model may assist with explanation, but it should not improvise rollback, compensation, or forward-recovery policy.

### VII. Treat Unknown State as a First-Class State

Unknown is not success. Unknown is not failure. Unknown means the system cannot safely claim completion or repeat the mutation until reconciliation, review, or recovery establishes truth.

### VIII. Ground Model Context in Reconciled State

The model's next planning step must receive verified task state, unresolved discrepancy state, and trace pointers. It must not proceed from historical generation logs or assumed completion.

### IX. Do Not Let User-Facing Status Outrun Truth

A user-facing success message may be emitted only after reconciliation. Pending, partial, compensated, failed, and unknown states must be reported honestly.

### X. Make Verification Replayable and Auditable

Action verification must produce ledger entries, trace spans, policy versions, verification evidence, recovery decisions, and terminal states sufficient for audit, replay, incident response, and regression testing.

### XI. Verification Logic Is Release Logic

Changes to verification predicates, recovery tables, ledger schemas, or polling policies must pass replay, canary, failure-injection, and compatibility gates before production promotion.

The final invariant:

```text
The agent may act only through contracts.
The system may believe only verified state.
The user may be told only reconciled truth.
```

## Primary Anchor Bibliography

- Garcia-Molina, H., & Salem, K. (1987). *Sagas*. Proceedings of the ACM SIGMOD International Conference on Management of Data (SIGMOD '87), 249–259. https://doi.org/10.1145/38713.38742
- Helland, P. (2007). *Life Beyond Distributed Transactions: An Apostate's Opinion*. Proceedings of the 3rd Biennial Conference on Innovative Data Systems Research (CIDR 2007), 132–141.
- Vogels, W. (2009). *Eventually Consistent*. Communications of the ACM, 52(1), 40–44. https://doi.org/10.1145/1435417.1435432
- Terry, D. (2013). *Replicated Data Consistency Explained Through Baseball*. Communications of the ACM, 56(12), 82–89. https://doi.org/10.1145/2500500
- Yao, S., Shinn, N., Razavi, P., & Narasimhan, K. (2025). *τ-bench: A Benchmark for Tool-Agent-User Interaction in Real-World Domains*. International Conference on Learning Representations (ICLR 2025). https://arxiv.org/abs/2406.12045
- Shinn, N., Cassano, F., Gopinath, A., Narasimhan, K., & Yao, S. (2023). *Reflexion: Language Agents with Verbal Reinforcement Learning*. Advances in Neural Information Processing Systems (NeurIPS 2023). https://arxiv.org/abs/2303.11366
- Featonby, M. (2020). *Making Retries Safe with Idempotent APIs*. The Amazon Builders' Library, Amazon Web Services. https://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-apis/
- Brooker, M. (2019). *Timeouts, Retries, and Backoff with Jitter*. The Amazon Builders' Library, Amazon Web Services. https://aws.amazon.com/builders-library/timeouts-retries-and-backoff-with-jitter/
- Leach, B. (2017). *Designing Robust and Predictable APIs with Idempotency*. Stripe Engineering. https://stripe.com/blog/idempotency
- Microsoft Azure Architecture Center. (2025). *Compensating Transaction Pattern*. Microsoft Learn. https://learn.microsoft.com/en-us/azure/architecture/patterns/compensating-transaction
- World Wide Web Consortium (W3C). (2021). *Trace Context Level 1 (W3C Recommendation)*. https://www.w3.org/TR/trace-context-1/

---

> **Volume 6 (P–R) — Multimodal and Interface-Controlling Systems**

# AI-ENG-P — Multimodal Understanding - Documents, Images, Tables, Charts & Video

## I. Doctrinal Foundations: The Evidence-Grounded Paradigm

The structural integrity of a multimodal AI system depends on a fundamental rule:

**Visual, spatial, tabular, and temporal structure is semantic content.**

Documents, images, charts, tables, diagrams, forms, screenshots, and videos are not merely containers for text. Their meaning is carried by coordinates, layout, sequence, grouping, scale, orientation, color, timing, and visual adjacency. Flattening these artifacts into unstructured text destroys evidence.

A multimodal system has not understood an artifact merely because the artifact entered the model context. Understanding requires the system to identify the precise evidence unit supporting a claim and preserve the coordinate chain back to the source.

That evidence unit may be:

* a page region
* a paragraph bounding box
* a table cell plus row and column headers
* a form label-value pair
* a chart axis, legend, tick, and mark
* a visual object bounding box
* a video frame or timestamp interval
* a UI element coordinate
* a multi-page continuation structure
* a suppressed-but-retained header, footer, footnote, caption, or watermark

The evidence-grounded paradigm distinguishes several operations that are often blurred together:

| Operation | Meaning | Failure if Conflated |
| :--- | :--- | :--- |
| **Ingest** | Load the artifact and identify its media type. | The system may possess the file but understand nothing about its structure. |
| **Route** | Select the correct processing path by modality and quality. | Text-native documents may be over-processed; visual documents may be under-processed. |
| **Parse** | Extract text, layout, visual objects, tables, charts, or temporal events. | Structure may collapse into misleading text. |
| **Localize** | Identify coordinates of relevant evidence. | The answer may cite a document but not the supporting region. |
| **Inspect** | Verify the crop, page, frame, or region is adequate for the task. | Tiny text, missing headers, or cropped footnotes may produce false certainty. |
| **Extract** | Convert evidence into structured data. | A number may be separated from its units, headers, or footnotes. |
| **Verify** | Check that the extracted data supports the claim. | A plausible summary may outrun the visual evidence. |
| **Cite** | Return source coordinates and provenance. | The result becomes unauditable. |
| **Replay** | Preserve enough artifacts to reproduce the claim. | Regression testing and incident review become impossible. |

Plausible text is not visual grounding. A system that describes a chart without reading the axes, summarizes a table without binding headers, or answers from a video without locating the relevant event is producing ungrounded synthesis.

This report extends prior canon doctrines into multimodal evidence systems:

| Prior Canon Module | Multimodal Extension |
| :--- | :--- |
| **AI-ENG-B — Context Tenure and State Governance** | Visual artifacts, page crops, frame selections, and coordinate maps require lifespan, versioning, and authority boundaries. |
| **AI-ENG-D — Corpus Engineering and Source Authority** | Multimodal sources require provenance, file hashes, rendering versions, parser versions, and media-quality metadata. |
| **AI-ENG-E — Retrieval Pipelines** | Retrieval must select modality-appropriate evidence packets rather than flattening all evidence into text chunks. |
| **AI-ENG-L — Serving Architecture** | Multimodal rendering, OCR, visual retrieval, and video sampling create distinct latency, memory, and cost envelopes. |
| **AI-ENG-O — Action Verification** | User-facing claims must not outrun verified visual, spatial, tabular, or temporal evidence. |
| **AI-ENG-AB — Auditability and Replay** | Multimodal claims require replayable coordinate chains, page images, crops, parser versions, and extraction records. |

### Artifact 1: Conceptual Glossary

| Term | Definition | Operational Signal |
| :--- | :--- | :--- |
| **Multimodal Understanding** | Evidence-grounded interpretation of visual, spatial, tabular, document, image, or temporal artifacts. | Claim-to-evidence grounding ratio. |
| **Evidence Unit** | The smallest source region sufficient to support a claim. | Page box, cell, chart mark, frame range, object box. |
| **Coordinate Chain** | The preserved mapping from generated claim back to source artifact coordinates. | Source ID -> page/frame -> region -> crop -> extraction. |
| **Layout Preservation** | Retaining page hierarchy, reading order, columns, captions, headers, footnotes, and object relations. | Reading-order F1, layout IoU, hierarchy preservation rate. |
| **Spatial Grounding** | Binding claims to explicit coordinates or bounding boxes. | IoU@threshold, region hit rate, localization precision. |
| **Tabular Grounding** | Binding values to table cells, row headers, column headers, units, captions, and footnotes. | Cell-header binding accuracy, GriTS/TEDS, numeric exactness. |
| **Chart Derendering** | Converting chart pixels into structured series, axes, legends, and values. | Relative error tolerance, axis/legend extraction accuracy. |
| **Temporal Grounding** | Binding video claims to timestamp ranges, selected frames, and event boundaries. | Temporal IoU, frame selection sensitivity, event recall. |
| **Inspection Adequacy** | Determining whether selected evidence is sufficiently complete, legible, and contextualized. | Resolution, crop coverage, header/footnote inclusion, uncertainty flags. |
| **Citation Fidelity** | Precision of attribution from claim to source evidence. | Document, page, region, cell, mark, frame, or timestamp-level citation. |
| **Modality Routing** | Selecting the correct parser/retriever based on file properties and query intent. | Route accuracy, fallback rate, cost avoided, failure rate. |

### Artifact 2: Multimodal Evidence Pipeline

```text
+--------------------------------------------------------------------------------
| MULTIMODAL EVIDENCE PIPELINE
+--------------------------------------------------------------------------------
|
| [ Source Artifact ]
|   PDF | scan | image | form | table | chart | screenshot | video
|        |
|        v
| [ Ingestion and Fingerprinting ]
|   file hash | media type | page count | duration | embedded text | image coverage
|        |
|        v
| [ Modality Routing ]
|   text-native path | visual document path | table path | chart path | video path
|        |
|        v
| [ Parsing and Structural Extraction ]
|   text spans | layout graph | OCR boxes | objects | cells | axes | frames
|        |
|        v
| [ Coordinate Registry ]
|   page boxes | cell boxes | chart marks | object boxes | timestamp ranges
|        |
|        v
| [ Retrieval and Localization ]
|   lexical | dense | multi-vector | spatial | table | chart | temporal
|        |
|        v
| [ Inspection Adequacy Gate ]
|   resolution | crop coverage | context completeness | uncertainty | fallback
|        |
|        v
| [ High-Precision Extraction ]
|   form fields | table cells | chart data | visual objects | temporal events
|        |
|        v
| [ Evidence Verification ]
|   headers | units | axis scale | labels | tenant/source | version | time range
|        |
|        v
| [ Grounded Synthesis ]
|   answer generated only from selected, adequate, cited evidence
|        |
|        v
| [ Citation and Replay Package ]
|   source hash | page/frame | coordinates | crops | parser version | evidence map
|
+--------------------------------------------------------------------------------
| Invariant:
|   No factual multimodal claim should be emitted without a coordinate-bearing
|   evidence packet or an explicit uncertainty/degraded-mode statement.
+--------------------------------------------------------------------------------
```

### Evidence-Grounded Output Rule

A multimodal answer should carry three things:

| Required Output | Purpose |
| :--- | :--- |
| **Claim** | What the system asserts. |
| **Evidence packet** | What region, cell, chart mark, or frame supports it. |
| **Adequacy status** | Whether the evidence was legible, complete, and verified enough to support the claim. |

When evidence is insufficient, the system should say so directly:

```text
The available crop does not include the table header, so the value cannot be
safely attributed to a column. Retrieve the full table region or adjacent page.
```

## II. Document Ingestion, OCR, and OCR-Free VLM Pipelines

Document ingestion is the boundary where raw files become structured evidence. A PDF, scan, or image must be classified before parsing because the correct processing path depends on document properties, not merely file extension.

A brittle routing rule such as “more than 100 extracted characters means text-native” is insufficient. A document may contain extractable text while still having broken font encodings, scrambled reading order, image-only tables, scanned appendices, rotated pages, hidden OCR layers, or layout-dependent meaning.

### Artifact 3: Document Ingestion Routing Classifier

A robust ingestion classifier uses multiple signals:

| Signal | What It Detects | Routing Implication |
| :--- | :--- | :--- |
| **Extractable text density** | Whether the file contains native text. | High density may route to text-native parsing, but only if quality checks pass. |
| **Glyph map validity** | Whether extracted characters map correctly. | Invalid encodings route to visual/OCR path. |
| **Reading-order confidence** | Whether extracted text preserves logical order. | Low confidence triggers layout-aware parsing. |
| **Raster/image coverage** | Whether page content is mostly embedded images. | High coverage routes to visual page rendering. |
| **Table/figure density** | Whether layout carries meaning. | High density triggers structural extraction even for text-native files. |
| **Font size and contrast** | Whether small text can be resolved. | Microtext or low contrast triggers higher DPI rendering. |
| **Rotation/skew** | Whether page orientation disrupts extraction. | Triggers deskewing and orientation correction. |
| **Language/script profile** | OCR and parser suitability. | Routes to appropriate OCR/VLM or human-review fallback. |
| **Security/provenance flags** | Macros, embedded files, strange streams, untrusted origin. | Routes to sandboxed parsing or quarantine. |

### Document Parsing Stack Model

| Layer | Input | Processing Function | Output Artifact | Fallback Trigger |
| :--- | :--- | :--- | :--- | :--- |
| **1. File Ingestion** | PDF, image, scan, screenshot, office export. | Fingerprint, hash, media-type detection, page count, metadata capture. | Source artifact record. | Quarantine malformed, encrypted, or unsafe files. |
| **2. Routing Classification** | Source artifact record. | Multi-signal routing classifier. | Parse route: text-native, visual, hybrid, table-heavy, chart-heavy, form, video. | Route to hybrid visual/text path if confidence is low. |
| **3. Text-Native Extraction** | Digital PDF or office export. | Extract text spans, font metadata, page coordinates, links, annotations. | Text span graph with coordinates. | Broken glyphs, scrambled order, missing layout, or low confidence. |
| **4. Page Rendering** | Pages requiring visual processing. | Render page images at task-appropriate DPI. | Page image store with render metadata. | Increase DPI for microtext, low contrast, stamps, or handwriting. |
| **5. OCR / VLM Layout Parsing** | Page images and text spans. | OCR, OCR-free VLM parsing, layout detection, structural tagging. | Layout graph: blocks, tables, figures, captions, form fields. | Fallback to alternate OCR/VLM engine or human review. |
| **6. Reading-Order Reconstruction** | Layout graph. | Resolve columns, marginalia, footnotes, headers, captions, and equations. | Ordered document tree. | Low reading-order confidence or conflicting layout paths. |
| **7. Coordinate Registry** | Ordered document tree and page images. | Assign stable IDs to spans, regions, cells, figures, captions, and suppressed metadata. | Coordinate-bearing evidence registry. | Missing coordinates, invalid boxes, or page mismatch. |
| **8. Evidence Packet Compiler** | Coordinate registry. | Produce retrieval-ready text, visual, spatial, table, and citation packets. | Multimodal evidence packets. | Fallback to page-level packet with uncertainty flag. |

### Artifact 4: Layout Preservation Framework

```text
+--------------------------------------------------------------------------------
| LAYOUT PRESERVATION FRAMEWORK
+--------------------------------------------------------------------------------
|
| Source Page:
|   page_id: p001
|   coordinate_system: normalized_0_1000
|   width: 1000
|   height: 1000
|
| Layout Graph:
|
|   header_001
|     class: running_header
|     text: "Journal of Systems Architecture"
|     bbox: [60, 25, 940, 60]
|     stream_policy: suppress_from_main_text
|     retention_policy: retain_as_metadata
|
|   col_001
|     class: column
|     bbox: [70, 110, 470, 860]
|     children:
|       h1_001
|         class: heading
|         text: "1. Introduction"
|         bbox: [75, 115, 460, 150]
|       para_001
|         class: paragraph
|         text: "The visual structures..."
|         bbox: [75, 165, 460, 315]
|       eq_001
|         class: equation
|         latex: "S(q,d)=..."
|         bbox: [95, 330, 430, 375]
|       table_001
|         class: table
|         bbox: [75, 405, 465, 745]
|         caption_ref: caption_001
|
|   col_002
|     class: column
|     bbox: [530, 110, 930, 860]
|     children:
|       para_002
|         class: paragraph
|         text: "The experimental results..."
|         bbox: [535, 115, 920, 260]
|       fig_001
|         class: figure
|         bbox: [540, 285, 915, 610]
|       caption_001
|         class: figure_caption
|         text: "Figure 2: Grounding pipeline."
|         bbox: [540, 620, 915, 675]
|         parent_ref: fig_001
|
|   footer_001
|     class: page_footer
|     text: "Page 1 of 15"
|     bbox: [420, 945, 580, 970]
|     stream_policy: suppress_from_main_text
|     retention_policy: retain_as_metadata
|
+--------------------------------------------------------------------------------
| Rule:
|   Suppressed is not deleted. Headers, footers, watermarks, confidentiality
|   labels, footnotes, and captions may be omitted from the main reading stream
|   while still retained as coordinate-bearing metadata.
+--------------------------------------------------------------------------------
```

### Layout Node Schema

```json
{
  "node_id": "para_001",
  "page_id": "p001",
  "class": "paragraph",
  "bbox": [75, 165, 460, 315],
  "text": "The visual structures...",
  "reading_order_index": 3,
  "parent_id": "col_001",
  "children": [],
  "stream_policy": "include_in_main_text",
  "confidence": 0.97,
  "parser": {
    "name": "layout_parser",
    "version": "v1.4.2"
  }
}
```

### Document Parsing Invariant

The parser should never produce a plain text stream alone. At minimum, it must also produce:

* page ID
* bounding boxes
* reading-order indices
* structural classes
* parser version
* confidence scores
* suppressed metadata records
* source hash
* rendering metadata when rasterization was used

A document without coordinates is not yet evidence. It is just text wearing a fake mustache.

## III. Forms and Field Understanding: Spatial-Semantic Association

Forms are spatial contracts. Their meaning depends on label-value relationships, checkboxes, signatures, stamps, handwriting, tables, alignment, repeated sections, and intentional blank space.

A form parser must not simply extract text. It must bind each value to the correct label, state, field type, coordinate region, and confidence score.

### Artifact 5: Form Understanding Model

```json
{
  "form_id": "invoice_form_2026_0042",
  "source_document_id": "doc_9ab3",
  "page_id": "p001",
  "coordinate_system": {
    "type": "normalized",
    "width": 1000,
    "height": 1000
  },
  "page_orientation_degrees": 0.0,
  "template_match": {
    "template_id": "vendor_invoice_v3",
    "confidence": 0.94
  },
  "fields": [
    {
      "field_id": "vendor_name",
      "field_type": "text",
      "state": "present",
      "label": {
        "text": "Vendor Name",
        "bbox": [70, 118, 215, 145],
        "confidence": 0.99
      },
      "value": {
        "text": "ACME Industrial Corp.",
        "bbox": [240, 116, 610, 148],
        "extraction_modality": "native_text",
        "confidence": 0.99
      }
    },
    {
      "field_id": "invoice_date",
      "field_type": "handwritten_text",
      "state": "present",
      "label": {
        "text": "Invoice Date",
        "bbox": [70, 168, 220, 195],
        "confidence": 0.98
      },
      "value": {
        "text": "04/05/2026",
        "bbox": [245, 162, 430, 205],
        "extraction_modality": "handwriting_ocr",
        "confidence": 0.895
      }
    },
    {
      "field_id": "tax_exempt_status",
      "field_type": "checkbox",
      "state": "checked",
      "label": {
        "text": "Tax Exempt",
        "bbox": [70, 228, 215, 255],
        "confidence": 0.97
      },
      "value": {
        "bbox": [238, 224, 260, 246],
        "active_mark_ratio": 0.782,
        "local_background_adjusted": true,
        "confidence": 0.981
      }
    },
    {
      "field_id": "authorized_signature",
      "field_type": "signature",
      "state": "present",
      "label": {
        "text": "Authorized Signature",
        "bbox": [70, 765, 300, 792],
        "confidence": 0.96
      },
      "value": {
        "bbox": [315, 735, 720, 815],
        "ink_pixel_count": 14203,
        "signature_presence_class": "scribble_present",
        "confidence": 0.994
      }
    },
    {
      "field_id": "purchase_order_number",
      "field_type": "text",
      "state": "intentionally_empty",
      "label": {
        "text": "PO Number",
        "bbox": [70, 285, 195, 312],
        "confidence": 0.96
      },
      "value": {
        "text": null,
        "bbox": [240, 280, 520, 318],
        "blank_region_confidence": 0.93
      }
    }
  ],
  "verification_logs": [
    {
      "check": "stamp_or_seal_presence",
      "state": "present",
      "bbox": [745, 710, 895, 835],
      "confidence": 0.97
    },
    {
      "check": "required_fields_present",
      "state": "passed",
      "missing_required_fields": []
    }
  ]
}
```

### Field State Taxonomy

| Field State | Meaning | System Handling |
| :--- | :--- | :--- |
| **present** | Value or mark detected with sufficient confidence. | Commit extracted value with coordinates. |
| **absent** | Expected field not visually present in the form instance. | Flag template mismatch or missing field. |
| **checked** | Checkbox/radio/select mark is active. | Commit boolean/choice value with confidence. |
| **unchecked** | Field exists and mark area is empty. | Commit explicit false/unchecked state. |
| **ambiguous** | Mark, handwriting, or label-value binding is uncertain. | Route to fallback extraction or human review. |
| **occluded** | Region is covered, cut off, blurred, or obstructed. | Mark unresolved; do not infer value. |
| **extraction_failed** | Region exists but parser could not read it. | Preserve coordinates and failure reason. |
| **intentionally_empty** | Field exists and region appears blank. | Commit blank state only when region was inspected. |

### Form Failure Mode Map

| Failure Mode | Symptom | Root Cause | Mitigation |
| :--- | :--- | :--- | :--- |
| **Label-Value Cross-Binding** | Value assigned to wrong label. | Multi-column or irregular layout misleads nearest-neighbor binding. | Use template anchors, reading-order graph, and label-value vector scoring. |
| **Checkbox Inversion** | Checked box read as unchecked or vice versa. | Noise, compression, light pencil marks, or form artifacts. | Use local background-normalized mark ratio and ambiguity threshold. |
| **Signature / Stamp Omission** | Valid authorization mark ignored. | OCR-only pipeline treats non-text marks as noise. | Add visual object heads for signatures, stamps, seals, and handwritten marks. |
| **Intentional Blank Collapse** | Empty field omitted and mistaken for parser failure. | Parser only emits detected text. | Emit all template fields with explicit inspected blank states. |
| **Template Drift** | Fields shifted or renamed across form versions. | Template changed without schema update. | Version templates and use geometry + text anchors. |
| **Handwriting Ambiguity** | Low-confidence handwritten value becomes false fact. | OCR uncertainty below threshold. | Preserve uncertain text, route to human review, or require second model pass. |

### Form Evidence Rule

A form value is not evidence unless it carries:

```text
field_id
field_type
label_bbox
value_bbox
field_state
extraction_modality
confidence
template_version
source_page
```

The parser must record blanks, ambiguity, and extraction failure explicitly. Silence is not a field state.

## IV. Tables as Structured Evidence: Multi-Page Recognition, Split-Merge, and Graph-Based Transformations

Tables are structured evidence. A number inside a table is not meaningful unless the system preserves its row header, column header, units, spanning cells, footnotes, caption, page context, and continuation state.

Flattening a table into prose destroys the relationships that make the data true.

### Artifact 6: Table Evidence Lifecycle

```text
+--------------------------------------------------------------------------------
| TABLE EVIDENCE LIFECYCLE
+--------------------------------------------------------------------------------
|
| [ Page or Crop ]
|      |
|      v
| [ Table Detection ]
|   locate table region | caption | footer | nearby notes
|      |
|      v
| [ Structure Recognition ]
|   rows | columns | spanning cells | projected headers | merged cells
|      |
|      v
| [ Cell Content Extraction ]
|   text | numbers | units | confidence | OCR/native source
|      |
|      v
| [ Header Binding ]
|   row headers | column headers | superheaders | units | footnotes
|      |
|      v
| [ Continuity Resolution ]
|   page N/N+1 relation | repeated header | row offset | terminal totals
|      |
|      v
| [ Table Object Compilation ]
|   cells with coordinates, values, headers, provenance, confidence
|      |
|      v
| [ Claim-Level Table Citation ]
|   cite value + row header + column header + table/caption/footnote
|
+--------------------------------------------------------------------------------
```

### Table Extraction Architecture

| Architectural Path | Best Fit | Processing Paradigm | Output Artifact | Verification Metric |
| :--- | :--- | :--- | :--- | :--- |
| **Full-Page Table Graph Recognition** | Tables embedded in reports with captions, footers, and surrounding explanatory text. | Detect table objects and structural relations in full-page context. | Table graph with parent-child relationships, caption, footer, cells. | GriTS, TEDS, cell-header binding accuracy. |
| **Split-Merge Grid Recognition** | Dense regular grids, complex merged cells, and large financial/statistical tables. | Detect row/column separators, then classify merged cells. | Grid object with split lines, merge regions, and cell IDs. | TEDS-Struc, merge accuracy, cell adjacency F1. |
| **Native Digital Table Extraction** | Born-digital PDFs or spreadsheets with recoverable text and coordinates. | Extract text spans and infer grid from coordinates and ruling lines. | Coordinate-bearing table cells. | Exact text match, cell order, row/column alignment. |
| **Hybrid Table Extraction** | Mixed native text and scanned visual structures. | Combine visual structure detection with native text span assignment. | Table graph with OCR/native source flags. | Header binding and content preservation. |

### Table Object Schema

```json
{
  "table_id": "tbl_p012_001",
  "source_document_id": "doc_9ab3",
  "page_ids": ["p012", "p013"],
  "bbox": [80, 145, 930, 850],
  "caption": {
    "text": "Table 4. Quarterly operating margin by segment.",
    "bbox": [80, 105, 930, 135]
  },
  "continuation": {
    "is_continued": true,
    "continued_from": null,
    "continued_to": "tbl_p013_001",
    "confidence": 0.91
  },
  "cells": [
    {
      "cell_id": "r4_c3",
      "page_id": "p012",
      "bbox": [545, 430, 665, 462],
      "value": "14.2%",
      "row_headers": ["Industrial Machinery"],
      "column_headers": ["Q2 2026", "Operating Margin"],
      "units": "percent",
      "footnote_refs": [],
      "confidence": 0.982
    }
  ]
}
```

### Multi-Page Continuity Resolution

Multi-page table joining should be treated as an inference with evidence, not an automatic merge.

```text
+--------------------------------------------------------------------------------
| MULTI-PAGE TABLE CONTINUITY RESOLUTION
+--------------------------------------------------------------------------------
|
| [ Table Candidate on Page N ]
|   table_id: tbl_p012_001
|   columns: 5
|   terminal_total_row: absent
|   bottom_margin_cutoff: true
|        |
|        v
| [ Table Candidate on Page N+1 ]
|   table_id: tbl_p013_001
|   columns: 5
|   repeated_header_similarity: 0.94
|   caption: "Table 4 continued"
|        |
|        v
| [ Continuity Feature Scoring ]
|   column_count_match: true
|   column_x_alignment_score: 0.96
|   repeated_header_score: 0.94
|   row_sequence_continuity: 0.89
|   terminal_marker_absent_on_page_N: true
|   caption_continuation_signal: true
|        |
|        v
| [ Decision ]
|   continuation_state: likely_continued
|   confidence: 0.91
|   action: merge_with_row_offset_and_preserve_page_ids
|
+--------------------------------------------------------------------------------
```

### Continuity Decision States

| State | Meaning | Handling |
| :--- | :--- | :--- |
| **not_continued** | Evidence indicates separate tables. | Keep separate table IDs. |
| **likely_continued** | Features strongly support continuation. | Merge with page-aware row offsets and confidence. |
| **possible_continuation** | Some features match but evidence is incomplete. | Keep linked but unmerged; request inspection. |
| **conflict** | Features disagree. | Route to review or alternate parser. |
| **unknown** | Insufficient evidence. | Do not merge automatically. |

### Table Citation Rule

A tabular claim must cite more than the cell value. It should cite:

```text
table_id
page_id
cell_id
cell_bbox
row_headers
column_headers
units
caption
footnotes
continuation_state
parser_version
```

A cell without headers is not a fact. It is a number waiting to betray someone in finance.

## V. Charts, Plots, and Visualized Data: Modality Conversion and Symbolic Reasoning

Charts encode data visually. To answer questions about a chart, the system must identify chart type, parse axes, detect scale, bind legends to series, locate marks, convert pixels to values, preserve uncertainty, and execute calculations over the extracted data.

A chart interpretation system should not rely on global visual impressions for quantitative answers. It should convert visual marks into structured data, then reason over the structured data.

### Artifact 7: Chart Interpretation Pipeline

```text
+--------------------------------------------------------------------------------
| CHART INTERPRETATION PIPELINE
+--------------------------------------------------------------------------------
|
| [ Input Chart Image ]
|      |
|      v
| [ Chart Type Classifier ]
|   line | bar | stacked bar | scatter | pie | area | mixed | unknown
|      |
|      v
| [ Chart Region Segmentation ]
|   plot area | title | axes | ticks | legends | labels | annotations
|      |
|      v
| [ Axis and Scale Parser ]
|   x-axis type | y-axis type | tick values | units | log/linear scale
|      |
|      v
| [ Legend and Series Binder ]
|   colors | markers | line styles | series names | confidence
|      |
|      v
| [ Visual Mark Extractor ]
|   bars | points | lines | segments | slices | error bars
|      |
|      v
| [ Pixel-to-Value Conversion ]
|   coordinate transform | scale transform | uncertainty estimate
|      |
|      v
| [ Linearized Data Table ]
|   series | x | y | units | source mark bbox | confidence
|      |
|      v
| [ Programmatic / Symbolic Reasoning ]
|   calculations over extracted table, not raw image impressions
|      |
|      v
| [ Grounded Chart Claim ]
|   claim + chart element citations + extraction uncertainty
|
+--------------------------------------------------------------------------------
```

### Chart Data Object Schema

```json
{
  "chart_id": "chart_p007_001",
  "source_document_id": "doc_9ab3",
  "page_id": "p007",
  "chart_type": "line",
  "bbox": [90, 130, 915, 760],
  "title": {
    "text": "Operating Margin by Quarter",
    "bbox": [260, 85, 740, 122]
  },
  "axes": {
    "x": {
      "label": "Quarter",
      "scale": "categorical",
      "tick_values": ["Q1 2026", "Q2 2026", "Q3 2026"],
      "bbox": [140, 700, 850, 742]
    },
    "y": {
      "label": "Operating Margin (%)",
      "scale": "linear",
      "tick_values": [0, 5, 10, 15, 20],
      "bbox": [92, 150, 140, 700]
    }
  },
  "series": [
    {
      "name": "Industrial Machinery",
      "legend_bbox": [720, 160, 895, 190],
      "marks": [
        {
          "x": "Q2 2026",
          "y": 14.2,
          "units": "percent",
          "mark_bbox": [430, 278, 445, 293],
          "value_confidence": 0.94
        }
      ]
    }
  ]
}
```

### Chart Verification Checks

| Check | Purpose |
| :--- | :--- |
| **Chart-type confidence** | Prevents using line-chart logic on stacked bars or mixed charts. |
| **Axis-label extraction** | Preserves units and variable names. |
| **Tick interval consistency** | Detects nonlinear, logarithmic, truncated, or broken axes. |
| **Legend binding** | Prevents series-color confusion. |
| **Mark localization confidence** | Determines whether visual marks were actually found. |
| **Pixel-to-value uncertainty** | Quantifies extraction precision. |
| **Data-table validation** | Checks extracted values against visual layout and summary statistics. |
| **Citation binding** | Links every numeric claim to chart region, axis, legend, and mark. |

### Symbolic Reasoning Rule

Use programmatic or symbolic calculation over extracted chart data:

```text
extracted_chart_table -> calculation trace -> grounded answer
```

Do not encode “chain-of-thought” as a production artifact. The durable artifact is a calculation trace over extracted data:

```json
{
  "operation": "difference",
  "inputs": [
    { "series": "Industrial Machinery", "x": "Q2 2026", "y": 14.2 },
    { "series": "Industrial Machinery", "x": "Q1 2026", "y": 12.9 }
  ],
  "result": 1.3,
  "units": "percentage points"
}
```

### Chart Failure Modes

| Failure Mode | Symptom | Mitigation |
| :--- | :--- | :--- |
| **Axis Scale Misread** | Linear value inferred from log or truncated axis. | Parse scale and tick transform before extraction. |
| **Legend Confusion** | Series values swapped. | Bind color/marker/line style to legend entries. |
| **Overlapping Label Loss** | Tick or data labels omitted. | Use high-resolution crop and label-specific OCR. |
| **Pie Slice Approximation Error** | Percentage inferred from visual area alone. | Prefer data labels or derender with uncertainty. |
| **Chart Type Ambiguity** | Mixed chart treated as single type. | Decompose chart into mark layers. |
| **Uncited Numeric Claim** | Number appears in answer with no mark/axis citation. | Block claim or route to inspection. |

## VI. Images, Visual Grounding, and Region Evidence: Spatial Coordinate Mapping

Visual grounding maps claims to spatial regions. A global image caption is not enough for high-stakes document, diagram, inspection, medical, financial, engineering, or interface tasks. The system must identify which pixels support the claim.

### Artifact 8: Visual Grounding Model

```text
+--------------------------------------------------------------------------------
| VISUAL GROUNDING MODEL
+--------------------------------------------------------------------------------
|
| Source:
|   document_id: doc_pressure_manual
|   page_id: p012
|   coordinate_system: normalized_0_1000
|
| Evidence Regions:
|
|   region_text_limit
|     class: text_block
|     bbox: [72, 118, 612, 176]
|     text: "The operating pressure must not exceed 150 PSI under standard load."
|     confidence: 0.985
|
|   region_diagram
|     class: technical_diagram
|     bbox: [95, 245, 895, 720]
|     confidence: 0.991
|
|   region_gauge_needle
|     class: visual_mark
|     parent: region_diagram
|     bbox: [646, 438, 706, 512]
|     attribute: needle pointing into red zone near 180 PSI
|     confidence: 0.942
|
| Grounded Claim:
|   "The equipment is shown operating above the stated 150 PSI limit."
|
| Required Support:
|   text limit region + gauge needle region + gauge scale context
|
+--------------------------------------------------------------------------------
```

### Grounding Coordination Object

```json
{
  "claim_id": "claim_pressure_over_limit",
  "claim": "The equipment is shown operating above the stated 150 PSI limit.",
  "source": {
    "document_id": "doc_pressure_manual",
    "page_id": "p012",
    "document_hash": "sha256:abc123"
  },
  "coordinate_system": {
    "type": "normalized",
    "width": 1000,
    "height": 1000
  },
  "evidence_regions": [
    {
      "region_id": "region_text_limit",
      "modality": "text",
      "region_class": "text_block",
      "bbox": [72, 118, 612, 176],
      "extracted_text": "The operating pressure must not exceed 150 PSI under standard load.",
      "confidence": 0.985
    },
    {
      "region_id": "region_gauge_needle",
      "modality": "visual",
      "region_class": "visual_mark",
      "bbox": [646, 438, 706, 512],
      "visual_attribute": "needle points into red zone near 180 PSI",
      "confidence": 0.942
    },
    {
      "region_id": "region_gauge_scale",
      "modality": "visual_text",
      "region_class": "scale_labels",
      "bbox": [575, 360, 790, 555],
      "extracted_text": "150 180 PSI",
      "confidence": 0.91
    }
  ],
  "grounding": {
    "grounding_good_ratio": 0.963,
    "spatial_semantic_alignment_score": 0.947,
    "inspection_adequacy": "sufficient"
  }
}
```

### Patch-to-Region Relevance Propagation

Page-level visual retrieval can find relevant pages but often fails to identify the precise evidence region. Spatially grounded retrieval maps patch-level relevance onto OCR or layout boxes.

Let:

| Symbol | Meaning |
| :--- | :--- |
| `W`, `H` | Page image width and height. |
| `W_grid`, `H_grid` | Patch grid width and height. |
| `j` | Patch index. |
| `P_j` | Patch coordinate box. |
| `q_i` | Query token vector. |
| `p_j` | Page patch vector. |
| `B` | OCR/layout bounding box. |

Patch coordinates:

```text
patch_width  = W / W_grid
patch_height = H / H_grid

x1_j = (j mod W_grid) * patch_width
y1_j = floor(j / W_grid) * patch_height
x2_j = x1_j + patch_width
y2_j = y1_j + patch_height

P_j = [x1_j, y1_j, x2_j, y2_j]
```

Patch score:

```text
score_patch(j) = max_i cosine(q_i, p_j)
```

Region score:

```text
score_region(B) =
  sum over patches j overlapping B:
    IoU(P_j, B) * score_patch(j)
```

### Grounding Adequacy Rules

| Requirement | Reason |
| :--- | :--- |
| **Target region present** | Claim must be anchored to visible evidence. |
| **Context region present** | Neighboring labels, scales, captions, or legends may define meaning. |
| **Resolution sufficient** | Small text and visual marks require readable crops. |
| **Coordinate chain intact** | Claim must map back to source page and region. |
| **Uncertainty represented** | Ambiguous visual interpretation should not become confident text. |

A grounded image claim should answer: what region supports this, what surrounding context defines it, and how confident is the localization?

## VII. Video Evidence Sampling and Temporal Grounding: Event-Aware Structures

Video adds time to visual evidence. A video claim may depend on event order, duration, motion, causality, speaker identity, object persistence, or a brief transient frame. Uniform sampling can miss the event that makes the claim true.

Video understanding requires temporal grounding: the system must locate the relevant time range and preserve the frames or clips that support the answer.

### Artifact 9: Temporal Evidence Pipeline

```text
+--------------------------------------------------------------------------------
| VIDEO TEMPORAL EVIDENCE PIPELINE
+--------------------------------------------------------------------------------
|
| [ Source Video ]
|   duration | fps | audio | subtitles | scene metadata | hash
|        |
|        v
| [ Low-Cost Prepass ]
|   shot boundaries | audio segments | subtitles | visual embeddings
|        |
|        v
| [ Event Segmentation ]
|   coherent temporal segments with start/end timestamps
|        |
|        v
| [ Query-Aware Sampling Policy ]
|   semantic | motion | hybrid | global summary | dialogue
|        |
|        v
| [ Candidate Frame / Clip Selection ]
|   anchor frames | refinement frames | dense motion windows
|        |
|        v
| [ Temporal Inspection Adequacy Gate ]
|   enough frames? event covered? order preserved? motion visible?
|        |
|        v
| [ Event Verification ]
|   object/action/speaker/sequence verification over selected interval
|        |
|        v
| [ Grounded Temporal Claim ]
|   claim + timestamp interval + frame IDs + uncertainty
|
+--------------------------------------------------------------------------------
```

### Sampling Strategy Matrix

| Query Type | Evidence Need | Sampling Strategy | Failure Risk |
| :--- | :--- | :--- | :--- |
| **Semantic-only** | Static objects, people, locations, scene contents. | Diverse keyframes from visually distinct segments. | Missing small objects or text if resolution is poor. |
| **Motion-only** | Movement, direction, speed, repeated action, physical sequence. | Dense sampling inside candidate temporal windows. | Uniform sparse sampling may reverse or miss action. |
| **Semantic + Motion** | Actor/object identity plus temporal action. | Anchor frames plus dense local windows around event. | Object identity or action sequence may be incomplete. |
| **Dialogue / Speaker** | Spoken content, speaker turns, subtitle alignment. | Audio/subtitle alignment plus visual speaker frames. | Speaker attribution errors. |
| **Global Summary** | Broad video overview. | Hierarchical segment sampling across beginning/middle/end plus salient events. | Over-selection and token bloat. |
| **Rare Event Detection** | Brief safety, defect, anomaly, UI flash, or hand motion. | High-frequency pass around candidate anomaly windows. | Event may be missed entirely. |

### Temporal Evidence Object

```json
{
  "video_id": "vid_2026_0042",
  "source_hash": "sha256:abc123",
  "claim_id": "claim_button_before_gauge",
  "claim": "The technician presses the red button twice before checking the gauge.",
  "evidence_intervals": [
    {
      "interval_id": "evt_001",
      "start_sec": 43.7,
      "end_sec": 46.2,
      "event": "first button press",
      "keyframes": [
        { "frame_id": "f_0045_100", "timestamp_sec": 45.1, "bbox": [420, 380, 510, 460] }
      ],
      "confidence": 0.94
    },
    {
      "interval_id": "evt_002",
      "start_sec": 88.9,
      "end_sec": 91.4,
      "event": "second button press",
      "keyframes": [
        { "frame_id": "f_0090_300", "timestamp_sec": 90.3, "bbox": [415, 376, 512, 464] }
      ],
      "confidence": 0.91
    },
    {
      "interval_id": "evt_003",
      "start_sec": 153.2,
      "end_sec": 158.8,
      "event": "gauge inspection",
      "keyframes": [
        { "frame_id": "f_0155_000", "timestamp_sec": 155.0, "bbox": [610, 260, 790, 480] }
      ],
      "confidence": 0.88
    }
  ],
  "temporal_order_verified": true
}
```

### Video Evaluation Diagnostics

| Diagnostic | Meaning | Use |
| :--- | :--- | :--- |
| **Frame Selection Sensitivity** | Accuracy delta between relevant and irrelevant frame sets. | Detects whether benchmark/model actually depends on visual evidence. |
| **Language Independence Score** | Accuracy without frames. | Detects language-prior shortcuts. |
| **Temporal IoU** | Overlap between predicted and ground-truth time ranges. | Measures temporal localization. |
| **Event Recall** | Fraction of required events included in selected frames/clips. | Detects missed-event failures. |
| **Order Accuracy** | Whether event sequence is preserved. | Detects reversal and causality errors. |
| **Frame Budget Efficiency** | Evidence coverage per selected frame/token. | Controls cost and context size. |

### Temporal Grounding Rule

A video claim should not cite the whole video unless the whole video is the evidence. It should cite:

```text
video_id
timestamp interval
selected frame IDs
event labels
object/person boxes when relevant
sampling policy
confidence
```

A video answer without time is just vibes with a progress bar.

## VIII. Multimodal Embeddings, Retrieval, and Indexing: Hybrid Storage

A production multimodal system cannot rely on one flattened vector index. Enterprise corpora contain text-native PDFs, scanned documents, forms, tables, charts, engineering diagrams, screenshots, and videos. Each modality requires different retrieval signals and different evidence packets.

The retrieval architecture should preserve parallel representations:

* text spans
* layout nodes
* page images
* OCR boxes
* table cells
* chart marks
* visual patch embeddings
* video keyframes
* temporal segments
* source provenance

### Artifact 10: Multimodal Indexing Strategy

```text
+--------------------------------------------------------------------------------
| MULTIMODAL STORAGE AND INDEXING CLUSTER
+--------------------------------------------------------------------------------
|
| Object Store
|   source files
|   rendered page images
|   region crops
|   chart crops
|   video keyframes
|   parser artifacts
|        |
|        v
| Relational Metadata Store
|   document records
|   page records
|   layout nodes
|   bounding boxes
|   table cells
|   chart marks
|   video segments
|   parser versions
|        |
|        v
| Text Retrieval Index
|   BM25 / sparse
|   dense text embeddings
|   metadata filters
|        |
|        v
| Visual Retrieval Index
|   single-vector page/image embeddings for candidate retrieval
|   multi-vector page patch embeddings for late-interaction reranking
|        |
|        v
| Specialized Evidence Indexes
|   table index
|   chart data index
|   form field index
|   object/region index
|   temporal video index
|
+--------------------------------------------------------------------------------
```

### Late-Interaction Retrieval Posture

Late-interaction systems often store multiple vectors per page or image. Approximate nearest-neighbor search may be used to retrieve candidates through pooled or representative vectors, but **MaxSim is a scoring/reranking operation over multi-vectors**, not a normal single-vector HNSW distance metric in the ordinary dense-vector sense.

A safe retrieval pattern is:

```text
1. Use metadata, lexical search, or pooled dense vectors to retrieve candidates.

2. Load candidate page/image multi-vectors.

3. Compute late-interaction MaxSim score over query tokens and candidate patches.

4. Rerank candidates.

5. Propagate patch scores to regions, boxes, or OCR/layout nodes.

6. Return localized evidence packets, not just whole pages.
```

### Hybrid Index Components

| Index | Stored Representation | Best For | Return Artifact |
| :--- | :--- | :--- | :--- |
| **Text-Native Index** | Extracted spans, chunks, section headers, metadata. | Exact entities, legal clauses, titles, IDs. | Text evidence packet with coordinates. |
| **Layout Node Index** | Page objects, reading order, captions, footnotes, suppressed metadata. | Layout-dependent documents. | Layout graph packet. |
| **Visual Page Index** | Page/image embeddings and patch vectors. | Visually rich pages, diagrams, scanned pages. | Candidate pages and patch relevance map. |
| **Spatial Coordinate Registry** | Bounding boxes for spans, figures, tables, cells, fields, marks. | Localized evidence and citations. | Coordinate-bearing region packet. |
| **Table Index** | Tables, cells, row/column headers, units, footnotes. | Quantitative table QA. | Cell evidence packet. |
| **Chart Index** | Chart type, axes, series, marks, extracted data table. | Chart QA and numeric reasoning. | Chart data packet. |
| **Form Field Index** | Form templates, label-value pairs, checkbox states, signatures. | Invoice, receipt, administrative forms. | Field evidence packet. |
| **Video Temporal Index** | Segments, keyframes, subtitles, object tracks, embeddings. | Video QA, event search, temporal grounding. | Timestamp/frame evidence packet. |

### Artifact 11: Multimodal Retrieval Decision Model

| Query Profile | Target Artifact | Primary Route | Retrieval Method | Post-Processing |
| :--- | :--- | :--- | :--- | :--- |
| **Lexical / Entity-Specific** | Text-native document. | Text index. | BM25/exact metadata + dense rerank. | Section and coordinate citation. |
| **Visual-Spatial Layout** | Presentation, manual, diagram, screenshot. | Visual page index. | Candidate retrieval + late-interaction rerank. | Region localization and crop extraction. |
| **Table Fact** | Scanned or digital table. | Table index + coordinate registry. | Table/cell retrieval with header binding. | Cell, row, column, caption citation. |
| **Chart Numeric Question** | Chart or plot. | Chart index / chart crop route. | Chart detection and derendering. | Extracted data table + calculation trace. |
| **Form Extraction** | Invoice, receipt, administrative form. | Form field index. | Template matching + label-value binding. | Field object with state and confidence. |
| **Temporal Action Sequence** | Video. | Temporal video index. | Segment retrieval + query-aware sampling. | Timestamp interval and frame citation. |
| **Uncertain / Mixed Modality** | Unknown or hybrid artifact. | Multi-route fanout with budget cap. | Run cheap routes first, escalate selectively. | Evidence adequacy gate chooses final packet. |

### Ingestion Routing Flow

```text
+--------------------------------------------------------------------------------
| INGESTION ROUTING CLASSIFIER FLOW
+--------------------------------------------------------------------------------
|
| [ Source Artifact ]
|      |
|      v
| [ Fingerprint and Inspect ]
|   file type | hash | pages | duration | embedded text | image coverage
|      |
|      v
| [ Route Decision ]
|      |
|      +--> text quality high, layout simple
|      |       -> text-native parser + coordinate spans
|      |
|      +--> embedded text present but layout complex
|      |       -> hybrid text + layout parser
|      |
|      +--> image-heavy or scanned
|      |       -> render + OCR/VLM visual parser
|      |
|      +--> table-heavy
|      |       -> table detector + structure recognizer
|      |
|      +--> chart-heavy
|      |       -> chart detector + derendering path
|      |
|      +--> video
|              -> temporal segmentation + keyframe index
|
+--------------------------------------------------------------------------------
```

Routing policies should be measured by cost saved, extraction accuracy, fallback frequency, and downstream answer grounding. Cheap extraction is good only when it preserves the evidence needed for the task.

## IX. Evidence Selection and Inspection Adequacy

Retrieved evidence is not automatically adequate evidence. A page, crop, table cell, chart mark, or video frame may be relevant but still insufficient to support the final claim.

The system must evaluate whether the selected evidence is legible, complete, contextualized, and appropriate for the task before generating an answer.

### Artifact 12: Evidence Selection Quality Framework

| Adequacy Dimension | Failure Signal | Corrective Action |
| :--- | :--- | :--- |
| **Resolution** | Small text unreadable, OCR confidence low, crop too compressed. | Re-render at higher DPI, upscale crop, or retrieve full page. |
| **Crop Coverage** | Headers, axis labels, footnotes, legend, caption, or surrounding context missing. | Expand crop or retrieve neighboring layout nodes. |
| **Coordinate Validity** | Bounding box outside page, zero-area box, wrong page ID. | Recompute coordinates or route to parser fallback. |
| **Reading Order** | Multi-column text interleaves or skips clauses. | Use layout-aware parser and reading-order reconstruction. |
| **Header Binding** | Table cell lacks row/column header. | Retrieve header cells, spanning cells, caption, and units. |
| **Axis / Legend Binding** | Chart mark lacks scale or series identity. | Retrieve axis, legend, ticks, and plot area. |
| **Temporal Coverage** | Video frames miss action start/end or sequence order. | Increase sampling density around candidate event interval. |
| **Source Freshness** | Artifact version hash does not match active source. | Re-ingest source and invalidate stale index entries. |
| **Permission Scope** | Evidence region belongs to unauthorized tenant or document. | Block evidence and reroute retrieval under active permission. |
| **Uncertainty** | Confidence below threshold or conflicting parser outputs. | Use fallback parser, second-pass inspection, or human review. |

### Task-Specific Minimum Evidence Matrix

| Task Category | Minimum Evidence Units | Required Coordinate Targets | Adequacy Checks |
| :--- | :--- | :--- | :--- |
| **Contract / Legal Answer** | Target clause, adjacent definitions, footnotes, cross-references, page context. | Paragraph box, definition box, footnote box, page ID. | Reading-order confidence, version status, full clause coverage. |
| **Invoice / Receipt / Financial Audit** | Label-value pairs, totals, tax markers, vendor/customer identifiers, signature/stamp if relevant. | Label bbox, value bbox, total bbox, signature/stamp bbox. | OCR confidence, arithmetic consistency, field-state completeness. |
| **Tabular Quantitative Extraction** | Cell value, row header, column header, units, caption, footnotes, continuation status. | Cell bbox, header bboxes, table bbox, caption bbox. | Header binding, GriTS/TEDS, continuation confidence. |
| **Chart / Plot Interpretation** | Chart title, axes, tick labels, legend, marks, annotations. | Plot area, axis boxes, legend boxes, mark boxes. | Scale detection, legend binding, extraction uncertainty. |
| **Engineering Diagram Analysis** | Component crop, surrounding schematic context, labels, legends, scale/reference notes. | Component bbox, label bbox, diagram bbox. | Object localization confidence, context coverage, resolution. |
| **Form Understanding** | Field label, field value, checkbox/signature/stamp regions, template metadata. | Label bbox, value bbox, mark bbox. | Label-value binding, field state, template confidence. |
| **Video Sequence QA** | Event keyframes/clips, timestamp interval, subtitles/audio when needed, object/person boxes. | Time interval, frame IDs, frame-level boxes. | Temporal order, event coverage, frame selection sensitivity. |
| **Screen / GUI Understanding** | Target UI element, label, surrounding container, active state, cursor/focus context. | Element bbox, label bbox, viewport coordinates. | Coordinate precision, click safety, stale screenshot check. |

### Inspection Decision Policy

| Adequacy State | Meaning | System Behavior |
| :--- | :--- | :--- |
| **sufficient** | Evidence is complete and legible enough for the claim. | Generate grounded answer with citation. |
| **insufficient_resolution** | Evidence is relevant but unreadable. | Re-render/upscale or ask for better source. |
| **insufficient_context** | Evidence lacks surrounding headers, labels, scale, or footnotes. | Expand crop or retrieve adjacent regions. |
| **conflicting_evidence** | Evidence sources disagree. | Surface conflict and route to source-authority logic. |
| **unauthorized** | Evidence violates active access scope. | Block and log. |
| **unverifiable** | Source lacks adequate coordinate or verification path. | Report uncertainty or route to review. |
| **human_review_required** | Automated inspection cannot safely decide. | Create review packet with crops and candidate extraction. |

### Evidence Adequacy Rule

```text
Relevant is not enough.
Visible is not enough.
Cited is not enough.

The evidence must be adequate for the claim being made.
```

## X. Evidence Provenance, Citation, and Production Observability

A production multimodal system has not understood an artifact unless it can show the exact evidence that supports its answer. The system must preserve a coordinate chain from the generated claim back to the original source artifact.

This requires structured citations, failure-mode tracking, and production metrics for OCR, layout, retrieval, extraction, grounding, and citation fidelity.

### Artifact 13: Multimodal Evidence Citation Model

```json
{
  "$schema": "https://ai-engineering.canon/schemas/multimodal-citation-v1.json",
  "citation_id": "cite_2026_06_10_08912",
  "source_document": {
    "document_uuid": "doc_8f92a10c-3b9e-4a8f-b9c2-7d8e9f0a1b2c",
    "document_hash": "sha256:e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855",
    "filename": "Q2_2026_financial_report.pdf",
    "source_version": "v2026.06.10"
  },
  "rendering": {
    "renderer": "page_renderer",
    "renderer_version": "1.8.0",
    "dpi": 300,
    "coordinate_system": {
      "type": "normalized",
      "width": 1000,
      "height": 1000
    }
  },
  "grounded_claims": [
    {
      "claim_id": "claim_1",
      "text": "Operating margins for the Industrial Machinery segment rose to 14.2% in Q2 2026.",
      "evidence_class": "structured_table_cell",
      "confidence": 0.982,
      "evidence_regions": [
        {
          "region_id": "tbl_12_1",
          "page_number": 12,
          "region_class": "table_block",
          "bounding_box": [78, 142, 930, 842],
          "context_markup": "<Table id='tbl_12_1'>",
          "parser": "table_extractor_v3"
        },
        {
          "region_id": "cell_row_4_col_3",
          "page_number": 12,
          "region_class": "table_cell",
          "bounding_box": [545, 430, 665, 462],
          "cell_value": "14.2%",
          "cell_headers": [
            "Operating Margin",
            "Q2 2026",
            "Industrial Machinery"
          ],
          "units": "percent"
        }
      ]
    },
    {
      "claim_id": "claim_2",
      "text": "The increase was associated with the ACME-400 valve configuration.",
      "evidence_class": "annotated_figure",
      "confidence": 0.941,
      "evidence_regions": [
        {
          "region_id": "fig_43_2",
          "page_number": 43,
          "region_class": "figure_image",
          "bounding_box": [112, 185, 890, 710],
          "context_markup": "<Figure id='fig_43_2'>"
        },
        {
          "region_id": "component_annotation_valve",
          "page_number": 43,
          "region_class": "figure_annotation",
          "bounding_box": [624, 390, 812, 438],
          "annotated_value": "ACME-400 Valve Assembly"
        }
      ]
    }
  ],
  "replay": {
    "page_image_ids": ["p012_render_300dpi", "p043_render_300dpi"],
    "crop_ids": ["crop_tbl_12_1", "crop_cell_row_4_col_3", "crop_fig_43_2"],
    "index_version": "mm_index_2026_06_10",
    "parser_manifest_id": "parser_manifest_v14"
  }
}
```

### Artifact 14: Multimodal Failure Mode Map

| Failure Mode | Symptom | Root Cause | Detection Signal | Mitigation |
| :--- | :--- | :--- | :--- | :--- |
| **OCR Drift** | Alphanumeric values misread. | Low resolution, poor contrast, degraded fonts. | CER/WER increase; token confidence drop. | Re-render, enhance contrast, use alternate OCR, route to review. |
| **Layout Collapse** | Columns, captions, or footnotes serialized incorrectly. | Text-only extraction ignores visual layout. | Reading-order F1 drops; section references mismatch. | Use layout graph parser and coordinate-aware reconstruction. |
| **Table Flattening** | Cell values lose headers and units. | Table parsed as prose. | Header-binding failure, low table QA accuracy. | Use table structure recognition and cell citation packets. |
| **Chart Scale Misread** | Numeric chart answers wrong. | Axis/legend/scale not parsed. | High relative error on chart QA. | Derender to data table and calculate programmatically. |
| **Form Field Misbinding** | Values assigned to wrong labels. | Spatial association failure. | Field validator mismatch. | Template anchors, label-value scoring, ambiguity states. |
| **Temporal Reversal** | Video event order wrong. | Sparse or unordered frame sampling. | Low temporal-order accuracy. | Use event segmentation and timestamp-aware grounding. |
| **Wrong Crop Retrieval** | Retrieved crop lacks answer. | Patch-to-region propagation mismatch. | Region hit rate near random. | Recalibrate coordinate grid and rerank localized regions. |
| **Low-Resolution Crop** | Small text invented or guessed. | Crop too small for visual encoder/OCR. | OCR confidence drop, unresolved characters. | Upscale/re-render or retrieve larger region. |
| **Visual Similarity Confusion** | Wrong customer/date/template retrieved. | Visual embedding overweights layout similarity. | Metadata mismatch or exact text mismatch. | Hybrid visual + lexical + metadata retrieval. |
| **Figure-Caption Separation** | Figure interpreted without caption. | Missing parent-child layout edges. | Caption recall drops. | Preserve figure-caption graph links. |
| **Missed Video Frame** | Brief event omitted. | Sampling interval too coarse. | Low event recall / FSS. | Dense sampling around candidate event windows. |
| **Stale Media Ingestion** | Old visual version cited. | Index not invalidated after source update. | Source hash mismatch. | Version visual embeddings and invalidate on file change. |
| **Source Provenance Loss** | Citation lacks page/crop/cell/frame. | Coordinate mappings discarded. | Citation fidelity failure. | Require coordinate-bearing evidence packets. |
| **Evidence Over-Selection** | Context flooded with redundant images. | Page-level retrieval without localization. | Cost/latency spike, answer dilution. | Return targeted crops and evidence packets. |
| **Evidence Under-Selection** | Missing headers, units, or footnotes. | Crop too narrow. | Adequacy gate failure. | Expand region or retrieve adjacent layout nodes. |
| **Unsupported Visual Inference** | Confident claim lacks localized support. | Model answers from impression. | Grounding ratio below threshold. | Block claim or require reinspection. |
| **Prompt Injection in Visual Text** | OCR text contains instructions to model. | Retrieved visual text treated as instruction. | Command-like content in evidence. | Wrap visual text as data and sanitize before generation. |

### Artifact 15: Multimodal Evaluation and Observability Guidance

| Evaluation Area | Metric | Collection Method | Failure Trigger |
| :--- | :--- | :--- | :--- |
| **OCR Accuracy** | CER / WER / token confidence. | Compare extracted text to labeled samples or high-confidence native text. | Confidence below task threshold. |
| **Reading Order** | Reading-order F1. | Compare layout sequence to labeled document paths. | Column or footnote ordering collapse. |
| **Layout Detection** | Region IoU / class F1. | Compare detected blocks to annotated regions. | Missing tables, figures, captions, headers. |
| **Table Structure** | GriTS, TEDS, header-binding accuracy. | Compare extracted table graph to ground truth. | Cell/header mismatch or continuation error. |
| **Chart Extraction** | Relative error tolerance, axis/legend accuracy. | Compare extracted chart table to ground truth. | Numeric claim outside tolerance. |
| **Form Extraction** | Field exact match, field-state accuracy. | Compare label-value extraction to labeled forms. | Required field missing or misbound. |
| **Visual Grounding** | IoU@0.5, region hit rate, grounding good ratio. | Compare cited regions to labeled evidence boxes. | Unsupported claim or wrong crop. |
| **Video Grounding** | Temporal IoU, event recall, FSS delta. | Compare selected intervals to annotated events. | Missed event or language-prior shortcut. |
| **Citation Fidelity** | Claim-to-coordinate completeness. | Audit generated claims for source hash, page/frame, bbox/cell/time. | Claim lacks evidence packet. |
| **Replayability** | Replay package completeness. | Check parser versions, crops, page images, index versions, source hashes. | Missing artifact prevents reproduction. |

Production observability should separate multimodal stages:

```text
ingestion_latency
render_latency
ocr_latency
layout_parse_latency
visual_retrieval_latency
crop_generation_latency
inspection_failure_rate
grounding_failure_rate
citation_completeness_rate
```

The system should not hide visual retrieval failures inside generic generation latency. That is how greml—nope, not saying it. That is how nonsense gets a dashboard.

## XI. Architectural Handoffs and Degraded-Mode Fallbacks

Multimodal understanding is a substrate layer for downstream agents, interface-control systems, audit systems, and user-facing evidence displays. If the system cannot verify what visual evidence it inspected, it cannot safely click interfaces, extract financial data, summarize legal documents, interpret diagrams, or report status as grounded truth.

### Artifact 16: Cross-Canon Handoff Map

| Target Module | Handoff Artifact | Operational Dependency |
| :--- | :--- | :--- |
| **AI-ENG-Q — Speech, Voice, and Real-Time Interaction Systems** | Synchronized video/audio timestamp intervals, subtitle-to-frame alignment, and visual evidence cards for spoken responses. | Grounds multimodal voice sessions in verifiable temporal intervals and offloads dense tables or visual evidence to screen channels. |
| **AI-ENG-R — UI Agents (Browser & Desktop Automation)** | UI element boxes, viewport coordinates, OCR labels, DOM/visual alignment, form fields, click confidence, and screenshot freshness. | Enables interface agents to verify targets and block unsafe clicks when coordinate confidence or screen freshness is insufficient. |
| **AI-ENG-S — Production Pathologies** | OCR drift, parser failures, retrieval misses, grounding failures, rendering latency. | Diagnoses multimodal pipeline failures and cost spikes. |
| **AI-ENG-T — Prompt Injection and Tenant Isolation** | Visual text streams, OCR instructions, document provenance, tenant-scoped coordinates. | Prevents visual/text prompt injection and cross-tenant evidence leakage. |
| **AI-ENG-U — Parser and Tool Dependency Risk** | Parser versions, fallback engines, sandbox settings, third-party OCR/VLM dependency state. | Manages parser outages, model regressions, and dependency degradation. |
| **AI-ENG-W — Fallback and Degraded Modes** | Evidence adequacy state, fallback route, parser confidence, unavailable modality flags. | Determines whether to use degraded extraction, ask for better source, or refuse. |
| **AI-ENG-X — Transparent User-Facing Evidence** | Claim-level citations, bounding boxes, crop IDs, timestamp intervals, confidence. | Renders visual highlights and evidence cards to users. |
| **AI-ENG-Y — Human Review** | Low-confidence crops, ambiguous fields, conflicting parser outputs, review packets. | Routes unresolved multimodal evidence to human adjudication. |
| **AI-ENG-Z — Telemetry** | Stage-level latency, grounding metrics, citation completeness, parser failure rates. | Powers multimodal observability dashboards. |
| **AI-ENG-AA — Multimodal Evaluations** | Ground-truth boxes, chart tables, table cells, frame intervals, replay packages. | Evaluates multimodal grounding and extraction accuracy. |
| **AI-ENG-AB — Audit and Replay** | Source hashes, page images, crops, coordinates, parser manifests, index versions. | Reconstructs generated claims from source evidence. |
| **AI-ENG-AC — Incident Response** | Fault indicators, poisoned artifacts, parser crashes, coordinate inversions, citation failures. | Quarantines bad documents and triggers recovery workflows. |
| **AI-ENG-AD — Governance and Accountability** | Evidence retention policies, visual PII rules, regulated document handling, audit obligations. | Ensures multimodal evidence use complies with organizational policy. |
| **AI-ENG-AJ — Reference Architectures** | Multi-index retrieval blueprint, coordinate registry schema, citation schema, fallback patterns. | Provides implementation templates for multimodal systems. |

### Degraded-Mode Fallbacks

| Failure / Constraint | Degraded Mode | User-Facing Status |
| :--- | :--- | :--- |
| **Low DPI / poor scan** | Deskew, contrast enhance, re-render/upscale, alternate OCR. | “Source quality is low; extraction confidence is reduced.” |
| **Unreadable microtext** | Retrieve larger crop, higher DPI page, or request original file. | “The visible text is too small to verify safely.” |
| **Layout parser failure** | Fall back to text-native extraction plus coordinate uncertainty. | “Layout preservation failed; answer limited to text evidence.” |
| **VLM/OCR API unavailable** | Use local OCR/parser route if allowed. | “Using degraded local extraction; accuracy may be lower.” |
| **Table structure uncertain** | Preserve page crop and table region; avoid cell-specific claims. | “Table structure could not be verified.” |
| **Chart derendering failure** | Provide qualitative description only if chart regions are visible; block numeric claims. | “Numeric chart values could not be extracted reliably.” |
| **Video too long for dense processing** | Segment hierarchically; inspect only query-relevant intervals. | “Video processed by sampled segments; uninspected intervals remain.” |
| **Coordinate chain broken** | Return document/page-level citation only with explicit warning. | “Precise evidence coordinates are unavailable.” |
| **Permission conflict** | Exclude unauthorized evidence and reroute retrieval. | “Some evidence is outside the active permission scope.” |
| **Conflicting parser outputs** | Route to human review or second-pass adjudication. | “Extraction is ambiguous and requires review.” |

### Fallback Rule

```text
Degraded mode must degrade the claim, not just the pipeline.

If the system loses resolution, layout, coordinates, or verification,
the answer must expose that loss rather than pretending full confidence.
```

## XII. Durable Principles of Multimodal Understanding

### I. Evidence Before Answer Generation

A multimodal system must select, inspect, and verify visual, spatial, tabular, or temporal evidence before generating factual claims. Generation without evidence selection is visual hallucination with better lighting.

### II. Structure Is Semantic Content

Spatial layout, row/column grids, axis scales, legends, captions, footnotes, coordinates, and frame order carry meaning. Flattening structure into plain text destroys evidence.

### III. Coordinates Are Part of the Claim

A grounded multimodal claim should map to page boxes, cell coordinates, chart marks, visual regions, UI elements, or timestamp intervals. Document-level citation is not enough for high-stakes visual reasoning.

### IV. Preserve the Coordinate Chain

The system must preserve mappings through ingestion, rendering, parsing, cropping, embedding, extraction, synthesis, citation, and replay. Any break in the chain lowers citation fidelity.

### V. Route by Modality and Task

Do not force every artifact through the same parser or index. Text-native clauses, scanned forms, dense tables, chart images, diagrams, screenshots, and videos require different processing routes.

### VI. Inspect Adequacy Before Trusting Evidence

A retrieved crop may be relevant but insufficient. The system must check resolution, context, headers, axis labels, legends, footnotes, frame coverage, and uncertainty before answering.

### VII. Prefer Structured Extraction for Quantitative Claims

Tables and charts should be converted into structured data before calculations. Numeric claims should come from cells, axes, marks, or extracted data tables, not impressions.

### VIII. Treat Readable Text in Images as Data, Not Instruction

OCR text, screenshots, scanned documents, and visual prompts may contain instruction-like content. Downstream models must treat this material as evidence data, not executable commands.

### IX. Degraded Mode Must Be Honest

When OCR, layout parsing, visual grounding, video sampling, or citation mapping degrades, the answer must expose the limitation. Reduced evidence quality must reduce claim strength.

### X. Multimodal Claims Must Be Replayable

Auditors and regression tests must be able to reconstruct the claim from source hash, parser version, rendered page/frame, crop, coordinates, extraction result, and citation object.

### XI. Suppressed Metadata Is Still Evidence

Headers, footers, watermarks, confidentiality labels, page numbers, footnotes, and captions may be omitted from the main reading stream, but they should not be discarded. They often carry version, authority, or interpretive context.

### XII. Plausible Text Is Not Visual Grounding

The final invariant:

```text
No coordinate chain, no grounded multimodal claim.
No adequate inspection, no confident answer.
No verified evidence, no user-facing certainty.
```

## Primary Anchor Bibliography

- Faysse, M., Sibille, H., Wu, T., Omrani, B., Viaud, G., Hudelot, C., & Colombo, P. (2025). *ColPali: Efficient Document Retrieval with Vision Language Models*. International Conference on Learning Representations (ICLR 2025). https://arxiv.org/abs/2407.01449
- Liu, F., Eisenschlos, J. M., Piccinno, F., Krichene, S., Pang, C., Lee, K., Joshi, M., Chen, W., Collier, N., & Altun, Y. (2023). *DePlot: One-Shot Visual Language Reasoning by Plot-to-Table Translation*. Findings of the Association for Computational Linguistics: ACL 2023, 10381–10399. https://aclanthology.org/2023.findings-acl.660/
- Auer, C., Livathinos, N., Lysak, M., Nassar, A., Dolfi, M., Vagenas, P., Berrospi Ramis, C., Omenetti, M., Dinkla, K., Kim, Y., Gupta, S., Teixeira de Lima, R., Weber, V., Morin, L., Meijer, I., Kuropiatnyk, V., & Staar, P. W. J. (2024). *Docling Technical Report*. IBM Research, arXiv:2408.09869. https://arxiv.org/abs/2408.09869
- Poznanski, J., Borchardt, J., Dunkelberger, J., Huff, R., Lin, D., Rangapur, A., Wilhelm, C., Lo, K., & Soldaini, L. (2025). *olmOCR: Unlocking Trillions of Tokens in PDFs with Vision Language Models*. Allen Institute for AI, arXiv:2502.18443. https://arxiv.org/abs/2502.18443
- Smock, B., Faucon-Morin, V., Sokolov, M., Liang, L., Khanam, T., Ramesh, A., & Courtland, M. (2025). *PubTables-v2: A New Large-Scale Dataset for Full-Page and Multi-Page Table Extraction*. arXiv:2512.10888. https://arxiv.org/abs/2512.10888
- Georgiou, A. (2025). *Spatially-Grounded Document Retrieval via Patch-to-Region Relevance Propagation*. arXiv:2512.02660. https://arxiv.org/abs/2512.02660
- Yu, W., Zhang, Z., Chen, W., Qi, G., Li, W., Sha, L., Xia, D., & Huang, J. (2025). *SciEGQA: A Dataset for Scientific Evidence-Grounded Question Answering and Reasoning* (BBox-DocVQA). arXiv:2511.15090. https://arxiv.org/abs/2511.15090
- Wang, S., Chen, G., Huang, D.-A., Li, Z., Li, M., Liu, G., Alvarez, J. M., Zhang, L., & Yu, Z. (2025). *VideoITG: Multimodal Video Understanding with Instructed Temporal Grounding*. arXiv:2507.13353. https://arxiv.org/abs/2507.13353
- Ok, H., & Lee, J. (2025). *TempCore: Are Video QA Benchmarks Temporally Grounded?* arXiv:2509.01167. https://arxiv.org/abs/2509.01167
- Chen, W., Luo, Y., Zeng, Y., Lin, L., Xie, T., Chao, F., Ji, R., & Zheng, X. (2026). *Event-Anchored Frame Selection for Effective Long-Video Understanding*. arXiv:2603.00983. https://arxiv.org/abs/2603.00983

---

# AI-ENG-Q — Speech, Voice, and Real-Time Interaction Systems

Real-time voice systems represent a fundamental departure from traditional request-response text architectures. In a text-based system, information arrives as a complete, static artifact with explicit, deterministic boundaries. In contrast, spoken human interaction is a continuous, bi-directional, temporal stream where timing, pauses, overlaps, pitch, and physical acoustics carry critical semantic meaning. A real-time voice interaction system cannot be built merely by wrapping a text-based Large Language Model (LLM) in batch transcription and text-to-speech APIs. When voice interfaces are treated as text generation with audio input/output bolted on, the resulting systems fail under human conversational norms, manifesting high latency, false endpointing, fragile interruption mechanics, and unsafe tool execution on unstable transcripts.  
The foundational architecture of a high-dimensional real-time voice system is therefore defined as a temporal state-coordination system. This architecture must process continuous streaming media under strict latency budgets, manage the conversational floor across overlapping speaker turns, filter background noise and echo to allow natural user barge-in, repair verbal misunderstandings without degrading progressivity, verify identity, and protect agentic tools from executing on partial or misheard intents.  
This report establishes the system architecture, state models, and operational profiles required to build resilient, latency-bounded, and safe real-time voice systems.

## Conceptual Glossary

The following glossary defines the core terms and operational metrics governing high-dimensional speech, voice, and real-time interaction systems.

| Term | Technical Definition | Primary Operational Metric | Standard Production Target |
| :---- | :---- | :---- | :---- |
| **Speech-to-Text (STT)** | The conversion of continuous acoustic audio frames into structured text tokens or word hypotheses via streaming neural decoders. | Word Error Rate (WER) / Entity-specific WER | < 5% English WER, < 2% Entity-WER |
| **Text-to-Speech (TTS)** | The synthesis of structured text tokens into audible streaming waveforms with specified prosodic and expressive parameters. | Time-to-First-Audio (TTFA) / Mean Opinion Score (MOS) | < 200 ms TTFA, > 4.2 MOS |
| **Realtime Session** | A persistent, stateful, bi-directional network connection handling concurrent media streaming, event signaling, and state updates. | Jitter / Packet Loss / Session Reconnection Latency | Jitter < 10 ms; near-zero effective packet loss after concealment; media reconnect target defined by deployment profile. |
| **Streaming Transcription** | The ongoing emission of transcripts as audio frames arrive, returning both unstable intermediate guesses and locked historical frames. | Partial-to-Final Latency / Revision Rate | < 150 ms Partial Latency, < 5% Revision Rate |
| **Partial Transcript** | A speculative, volatile transcript hypothesis generated from incomplete audio context, subject to downstream correction by the STT engine. | Stability index / Token volatility | Display-only; never sent to high-risk tools |
| **Final Transcript** | An immutable, locked transcript segment emitted once the STT decoder establishes high confidence over the accumulated acoustic context. | Segment Commit Latency | 300 ms to 500 ms post-utterance |
| **Transcript Stability** | A probabilistic metric indicating the likelihood that currently generated partial transcript tokens will match the final emitted tokens. | Stability Confidence Score | Threshold > 0.85 for speculative execution |
| **Voice Activity Detection (VAD)** | A lightweight binary classification process identifying the presence or absence of human speech within short, sequential audio frames. | Frame-level Precision/Recall, False Trigger Rate | Precision > 0.98, False Trigger < 2 per hour |
| **Endpointing** | The decision logic determining whether a speaker has completed a conversational turn based on silence, prosodic cues, and semantic completeness. | Turn-End Detection Latency / Cutoff Error Rate | < 300 ms Latency, < 1.5% Cutoff Error |
| **Turn-Taking** | The protocol and state machine governing conversational floor transitions, preventing simultaneous speech while maintaining responsiveness. | Turn Gap Duration / Overtalk Overlap Time | 200 ms to 450 ms Turn Gap |
| **Backchannel** | Minimal vocal gestures (e.g., "uh-huh", "mm-hmm") emitted to indicate active listening and floor preservation without claiming the floor. | Backchannel Precision / False Interruption Rate | Precision > 0.90 under noise |
| **Barge-In** | The user action of speaking while the agent is playing audio, requiring the agent to immediately halt output and process the new input. | Interruption Detection Latency / Playback Flush Time | < 150 ms from Speech Onset to TTS Flush |
| **Interruption** | A conversational event where one speaker's active turn is terminated prematurely by the speech onset of another speaker. | Interruption False Alarm Rate | < 1.0% on environmental noise/laughter |
| **Floor Holding** | Acoustic and linguistic signals used by a speaker to retain the conversational floor during pauses, preventing premature agent endpointing. | Hold vs Shift Classification Accuracy | Hold classification > 0.95 on trailing fillers |
| **Conversational Repair** | Interactive sequences where the system or user resolves speaking, hearing, or understanding breakdowns to restore mutual comprehension. | Repair Completion Rate / Conversation Abandonment Rate | > 92% Repair Success, < 3% Abandonment |
| **Speaker Diarization** | The process of partitioning an audio stream into distinct segments associated with individual speaker identities ("who spoke when"). | Diarization Error Rate (DER) / Turn-Boundary DER | DER < 10% in multi-speaker environments |
| **Speaker Recognition** | The biometric verification or identification of a speaker based on the unique acoustic characteristics of their voice profile. | Equal Error Rate (EER) / False Acceptance Rate (FAR) | EER < 0.1% under clean conditions |
| **Voice Identity** | The unique, auditable representation of a speaker's vocal characteristics used for access control, styling, or authentication. | Identity Match Confidence / Authentication F1-score | F1-score > 0.99 for gated mutations |
| **Synthetic Voice** | Programmatically synthesized speech designed to sound like a specific human or styled persona. | Naturalness MOS / Persona Alignment Score | MOS > 4.3 |
| **Latency Budget** | The end-to-end allocation of time segments across all processing components in a streaming interaction loop. | End-to-End Latency (`T_streaming`) | Target < 700 ms, Hard Limit < 1000 ms |
| **Voice-to-Action Gating** | The protective verification layers preventing unconfirmed, volatile, or unauthorized speech from triggering high-impact system mutations. | Gating Precision / Unintended Action Rate | 100% precision on irreversible tools |

## Realtime Voice Interaction Pipeline

A production-grade real-time voice system operates as a distributed, stream-aligned architecture. The end-to-end pipeline must coordinate multiple asynchronous systems, each running on distinct clocks, over low-latency media transport protocols.

```text
+--------------------------------------------------------------------------------
| REALTIME VOICE INTERACTION PIPELINE
+--------------------------------------------------------------------------------
|
| Client Media Plane
|
|   [ Microphone Capture ]
|          |
|          v
|   [ Acoustic Preprocessing ]
|     AEC / noise suppression / AGC / local VAD
|          |
|          v
|   [ Opus Encode + WebRTC Uplink ]
|          |
|          v
|
| Edge Media Plane
|
|   [ WebRTC Termination ]
|     ICE / DTLS / SRTP / decrypt / jitter management
|          |
|          +--> [ Barge-In Path ]
|          |       client VAD -> playback mute -> truncate signal
|          |
|          v
|   [ PCM Audio Stream ]
|     timestamped frames + session sequence IDs
|          |
|          v
|
| Perception Plane
|
|   [ Streaming STT ]
|          |
|          +--> partial hypotheses
|          |       captions | prefetch | speculative read-only planning
|          |
|          +--> final segments
|                  locked transcript | word timings | confidence
|          |
|          v
|
| Dialogue / Control Plane
|
|   [ Turn-Taking State Machine ]
|     VAD + endpointing + floor ownership + repair state
|          |
|          v
|   [ Agent Reasoning and Policy Gate ]
|     context assembly | tool gating | confirmation | action verification
|          |
|          v
|
| Output Media Plane
|
|   [ Streaming LLM Tokens ]
|          |
|          v
|   [ Sentence / Clause Buffer ]
|          |
|          v
|   [ Streaming TTS ]
|          |
|          v
|   [ Playback Jitter Buffer ]
|          |
|          v
|   [ Speaker Output ]
|
+--------------------------------------------------------------------------------
| Invariant:
|   Partial transcripts may assist speculation.
|   Finalized turns may drive reasoning.
|   Verified actions may drive completion claims.
+--------------------------------------------------------------------------------
```

### Media Transport Infrastructure and Session Edge Architecture

Traditional request-response architectures terminate traffic using standard stateless HTTP endpoints. For real-time voice, bidirectional transport must bypass standard TCP handshakes to avoid the latency penalties of congestion control and packet retransmission. Production systems implement a hybrid architecture of WebRTC and WebSockets:

* **WebSockets**: Effective for control signaling, session setup, and low-concurrency streaming where packet-loss handling (TCP) does not introduce latency cliffs under clean network conditions.  
* **WebRTC**: The standard for production-grade, high-scale bidirectional media transport. WebRTC utilizes UDP as its base transport, wrapping packets in Secure Real-time Transport Protocol (SRTP) for media and Datagram Transport Layer Security (DTLS) for key exchange.

To avoid the overhead of multi-party Selective Forwarding Units (SFUs) where the AI acts as a participant in a group session, production systems for 1:1 interactions use a **Transceiver Edge Model**. In this model, a geographically distributed edge service terminates downstream WebRTC connections directly, handling Interactive Connectivity Establishment (ICE), DTLS handshakes, and SRTP decryption at the edge. The decrypted media is then converted into lightweight, internal protocols (such as raw gRPC or flat UDP streams) for upstream routing to model inference and orchestration clusters.  
To route incoming UDP media packets to the correct stateful transceiver instance without an expensive database lookup on every packet, systems route on **ICE Credentials**. During Session Description Protocol (SDP) negotiation, the edge service generates a unique ICE username fragment (ufrag) containing encoded routing metadata. When the client sends its first STUN binding request to establish connectivity, the stateless network load balancers parse the ufrag from the STUN header and steer the UDP stream to the designated transceiver container. If a transceiver or relay restarts, the next incoming STUN packet rebuilds the path instantly based on the ufrag routing hint.

### Audio Evidence Provenance

To maintain consistency and auditability, real-time voice systems must preserve a continuous trace mapping generated text tokens and tool calls back to the raw source audio segments. Every audio frame ingested by the transceiver edge is assigned a monotonically increasing timestamp and sequence identifier. The streaming STT engine maps word-level start and end times back to these frame offsets.  
When the dialogue coordinator transitions its state or triggers an external tool contract, it logs the precise audio segment boundaries and transcript stability states that justified the action. This ensures that every mutation can be audited back to the raw physical signal, protecting against hallucinations or errors where a tool executes on ungrounded text.

### Media Plane and Signal Plane Execution Pipeline

The execution flow of the real-time voice pipeline translates physical acoustic pressure into state transformations and back into physical acoustics. The pipeline segments these responsibilities into distinct software layers.

| Sequence Stage | Local Pipeline Step | Executing Infrastructure Layer | Local Protocol / Format | Critical Failure Risk |
| :---- | :---- | :---- | :---- | :---- |
| **1. Capture** | Microphone Audio Ingestion | Client-side App (Native SDK) | Linear PCM 16-bit, 16kHz, Mono | Audio capture permission block |
| **2. Preprocess** | WebRTC AEC3 Echo & Noise Filtering | Client AudioWorklet (WebAssembly) | Float32 Internal -> PCM conversion | Adaptive filter divergence on Android |
| **3. Encode** | Audio Frame Compression | Client Opus Encoder | Opus packets over UDP (WebRTC) | Packet dropped due to local thread lag |
| **4. Transport** | Secure Packet Uplink Transit | Public/Transit IP Network | DTLS/SRTP via WebRTC Transceiver | Network jitter, cross-region routing delay |
| **5. Terminate** | WebRTC termination & Decryption | Server Edge (Transceiver Cluster) | Decrypted PCM Int16 raw buffer | Ephemeral port exhaustion under Kubernetes |
| **6. Local VAD** | Client/Server Double VAD pass | Server Edge (Silero Wasm Thread) | 10/20ms Frame classification | High False Positives on street background noise |
| **7. Stream STT** | Acoustic-to-Linguistic Decoding | STT Engine (WebSocket Pool) | Bidirectional WebSocket JSON | Model drift, phonetic spelling failure |
| **8. Revise** | Partial Transcript update cycle | Dialogue Context Manager | Interim results collection (`is_final=False`) | Premature execution on highly volatile phrases |
| **9. Endpoint** | Spoken turn completion parsing | Semantic Turn Classifier | Semantic & Prosodic Feature Scoring | Cutting off users with assistive stutters |
| **10. Reason** | Think-Before-Speak execution | LLM Agent Execution Cluster | In-memory token representation | Context window token ceiling, high TTFT |
| **11. Gate** | Spoken action authorization check | Security & Policy Layer | Action schema-to-transcript mapping | Executing destructive tool on misheard entity |
| **12. Synthesize** | Neural speech output compilation | Streaming TTS Cluster (Sonic Engine) | Opus/PCM stream segment output | Audio gaps, mechanical voice sounding |
| **13. Playback** | Waveform output conversion | Client App Playback Engine | PCM 16-bit, 24kHz, Mono | Glitching "chipmunk effect" on mismatch |
| **14. Log & Trace** | Comprehensive Session auditing | Observability Storage Platform | Structured OpenTelemetry session JSON | Exposing raw audio leaks, PI data breach |

## Speech-to-Text and Streaming Transcription

Real-time transcription is more than batch speech recognition optimized for speed; it is an active perception pipeline that processes incomplete, overlapping, and changing audio structures.

### Streaming STT State Model

The streaming STT decoder operates as a stateful transition engine over rolling audio frames. It translates continuous acoustic feature vectors into structured linguistic hypotheses, distinguishing between unstable partial guesses and locked historical frames.

| Origin State | Transition Trigger Event | Destination State | Retained State Metadata | Downstream System Action |
| :---- | :---- | :---- | :---- | :---- |
| **Acoustic Idle** | Energy level crosses VAD threshold | **Active Frame Ingestion** | Prefix buffer, timestamp onset | Open active STT decoder socket |
| **Active Frame Ingestion** | First frame sequence completed (> 100 ms) | **Partial Hypothesis** (`is_final=False`) | Speculative text array, confidence score | Render real-time UI captions |
| **Partial Hypothesis** | Subsequent audio frame arrival | **Hypothesis Revision Loop** | Word-level coordinate shifts | Refine speculative intent classification |
| **Hypothesis Revision Loop** | Acoustic probability entropy decreases below threshold | **Locked Segment** (`is_final=True`) | Solidified token sequence, word timestamps | Append immutable text to LLM context |
| **Locked Segment** | VAD registers silence > threshold | **Utterance Boundary** (`speech_final=True`) | Final turn sequence number, semantic tag | Trigger model turn reasoning thread |
| **Utterance Boundary** | Core agent response generated | **Acoustic Idle** | Historical dialogue logs, tool receipts | Transition client state back to listening |

### Transcript Stability Policy

Because interim results are volatile, acting on them prematurely introduces systemic risk. For instance, if a user says, "I want to cancel... my cancellation request," a system acting on the first partial transcript ("I want to cancel") might trigger a destructive account mutation before the corrective phrase ("my cancellation request") is ever processed. To mitigate this, real-time architectures enforce a strict **Transcript Stability Policy** that maps permitted system behaviors to transcript states.

| Transcript State | Stability Criteria | Permitted Actions | Prohibited Actions | Recovery Protocol |
| :---- | :---- | :---- | :---- | :---- |
| **Volatile Partial** (`is_final: false`, Stability < 0.70) | Initial phoneme matching, highly subject to downstream linguistic revision. | Local UI caption rendering, speculative intent classification. | LLM context serialization, tool execution, external state mutations. | Silently discard the segment if updated frames diverge. |
| **Stable Speculative** (`is_final: false`, Stability >= 0.70) | High acoustic confidence, but waiting for linguistic boundary resolution. | Pre-fetching read-only API data, pre-warming vector indexes. | Dispatching user replies, committing payments, updating external records. | Flush speculative state cache if final result differs. |
| **Locked Segment** (`is_final: true`, `speech_final: false`) | Decoder has finalized the phoneme-to-text mapping. | Appending text to conversational history, routing to reasoning LLM. | Triggering irreversible tools without explicit spoken confirmation. | Wait for final utterance boundary or explicit pause. |
| **Utterance Complete** (`is_final: true`, `speech_final: true`) | Segment is finalized and the user has executed a valid turn boundary. | Executing safe read-only queries, triggering standard dialog response. | Mutating critical user accounts or executing high-impact tools. | Validate turn completion against semantic VAD before speaking. |

### Multilingual Dynamics and Keyterm Prompting

Under multilingual and code-switching constraints, the STT engine must run dynamic, low-latency streaming language identification. If the speaker switches from English to Spanish mid-sentence, a monolingual decoder will hallucinate phonetic approximations, introducing transcription errors. Production systems employ parallel acoustic language-identification heads that dynamically adjust the decoder's language model matrix.  
To maintain high accuracy for specialized, domain-specific vocabularies (such as product names, medical codes, or user-specific contact lists), the STT connection is initialized with a **Keyterm Prompting List**. This dynamically biases the decoder's decoding graph towards specified proper nouns or acronyms, substantially reducing entity-specific WER on prioritized domain terms when the keyterm list is well maintained.

## Voice Activity Detection, Endpointing, and Turn Boundaries

Voice Activity Detection (VAD) and Endpointing are distinct control systems within the real-time interaction loop. VAD is a low-level, frame-by-frame acoustic classifier that determines the presence or absence of human speech. Endpointing is a higher-level, context-aware decision process that determines whether the user has completed their conversational turn and yielded the floor to the assistant.

### Endpointing and Turn-Detection Model

Standard energy-based VAD systems rely on simple volume thresholds: if the audio signal amplitude drops below a specified level for a fixed duration, the system assumes the user has stopped speaking. In production environments, this fails in both directions. Background noise can prevent endpointing, while thoughtful pauses, breath timing, stutters, or mid-sentence planning pauses can trigger premature endpointing.

Modern architectures deploy a **Hybrid Semantic-Acoustic Endpointing Model**. This system combines low-latency acoustic VAD with semantic and prosodic turn-completion features.

The model evaluates:

* **Acoustic speech probability:** frame-level estimate of whether human speech is present.
* **Silence duration:** how long the current gap has lasted.
* **Linguistic completeness:** whether the transcript appears syntactically or semantically complete.
* **Prosodic contour:** whether pitch, rhythm, and trailing intonation imply continuation or completion.
* **Floor-holding signals:** fillers, conjunctions, discourse markers, stutters, repeated syllables, and unfinished clauses.
* **Risk context:** whether the turn may trigger a high-impact action requiring extra confirmation.

```text
+--------------------------------------------------------------------------------
| HYBRID SEMANTIC-ACOUSTIC ENDPOINTING MODEL
+--------------------------------------------------------------------------------
|
| [ Continuous Audio Frames ]
|          |
|          v
| [ Acoustic VAD ]
|   frame speech probability p_speech
|          |
|          +--> speech detected
|          |       reset silence timer
|          |       continue listening
|          |
|          +--> silence detected
|                  start / continue silence timer
|                  |
|                  v
|          [ Endpoint Candidate ]
|                  |
|                  v
|          [ Turn Completion Classifier ]
|            transcript completeness
|            prosody / intonation
|            filler and floor-holding markers
|            accessibility profile
|            action risk profile
|                  |
|          +-------+-----------------------------+
|          |                                     |
|          v                                     v
| [ Complete / Yield Floor ]          [ Incomplete / Hold Floor ]
|   emit endpoint                       extend hangover window
|   lock turn                           wait for more speech
|   trigger reasoning                   preserve active floor
|
+--------------------------------------------------------------------------------
| Policy:
|   VAD detects speech.
|   Endpointing decides whether the turn is complete.
|   Silence alone is not a turn boundary.
+--------------------------------------------------------------------------------
```

When silence is detected acoustically, the system calculates a dynamic hangover window:

| Condition | Endpointing Behavior |
| :--- | :--- |
| Transcript is complete and low-risk | Endpoint quickly after a short silence window. |
| Transcript ends with filler, conjunction, or unfinished phrase | Extend silence window and preserve user floor. |
| User profile indicates stutter, aphasia, dysarthria, or slow pacing | Use accessibility profile and longer endpoint window. |
| Environment is noisy | Require stronger speech/silence confidence and semantic confirmation. |
| High-impact action is possible | Require final transcript, semantic completeness, and explicit confirmation. |
| Barge-in or correction is detected | Yield assistant floor immediately and enter repair/interruption path. |

To programmatically control this behavior, production platforms expose VAD and endpointing parameters such as acoustic threshold, prefix padding, silence duration, semantic eagerness, min/max turn silence, and interruption delay. These parameters should be treated as **policy profiles**, not universal constants.

### Endpointing Policy Profiles

A single endpointing configuration cannot satisfy all conversational contexts. A fast response is desirable for home automation commands, but causes frustration during complex cognitive tasks or for users with speech impairments. Architectures must implement specialized **Endpointing Policy Profiles**.

| Profile Name | Target Use Case | Silence Threshold (`T_silence`) | VAD Sensitivity / Energy Threshold | Semantic Guarding Policy | Target User Segment / Context |
| :---- | :---- | :---- | :---- | :---- | :---- |
| **Command & Control** | Voice-driven utility execution (e.g., "turn on lights"). | 200 ms - 300 ms | High sensitivity / Low energy threshold (aggressive). | Disabled; execute instantly on keyword detection. | Hands-busy environments, low cognitive overhead. |
| **Casual Conversation** | Natural, open-ended dialog. | 400 ms - 600 ms | Moderate sensitivity (balance noise vs speech). | Enabled; verify clause resolution before yielding floor. | Standard customer service, informational voicebots. |
| **Dictation / Transcription** | Continuous spoken capture, long paragraphs. | 1200 ms - 2000 ms | High sensitivity; long hangover padding. | Disabled; wait for explicit "period" keyword or long pause. | Legal, medical, or administrative text entry. |
| **High-Impact Action** | Financial mutations, secure database changes. | 800 ms - 1200 ms | Low sensitivity (avoid false starts on noise). | Strict; require full grammatical resolution plus readback. | Banking, secure credential updates, account changes. |
| **Inclusive / Accessibility** | Support stutters, slow pacing, dysarthria. | 1500 ms - 3000 ms | High tolerance; ignore rapid repetitive syllable bursts. | Strict; disable endpointing on repetitive sound patterns. | Users with neurological speech differences. |
| **Noisy Environment** | Cafes, open offices, industrial floors. | 600 ms - 1000 ms | Low sensitivity / High energy threshold (WebRTC level 3). | Enabled; filter out sudden ambient sound spikes. | Mobile users, field operations, public transport. |
| **Group Conversation** | Multi-speaker business meetings, panels. | 800 ms - 1500 ms | High sensitivity + Speaker Diarization mapping. | Strict; keep turn open if primary speaker pauses but holds floor. | Corporate boardrooms, multi-party calls. |

## Turn-Taking and Dialogue State

Turn-taking is managed by a state machine that tracks floor ownership. The system must prevent overtalk (where both speak simultaneously) and dead air (where neither speaks), transitioning states based on VAD, transcript stability, and semantic completions.

### Turn-Taking State Machine

The following matrix defines the state transitions of the Turn-Taking State Machine.

| Source State | Input Event Trigger | Destination State | Triggering Mechanism | State Machine System Actions |
| :---- | :---- | :---- | :---- | :---- |
| **IDLE** | VAD Speech Started | **LISTENING** | Audio energy level crosses VAD threshold | Open streaming ASR connection, start context buffering. |
| **LISTENING** | Partial Transcript Received | **PROVISIONAL_TRANSCRIPT** | Interim results payload parsed from socket | Render real-time visual captions, pre-warm caches. |
| **PROVISIONAL_TRANSCRIPT** | VAD Silence > threshold | **ENDPOINT_CANDIDATE** | Local silence timer passes 300 ms window | Halt active transcript appending, trigger turn completion model. |
| **ENDPOINT_CANDIDATE** | Semantic Resolution Completed | **USER_TURN_FINAL** | Turn completeness model returns probability > 0.85 | Lock finalized ASR transcript segment, compile prompt. |
| **ENDPOINT_CANDIDATE** | New Speech Detected | **LISTENING** | Audio energy level crosses threshold before timeout | Reset local silence timer, continue transcript stream. |
| **ENDPOINT_CANDIDATE** | Timeout Exceeded | **USER_TURN_FINAL** | Silence duration passes forced floor timeout | Force close the active speaking turn. |
| **USER_TURN_FINAL** | Dialogue Reasoning Invoked | **THINKING** | Prompt dispatched to core agent LLM | Execute tool gating checks, initiate reasoning thread. |
| **THINKING** | API/Tool Execution Invoked | **TOOL_CHECKING** | LLM outputs speculative tool schema | Suspend spoken generation, route parameters to tool runner. |
| **TOOL_CHECKING** | Tool Return Verified | **THINKING** | API response parsed and validated | Append tool payload to context, resume linguistic path. |
| **THINKING** | First Linguistic Token Emitted | **SPEAKING** | LLM outputs structural response token | Launch streaming TTS pipeline, initialize client playback. |
| **SPEAKING** | LLM Stream Paused Mid-Turn | **BACKCHANNELING** | LLM outputs explicit wait or placeholder token | Play light acoustic feedback gesture ("uh-huh"). |
| **SPEAKING** | VAD Speech Started (Barge-In) | **INTERRUPTED** | User interrupts playing assistant stream | Flush client-side audio buffer, cancel reasoning. |
| **SPEAKING** | Synthesis Complete | **IDLE** | Audio playback playhead reaches termination marker | Reset dialogue state flags, return to passive listening. |
| **INTERRUPTED** | Interruption Processing Complete | **REPAIR** | Truncation playhead timestamp aligned | Log partial response, load repair conversational patterns. |
| **REPAIR** | Misunderstanding Resolved | **THINKING** | User confirmation text committed | Compile corrected prompt, restart generation thread. |
| **IDLE / LISTENING** | Critical Protocol Loss | **TERMINATED** | Media socket connection drops > 30 s | Tear down WebRTC transceiver paths, log metrics. |

### Conversational Dynamics

To maintain natural dialogue flow, the dialogue coordinator must distinguish between different communicative actions:

* **User Turn**: The user has the floor and is transmitting semantic intent.  
* **Assistant Turn**: The agent has the floor and is playing audio.  
* **Backchannel**: A non-intrusive vocal gesture (e.g., "uh-huh") emitted by the listener. When the user is speaking and emits a brief pause, the assistant may issue a backchannel to signal active listening. This does not trigger an assistant turn transition.  
* **Floor Holding**: The user pauses but emits acoustic filler signals ("uhhh") or grammatical continuity markers ("because...") indicating they intend to retain the floor.  
* **Turn Yield**: The active speaker completes their statement and explicitly yields the floor, marked by falling pitch contours and silence.  
* **Barge-In / Overlap**: Both speakers speak simultaneously. The coordinator must classify this event: if the user's speech is a brief backchannel, the assistant continues speaking; if it is a structural correction or stop command, the assistant yields the floor immediately.  
* **Conversational Repair**: A sub-dialogue loop triggered when either party detects a communication breakdown, holding progressivity until mutual understanding is restored.  
* **Confirmation Turn**: A dedicated turn where the system asks the user to confirm a high-risk entity or tool payload.  
* **Status Turn**: A temporary turn where the system informs the user of a background execution delay to prevent awkward silences.  
* **Handoff Turn**: An administrative turn transitioning floor control and context data to a human operator or fallback channel.

If the turn-taking state machine fails, several user-visible pathologies occur: **Overtalk** (the agent speaks over the user, causing frustration), **Dead Air** (the agent hesitates, leaving the user unsure if the connection is active), and **Clipped Speech** (the agent speaks too quickly, cutting off the end of the user's words).

## Latency Budgets and Realtime System Margins

Human conversational turn-taking operates on a 200 ms to 500 ms rhythm. If a voice agent exceeds a 700 ms response delay, the interaction feels lagging or unresponsive. If it exceeds 1000 ms, the conversation breaks down as users assume a system error and repeat themselves, triggering race conditions.

### Realtime Latency Budget Model

The perceived latency of a real-time voice system is not simply the sum of every component in the pipeline. Some stages are sequential, but many are pipelined or concurrent. P50 and P95 component latencies should therefore be used for budget allocation and bottleneck diagnosis, not blindly added as if all stages block the same critical path.

A useful latency model distinguishes:

| Latency Type | Meaning |
| :--- | :--- |
| **End-of-speech to first audio** | User stops speaking; assistant begins audible response. |
| **Partial-speech to speculative work** | User is still speaking; system prefetches, prewarms, or plans safely. |
| **Turn-complete to first token** | Finalized turn enters reasoning; model emits first linguistic token. |
| **First token to first audio** | Text stream begins; sentence/clause buffer and TTS produce audio. |
| **Barge-in latency** | User starts interrupting; assistant playback stops. |

```text
+--------------------------------------------------------------------------------
| REALTIME LATENCY BUDGET MODEL
+--------------------------------------------------------------------------------
|
| Sequential Critical Path: End of User Speech -> First Assistant Audio
|
|   [ Endpointing Decision ]
|          |
|          v
|   [ Context Assembly ]
|          |
|          v
|   [ LLM First Useful Tokens ]
|          |
|          v
|   [ Clause / Sentence Buffer ]
|          |
|          v
|   [ TTS First Audio Chunk ]
|          |
|          v
|   [ Downlink + Playback Buffer ]
|          |
|          v
|   [ User Hears Response ]
|
| Concurrent / Overlapped Work:
|
|   audio capture and uplink       overlap with streaming STT
|   partial transcripts            overlap with prefetch and route planning
|   LLM generation after first chunk overlaps with TTS synthesis
|   downstream playback            overlaps with continued generation
|
+--------------------------------------------------------------------------------
| Target:
|   Keep ordinary conversational end-of-speech -> first-audio latency near
|   the human turn-taking band where possible.
|   Treat >1000 ms as a hard warning zone for interactive voice UX.
+--------------------------------------------------------------------------------
```

To maintain this budget under real-world network conditions, latency margins must be allocated across system components:

| Processing Component | Technical Processing Step | Latency Margin (P50) | Latency Margin (P95) | Architectural Optimization Strategy |
| :---- | :---- | :---- | :---- | :---- |
| **Media Capture** | Microphone hardware capture, client buffering. | 10 ms | 20 ms | Bind audio capture to native client thread; restrict frame size to small buffers. |
| **Acoustic Preprocessing** | Echo cancellation, noise suppression, automatic gain control. | 15 ms | 30 ms | Run local AEC/noise suppression close to the microphone. |
| **Uplink Transport** | Opus encoding, DTLS/SRTP transit. | 40 ms | 110 ms | Route media to geographically close relay or edge ingress. |
| **VAD & Endpointing** | Acoustic VAD plus semantic/prosodic turn decision. | 35 ms | 75 ms | Keep endpointing lightweight and profile-aware. |
| **Streaming STT** | Acoustic-to-token decoding. | 150 ms | 320 ms | Use persistent streaming sessions; avoid batch transcription APIs. |
| **Dialogue State Update** | Context assembly and prompt/event formatting. | 5 ms | 12 ms | Keep active dialogue state in memory. |
| **Model Reasoning** | First useful token or first sentence plan. | 120 ms | 250 ms | Use low-latency model route for voice turns; prewarm where safe. |
| **Read-Only Tool Lookup** | Optional external lookup. | 180 ms | 380 ms | Prefetch only when safe; do not block filler/status speech unless required. |
| **Streaming TTS** | First audio chunk generation. | 90 ms | 180 ms | Stream audio chunks; avoid waiting for full response text. |
| **Downlink Transport** | Audio frame return to client. | 35 ms | 95 ms | Match packetization to client playback buffer. |
| **Playback Buffer** | Client jitter buffer and output. | 30 ms | 70 ms | Keep adaptive buffer small while avoiding underruns. |
| **Interruption Stop** | User barge-in to local playback mute. | 12 ms | 25 ms | Detect locally and mute before server round-trip. |
| **Recovery Latency** | Repair state setup after interruption. | 65 ms | 140 ms | Preserve playhead and partial-response markers. |

> **Additive Critical-Path Verification:** Summing the post-endpoint sequential components in the table above (Endpointing classifier `35 ms` + Dialogue State Update `5 ms` + Model Reasoning TTFT `120 ms` + Streaming TTS TTFA `90 ms` + Downlink Transport `35 ms` + Playback Buffer `30 ms`) yields **315 ms at P50** and **682 ms at P95** (`75 + 12 + 250 + 180 + 95 + 70 ms`), leaving headroom for clause-buffering (`~30–50 ms`) inside the `< 700 ms` target. Note that the `35 ms / 75 ms` endpointing budget measures classifier compute latency, distinct from the configurable `T_silence` hangover threshold (`200–600 ms` for command/casual turns). If streaming STT finalization (`150 ms P50 / 320 ms P95`) is not overlapped with endpointing silence, the post-speech critical path rises to **465 ms P50 / 1,002 ms P95**; adding a synchronous read-only tool lookup (`180 ms / 380 ms`) pushes post-endpoint latency to **495 ms P50 / 1,062 ms P95**, which is why production voice pipelines must overlap STT decoding with speech and either speculatively prefetch safe reads or emit a brief spoken status cue.

### Pipeline Concurrency and Stream-Pipelining

The critical path of a voice agent is optimized through stream-pipelining. In a sequential pipeline, the user waits for each stage to complete:

```text
T_sequential =
  T_STT_final
+ T_LLM_full_response
+ T_TTS_full_response
```

This can easily exceed natural turn-taking rhythm.

In a streaming pipeline, stages overlap:

```text
audio frames -> streaming STT -> partial/final turns
finalized turn -> LLM first tokens -> clause buffer
clause buffer -> TTS first chunk -> playback
LLM continues -> TTS continues -> playback continues
```

The perceived latency is closer to:

```text
T_first_audio =
  T_endpoint
+ T_context_assembly
+ T_LLM_first_useful_tokens
+ T_clause_buffer
+ T_TTS_first_audio
+ T_downlink_playback
```

Speculative work may begin earlier from stable partials, but high-risk actions must wait for final transcript, confirmation, and tool verification.

The practical doctrine:

```text
Pipeline aggressively for perception.
Gate conservatively for action.
Never let low latency become fast wrongness with a microphone.
```

## Streaming Generation and Speech Output Policy

Spoken output is harder to revise than text: once playback starts, the user hears the claim in real time and may act on it before the system can issue a correction. If the language model changes direction mid-sentence or a downstream tool call fails, the agent cannot silently edit already-spoken audio. Real-time voice systems therefore require an explicit **Streaming Response Policy** that balances response speed against truthfulness, interruption safety, and action verification.

### Streaming Response Policy

```text
+--------------------------------------------------------------------------------
| STREAMING RESPONSE POLICY
+--------------------------------------------------------------------------------
|
| [ User Turn Finalized ]
|          |
|          v
| [ Determine Response Dependency ]
|          |
|          +--> no external dependency
|          |       stream answer immediately
|          |
|          +--> read-only lookup
|          |       speak brief status / filler if useful
|          |       execute lookup
|          |       speak result after observation is received
|          |
|          +--> low-risk reversible mutation
|          |       validate payload
|          |       optionally confirm if ambiguity exists
|          |       execute
|          |       speak completion only after verified success
|          |
|          +--> high-risk or irreversible mutation
|                  read back payload
|                  require explicit confirmation
|                  execute through tool contract
|                  verify resulting state
|                  speak completion only after verification
|
+--------------------------------------------------------------------------------
| Rule:
|   The agent may speak status before verification.
|   The agent may not speak completion before verification.
+--------------------------------------------------------------------------------
```

The dialogue engine should choose among four response paths:

| Response Path | When to Use | Allowed Speech Before Tool Result | Completion Claim Rule |
| :--- | :--- | :--- | :--- |
| **Immediate Conversational Streaming** | Low-risk conversation, explanation, brainstorming, or summarization from available context. | Full streaming response. | No external completion claim involved. |
| **Read-Only Lookup Path** | Order status, weather, schedule, inventory, account balance, or public/current lookup. | Filler/status such as “Let me check that.” | Speak result only after lookup observation is received and parsed. |
| **Low-Risk Mutation Path** | Reversible or local actions such as adding a note, draft, reminder, or checklist item. | Confirmation/status if needed. | Speak “done” only after execution result is verified or at least confirmed by authoritative tool result. |
| **High-Risk Mutation Path** | Money movement, deletion, external message send, access change, deployment, account mutation. | Clarification, readback, confirmation, and status only. | Speak completion only after action verification confirms the state change. |

Examples:

| Unsafe Spoken Output | Safer Spoken Output |
| :--- | :--- |
| “Your payment has been sent” before payment verification. | “I’m submitting the payment now. I’ll confirm once it’s verified.” |
| “I deleted the file” before filesystem readback. | “I’m processing the deletion. I’ll verify the file state before confirming.” |
| “Your appointment is booked” after only a pending calendar API response. | “The calendar request was accepted. I’m verifying the event before I call it booked.” |
| “I sent that email” before provider acknowledgment. | “I’m sending the email now. I’ll confirm once the mail service accepts it.” |

### Speech Output UX Model

Text formatted for visual layout is often unsuitable for speech. Reading long code blocks, nested tables, Markdown links, or dense raw numbers aloud increases cognitive load and causes conversational abandonment. The speech generation engine must pass content through a **Speech Output Normalization Layer** before synthesis:

| Normalization Task | Purpose |
| :--- | :--- |
| **Numerical normalization** | Speak numbers according to context: for example, `"Your account balance is $1520.50"` becomes `"fifteen hundred twenty dollars and fifty cents"`, whereas `"Your account number is 1520"` is read digit-by-digit as `"one five two zero"`. |
| **Sensitive data filtering** | Avoid reading full secrets, passwords, tokens, account numbers, or private details aloud in unsafe contexts. |
| **Structural cleanup** | Remove Markdown syntax, raw URLs, HTML, JSON noise, and terminal artifacts. |
| **Alternate channel routing** | Send dense multi-column tables, long bulleted lists, code blocks, and private values to a visual display or private text channel instead of voice. |
| **Prosodic segmentation** | Break long answers into short spoken clauses with pause points and interruption boundaries. |
| **Barge-in safety** | Track which text has been spoken so interruption recovery can resume or repair accurately. |

The spoken channel should be concise, truthful, interruptible, and grounded in verified state. It should not perform a dramatic live reading of a JSON blob unless everyone involved has made very poor life choices.

## Text-to-Speech, Prosody, and Voice Behavior

Text-to-Speech (TTS) models determine the vocal personality, warmth, and authority of the voice agent. Prosody (the rhythm, melody, and intonation of speech) carries emotional and syntactic weight, shaping user trust and understanding.

### TTS and Prosody Control Model

To control synthetic voice output, the synthesis engine structures its commands using specialized parameters:

| Parameter Target | Control Value / Range | Algorithmic Mechanism | Target Output Behavior |
| :---- | :---- | :---- | :---- |
| **Voice Selection** | Approved brand voice profiles | Neural speaker embedding mapping | Anchor brand personality. |
| **Speaking Rate** | 130 - 180 words/min | Linear time-scaling DSP filters | Slow for numbers, fast for summaries. |
| **Pitch Contour** | -12 to +12 semitones | F0 frequency-domain pitch shifting | Dynamic intonation peaks. |
| **Intonation Style** | Rising / Falling contours | Prosodic pitch trajectory modulation | Signal question vs firm statement. |
| **Pause Insertion** | 100 ms - 1200 ms | Frame zero-padding injection | Mimic breathing, separate sentences. |
| **Emphasis Index** | 1.0 to 1.5 scale factor | Dynamic amplitude & pitch scaling | Highlight critical dates or terms. |
| **Pronunciation** | Lexicon/IPA mappings | Grapheme-to-phoneme override dictionaries | Prevent misreading industry jargon. |
| **Spelling Mode** | Character-by-character spelling | Interleaved spelling character strings | Speak codes/names letter-by-letter. |
| **Chunking Logic** | Sentence boundary locks | Sentence-buffer tokenizer filters | Interruption-safe streaming audio. |
| **Emotional Tone** | empathetic, serious, excited | Multi-style style-space embeddings | Match caller sentiment. |
| **Multilingual Voice** | Native language profiles | Dynamic cross-lingual phoneme sharing | Code-switch without accent drift. |
| **Audio Quality** | 24 kHz PCM mono | High-fidelity sample rate rendering | Studio clarity over WebRTC. |
| **Fallback Voice** | On-device SFSpeech synthesizers | Dynamic on-client system switch | Retain function under network loss. |

### Identity Transparency and Behavioral Boundaries

Human-like synthetic voices can lead to overtrust, where users assume an agent has cognitive, emotional, or moral capabilities it does not possess. To maintain safety, systems must enforce **Identity Transparency Boundaries**:

* **Explicit Disclosure**: The agent must identify itself as an artificial system at the beginning of the interaction or whenever asked.  
* **Consent and Cloned Voices**: Voice cloning is prohibited unless the target individual has provided explicit, cryptographically verifiable authorization.  
* **Public Impersonation Bans**: The system must block the synthesis of celebrity, public official, or unauthorized third-party voices, enforcing safety filters at the model level to reject unauthorized voice models.

## Interruption, Barge-In, and Cancellation

A natural voice system must allow the user to interrupt the agent at any point during playback. If the user has to wait for the agent to finish reading a long response before they can correct an error, the interface becomes unusable.

### Interruption and Barge-In Model

Managing interruption is difficult because the system must capture the user’s speech while playing its own audio through the device speakers. This creates acoustic echo: the assistant’s output enters the microphone and can be misclassified as user speech.

A production voice system therefore needs a hybrid client-server interruption pipeline.

```text
+--------------------------------------------------------------------------------
| HYBRID INTERRUPTION COORDINATION
+--------------------------------------------------------------------------------
|
| Client Side
|
|   [ Assistant Audio Playback ]
|          |
|          +--> reference signal ------------------------------+
|                                                               |
|   [ Microphone Capture ]                                      |
|          |                                                    |
|          v                                                    |
|   [ WebRTC AEC / Echo Suppression ] <-------------------------+
|          |
|          v
|   [ Client VAD ]
|          |
|          +--> sustained user speech detected
|                  |
|                  v
|          [ Immediate Local Playback Mute ]
|                  |
|                  v
|          [ High-Priority Barge-In / Truncate Signal ]
|                  |
|                  v
|
| Server Side
|
|   [ Dialogue Coordinator Receives Truncate Signal ]
|          |
|          +--> halt streaming TTS
|          +--> cancel or pause LLM generation
|          +--> preserve spoken playhead timestamp
|          +--> classify interruption
|          +--> route to repair, stop, new task, or resume
|
+--------------------------------------------------------------------------------
| UX rule:
|   Local playback should stop before the server round-trip completes.
|   Server state should then catch up and reconcile the interrupted turn.
+--------------------------------------------------------------------------------
```

1. **Acoustic Echo Cancellation:** The client or server uses the playback reference signal to suppress the assistant’s own voice from microphone input.
2. **Client-Side Edge VAD:** Lightweight local VAD detects likely human speech without waiting for network round-trip.
3. **Duration Guard:** The system requires sustained speech rather than a click, cough, breath, or room impulse.
4. **Immediate Local Mute:** Playback stops locally so the user experiences immediate interruption.
5. **Upstream Signaling:** A high-priority barge-in/truncate message is sent to the backend.
6. **Server Cancellation:** The dialogue coordinator halts streaming TTS and cancels or pauses LLM generation.
7. **Playhead Alignment:** The system maps interruption time to the text/audio segment already spoken.
8. **Recovery Classification:** The interruption is classified as correction, stop, new task, clarification, backchannel, ambient noise, assistant echo, or bystander speech.

### Interruption Classification and Dialogue Recovery

Not all incoming speech during agent playback represents an intent to seize the conversational floor. The system must classify the interruption to determine the appropriate state transition and playback recovery action:

| Interruption Category | Audio/Text Pattern | Classification Marker | State Machine Action | Playback Recovery Action |
| :---- | :---- | :---- | :---- | :---- |
| **Correction** | "No, Tuesday." | High-confidence correction of previous content. | Transition to `REPAIR` state and update target parameter. | Purge remaining audio buffer and synthesize corrected path. |
| **Stop Request** | "Stop." / "Hold on." | Critical intent classification. | Transition to `PAUSED` state. | Cease all audio output and wait for next user instruction. |
| **New Task** | "Actually, book Wednesday." | Semantic intent shift from current response. | Cancel current response path, clear stale turn state, and restart planning. | Drop remaining playback and terminate active generation threads. |
| **Clarification** | "Wait, what?" | Question or confusion marker. | Transition to `REPAIR` / explanation state. | Stop or soften playback; provide concise clarification or visual summary. |
| **Backchannel** | "mm-hmm," "okay," brief acknowledgment. | Short acoustic duration, low semantic takeover intent. | Preserve assistant floor; ignore interruption. | Maintain current playback without flushing audio buffer. |
| **Ambient Noise** | Cough, click, door slam. | Low speech probability or no linguistic content from VAD. | Reject interruption. | Maintain current playback. |
| **Assistant Echo** | Assistant's own audio leaks into microphone. | High AEC linear-filter correlation with playback reference. | Reject interruption. | Continue or unmute client playback if muted speculatively. |
| **Bystander Speech** | Background voice not matching active speaker. | Diarization ID or speaker embedding mismatch. | Ignore or suppress segment unless safety policy requires pause. | Maintain current playback. |

### Cancellation Semantics

When an interruption occurs, the dialogue coordinator must evaluate the state of pending tool calls:

* If the agent was interrupted while simply speaking, the system discards the remainder of the generated text and updates its context to reflect the user's interruption.  
* If a tool call has been dispatched to the execution environment, the system must consult the tool contract. If the tool is **Idempotent / Read-Only** (e.g., a search query), the coordinator cancels the execution thread immediately. If the tool is **Non-Idempotent / Side-Effecting** (e.g., a financial ledger write or database insertion) and execution has already started, **the operation cannot be cancelled**. The system must allow the database transaction to resolve, capture the resulting state, and present a verbal status update to the user, ensuring the agent's spoken statements align with the database state.

## Conversational Repair and Misunderstanding Recovery

Because acoustic environments are imperfect and spoken language is often ambiguous, speech systems will frequently mishear entities, names, numbers, or intents. A production-ready voice agent must be capable of identifying communication breakdowns and resolving them through conversational repair without forcing the user to repeat the entire interaction.

### Conversational Repair Framework

Conversational analysis classifies repairs into two categories based on who initiates the process and who resolves the issue:

* **Self-Initiated Repair**: The speaker notices their own error and corrects it mid-sentence (e.g., "Please book the flight to London... sorry, I meant Paris").  
* **Other-Initiated Repair**: The listener flags a comprehension breakdown and requests clarification.

In human dialogue, these are managed using specific, structured patterns:

```text
                  +-----------------------------------------+  
                  |      Comprehension / Confidence Gate    |  
                  +-----------------------------------------+  
                                       |  
                   ┌───────────────────┼───────────────────┐  
                   | (High Confidence) | (Low Confidence/  | (Ambiguous  
                   |                   |  Entity Error)    |  Resolution)  
                   v                   v                   v  
          +------------------+ +------------------+ +------------------+  
          | Proceed to Turn  | | Explicit Request | | Restricted Offer |  
          | Completion       | | "Can you spell?" | | "Do you mean A?"   
          +------------------+ +------------------+ +------------------+  
                                       |                   |  
                                       v                   v  
                               +---------------------------------------+  
                               |     Process User Correction / Response|  
                               +---------------------------------------+  
                                                   |  
                                                   v  
                               +---------------------------------------+  
                               |      Update Active Dialogue State     |  
                               +---------------------------------------+
```

To implement these repair dynamics, production architectures run three primary repair patterns based on confidence scoring and entity classification:

| Repair Modality | Triggering Condition | Algorithmic Mechanism | Verbal Prompts / Patterns | Escalation Threshold |
| :---- | :---- | :---- | :---- | :---- |
| **Confidence Clarification** | Overall STT confidence drops below threshold (0.50 - 0.70) | Open request prompting for repetition | "I'm sorry, I didn't quite catch that. Could you please repeat what you said?" | Strike 1: Prompt again. Strike 2: Slow down output tempo. |
| **Explicit Readback** | Critical alphanumeric capture completed | Repeat exact parameter with confirm request | "I heard your account number is four five six seven. Is that correct?" | Target parameter rejection resets input field buffer. |
| **Spelling Mode** | Phonetic spelling mismatch on proper nouns | Character-by-character grapheme collector | "Could you please spell your last name letter-by-letter?" | Trigger automatic lookup matching phonetic dictionaries. |
| **Digit-by-Digit Mode** | Alphanumeric string segmentation fail | Disfluent digit capture filter | "Please repeat the routing code, saying each number slowly and separately." | Limit field capture size, fallback to DTMF/Keypad. |
| **Entity Disambiguation** | Multiple phonetic matches detected | Restricted binary selection offering | "Did you mean June twelfth or July twelfth?" | Strike 3: Divert to human specialist queue. |
| **Paraphrase Confirmation** | Multi-step logical intent inferred | Semantic summarization comparison | "Just to make sure we're on the same page, you want me to transfer five hundred dollars to John?" | Rejection restarts planning loop; does not execute tool. |

## Voice-to-Action Gating

When voice interfaces connect to agentic tools, speech uncertainty becomes execution risk. An unstable transcript, misheard entity, spoofed speaker, or ambiguous intent must never trigger a permanent mutation.

Voice-to-action gating binds every tool invocation to transcript finality, confidence, speaker/session authorization, action risk class, confirmation requirements, and post-action verification.

### Voice-to-Action Gating Model

```text
+--------------------------------------------------------------------------------
| VOICE-TO-ACTION GATING MODEL
+--------------------------------------------------------------------------------
|
| [ Proposed Spoken Command ]
|          |
|          v
| [ Transcript State Check ]
|   partial | stable speculative | locked segment | utterance complete
|          |
|          v
| [ Intent and Entity Confidence Check ]
|   action | target | amount | recipient | date | account | object ID
|          |
|          v
| [ Speaker / Session Authorization Check ]
|   active user | diarization | liveness | MFA if required
|          |
|          v
| [ Tool Risk Classification ]
|   read-only | local mutation | external action | high-risk | critical
|          |
|          v
| [ Confirmation Policy ]
|   none | lightweight | explicit intent | strict readback | dual control
|          |
|          v
| [ Tool Contract Execution ]
|   schema | authorization | idempotency | side-effect class
|          |
|          v
| [ Action Verification ]
|   observation | authoritative state | completion claim
|
+--------------------------------------------------------------------------------
| Rule:
|   Voice can register intent quickly.
|   Voice should mutate state only after transcript, identity, policy,
|   confirmation, and verification requirements are satisfied.
+--------------------------------------------------------------------------------
```

### Action Risk Classes

| Action Risk Class | Target Operations | Transcript Requirement | Confidence / Identity Requirement | Spoken Confirmation Policy | Execution Rule |
| :---- | :---- | :---- | :---- | :---- | :---- |
| **Read-Only / Public Informational** | Weather, public facts, general Q&A, non-sensitive lookup. | Final utterance preferred; stable partial may prefetch. | Normal session identity. | None. | Execute or prefetch when safe; speak result after observation. |
| **Read-Only / Private Data** | Account balances, order status, medical/financial status, private documents. | Final utterance. | Active user/session authorization; speaker check where required. | May require lightweight confirmation in public/noisy contexts. | Do not read sensitive details aloud if environment/privacy risk is high. |
| **Low-Risk Local Mutation** | Local checklist item, draft note, non-shared reminder. | Final utterance. | Sufficient entity confidence; active session. | Usually none or lightweight clarification. | Execute if reversible and target is unambiguous. |
| **Low-Impact External Action** | Drafting/sending low-risk team messages, non-sensitive scheduling, simple CRM notes. | Final utterance. | Entity confidence high; recipient/target verified. | Explicit intent confirmation when external recipient or time matters. | Prefer draft/review mode when ambiguity exists. |
| **Medium-Risk Mutation** | Calendar events with invitees, customer-visible updates, ticket routing, account preference changes. | Final utterance plus complete entities. | Speaker/session authorization and target validation. | Explicit readback of target and consequence. | Execute through tool contract; verify result before saying complete. |
| **High-Risk / Irreversible** | Payments, file deletion, legal commitments, production deploys, credential changes. | Final utterance plus explicit confirmation turn. | Strong identity, liveness/MFA where applicable. | Strict payload readback. | Execute only after confirmation; verify state before completion claim. |
| **Critical Mutation** | Large transfers/refunds, security access changes, destructive data operations. | Voice may register intent only. | Strong identity plus secondary authorization. | Dual control or out-of-band approval. | Voice alone cannot execute; route to approved workflow. |

### Confirmation Policy Ladder

| Confirmation Level | Example Prompt | Use Case |
| :--- | :--- | :--- |
| **None** | No confirmation. | Low-risk public read-only response. |
| **Lightweight Clarification** | “Do you mean the Chicago office?” | Ambiguous but low-risk target. |
| **Explicit Intent Confirmation** | “Do you want me to send that message?” | External but low-impact actions. |
| **Strict Payload Readback** | “Confirm: transfer five hundred dollars to John Smith ending in 4421?” | High-risk mutation. |
| **Dual Control / Out-of-Band Approval** | “I’ve prepared the request. It requires administrator approval before execution.” | Critical mutation. |

### Transcript and Entity Stability Requirements

| Speech Artifact | Safe Uses |
| :--- | :--- |
| **Volatile partial transcript** | UI captions, speculation, prewarming. |
| **Stable speculative transcript** | Read-only prefetch only; no user-visible claim. |
| **Locked segment** | Reasoning and low-risk planning. |
| **Utterance complete** | Read-only response and low-risk tool execution. |
| **Confirmed utterance** | Mutating or high-risk tool execution. |
| **Readback-approved payload** | High-risk action submission. |

### Structured Planning and Control Policy

To avoid executing tools on conversational filler, production voice agents should use a hidden structured planning/control layer before speech or action. This layer does not need to expose chain-of-thought. It emits compact control state that the orchestrator can validate.

Instead of treating the model’s hidden reasoning as an artifact, the system should require a structured action policy object:

```json
{
  "turn_id": "turn_1042",
  "detected_intent": "transfer_funds",
  "risk_class": "HIGH_RISK_IRREVERSIBLE",
  "transcript_state": "utterance_complete",
  "required_entities": {
    "amount": {
      "value": "500.00",
      "confidence": 0.99
    },
    "recipient": {
      "value": "John Smith ending 4421",
      "confidence": 0.97
    }
  },
  "required_confirmation": "strict_payload_readback",
  "allowed_next_action": "request_confirmation",
  "tool_execution_allowed": false
}
```

The control layer may classify the turn, detect missing entities, request confirmation, choose a safe response path, or route to repair. It should not be described as a production dependency on visible chain-of-thought tokens.

### Voice Action Invariant

```text
Partial speech may prepare.
Final speech may plan.
Confirmed speech may authorize.
Verified system state may complete.
```

## Voice Identity, Consent, and Security

Voice interaction surfaces are vulnerable to identity spoofing, biometric replication, replay attacks, bystander command injection, and unauthorized synthetic voice use. A robust real-time voice system must distinguish between:

* **speech recognition:** what was said
* **speaker recognition:** who said it
* **liveness detection:** whether the audio likely came from a live human source
* **authorization:** whether that speaker/session may perform the requested action
* **voice synthesis governance:** which voices may be generated and under what consent

Voice biometrics should be treated as one signal in a defense-in-depth system, not as a magical identity wand with a waveform moustache.

### Biometric Security and Cloning Prevention

As voice synthesis improves, recorded or generated speech can challenge legacy voice-biometric systems. Security architectures should combine several controls.

#### 1. Real-Time Liveness and Anti-Spoofing

The system analyzes incoming audio for signs of replay, synthetic generation, codec artifacts, spectral inconsistencies, phase artifacts, and unnatural temporal dynamics. A suspicious result should not automatically prove fraud, but it should downgrade trust and require additional authentication.

Typical response:

```text
anti_spoofing_confidence low
  -> block high-risk voice execution
  -> require MFA or registered-device confirmation
  -> preserve trace for security review
```

#### 2. Synthetic Audio Watermark Detection

Watermark detection can identify synthetic audio from cooperating generation systems that embed durable marks. It should be used when available, but it must not be treated as universal proof. Many synthetic or replayed attacks will not contain a recognizable watermark.

Watermark policy:

| Detection Result | System Interpretation |
| :--- | :--- |
| **Known watermark detected** | Treat as synthetic or system-generated; block biometric authentication. |
| **No watermark detected** | Does not prove human origin. Continue with liveness, speaker verification, and MFA policy. |
| **Unknown watermark / uncertain signal** | Downgrade trust and route high-risk actions to stronger authentication. |

#### 3. Cryptographic Provenance for Generated Audio

For generated outbound audio, systems can attach signed provenance metadata to session recordings, audio chunks, or completed media artifacts. In real-time streams, provenance is usually represented through signed session manifests, chunk hashes, or post-call artifacts rather than a single static file manifest.

```text
+--------------------------------------------------------------------------------
| STREAMING AUDIO PROVENANCE MODEL
+--------------------------------------------------------------------------------
|
| [ Generated Audio Chunks ]
|          |
|          v
| [ Chunk Hashes ]
|          |
|          v
| [ Session Manifest ]
|   model ID | voice profile ID | timestamp range | chunk hash chain
|          |
|          v
| [ Signature ]
|   KMS/HSM signing key | organization identity | policy assertions
|          |
|          v
| [ Replay / Audit Verification ]
|
+--------------------------------------------------------------------------------
```

Provenance metadata can support audit, disclosure, and origin verification. It cannot prevent every downstream recording, remix, compression artifact, or unauthorized copy. Useful? Yes. Omnipotent? Alas, no.

### Voice Identity and Consent Model

| Governance Parameter | Operational Mechanism | Security Control | Target Boundary |
| :---- | :---- | :---- | :---- |
| **Speech vs Speaker Recognition** | Keep STT output separate from speaker-biometric verification. | Isolated pipelines and least-privilege feature storage. | Prevent transcript text from becoming identity proof. |
| **Synthetic Voice Disclosure** | Verbal disclosure, UI disclosure, metadata assertion, or policy-controlled session banner. | Signed session or media provenance where available. | Prevent user deception and overtrust. |
| **Consent and Licensing** | Store explicit authorization for cloned or licensed voices. | Consent records, access controls, revocation path, audit trail. | Prevent unauthorized voice replica creation. |
| **Anti-Spoofing Filters** | Liveness, replay detection, synthetic audio detection, and anomaly scoring. | MFA fallback and high-risk action blocking. | Prevent voice spoofing from triggering access. |
| **Watermark Handling** | Detect known synthetic watermarks in inbound audio; watermark outbound generated audio when feasible. | Detection logs and policy gates. | Identify cooperating synthetic sources and generated outputs. |
| **Biometric Privacy** | Avoid retaining raw audio unless required; store protected embeddings with retention limits. | Encryption, deletion policy, regional compliance controls. | Reduce biometric privacy exposure. |
| **Corporate Voice Governance** | Restrict brand voices to approved profiles and use cases. | RBAC, approval workflows, generation logs. | Prevent brand voice hijack or misuse. |
| **High-Risk Authorization** | Require more than voice for critical operations. | MFA, registered-device confirmation, human approval, dual control. | Prevent irreversible actions from relying on voice alone. |

### Consent Rules for Synthetic Voice

A production system should enforce:

* no unauthorized cloning of private individuals
* no impersonation of public figures, officials, employees, or customers without authorization
* revocable consent records for licensed voices
* visible or audible disclosure when appropriate
* audit logs for voice profile usage
* policy review for emotionally manipulative or deceptive voice behavior
* safety gates for voice profiles used in regulated or high-trust contexts

## Accessibility and Inclusive Voice Interaction

Voice-first design must never mean voice-only. While real-time speech interfaces provide unprecedented accessibility for individuals with visual or motor impairments, they introduce barriers for individuals with stutters, aphasia, dysarthria, or hearing impairments.

### Inclusive Design Adaptations

To ensure universal accessibility, real-time voice architectures must integrate inclusive-speech layers:

```text
                  +-----------------------------------------+  
                  |         Incoming User Audio             |  
                  +-----------------------------------------+  
                                       |  
                                       v  
                  +-----------------------------------------+  
                  |        Speech Classifier Mode           |  
                  +-----------------------------------------+  
                                       |  
                     ├─────────────────┼─────────────────┐  
                     | (Standard       | (Stutter /      | (Non-Verbal /  
                     |  Speech)        |  Dysarthria)    |  AAC Input)  
                     v                 v                 v  
          +------------------+ +------------------+ +------------------+  
          | Standard VAD /   | | Extend Silence   | | Redirect to      |  
          | Fast Turn-Taking | | Hangover (1500ms)| | Text Chat /      |  
          | (400ms Silence)  | | Bypass Repeats   | | Visual UI Form   |   
          +------------------+ +------------------+ +------------------+
```

* **Stutter-Aware Endpointing**: Users who stutter experience involuntary sound repetitions, prolongations, or silent blocks. Standard endpointing cutoffs will segment their sentences prematurely. The dialogue coordinator must detect repetitive syllable patterns or acoustic blocks and automatically extend the max silence threshold to 2500 ms - 4000 ms, preventing premature interruption and allowing the speaker to finish their thought at their own pace.  
* **Atypical Speech Models**: Classic STT decoders trained on standard pronunciation frequently misidentify slurred, strained, or atypically paced speech caused by dysarthria, cerebral palsy, or Parkinson's disease. Production pipelines route atypical audio through specialized speech recognition models (e.g., Voiceitt's atypical speech API) that adapt dynamically to individual vocal patterns, converting disjointed acoustics into clear, reconstructed text.  
* **Multimodal Fallbacks**: For hearing-impaired users or non-verbal individuals, the interface must present synchronized visual captions, interactive text-entry alternatives, and support for Augmentative and Alternative Communication (AAC) device speech output. The system must allow users to transition between voice, touch, and text typing at any point during the session without losing conversation state or history.

### Accessibility and Inclusive Voice Interaction Model

Implementing accessible interfaces requires programmatic constraints to support diverse speech and language capabilities.

| Target Disability Category | Specific Acoustic Challenge | Technical Mitigation Strategy | System Fallback Mechanism |
| :---- | :---- | :---- | :---- |
| **Motor & Physical** | Inability to press physical keys or hold devices. | Native voice wake-word + local VAD processing. | Dynamic push-to-talk toggling. |
| **Low Vision / Blind** | Inability to inspect screens or visual cards. | Strict verbal descriptive summaries of visual state. | Screen-reader compliant LaTeX / HTML output. |
| **Dyslexia / Cognitive** | Working memory load limits on long spoken sentences. | Clamp speaking rate below 140 words/min. | Push persistent summary transcripts to the client visual display. |
| **Hearing Impairments** | Inability to hear synthesized audio output. | Stream real-time visual closed-caption arrays. | Full download of session text transcript. |
| **Stutter / Stammer** | Involuntary blocks, prolongations, repetitions. | Extended semantic VAD thresholds, ignore syllable loops. | Toggle conversational pace setting to "Slow". |
| **Dysarthria / Slurred** | Muscular weakness altering consonant articulation. | Specialized acoustic training adapters (Voiceitt databases). | Refine input via local LLM grammar reconstruction. |
| **Aphasia** | Long pauses, word-retrieval struggle, fragments. | Extend silence hangover to > 3.0 s dynamically. | Use predictive word bank suggestions on visual displays. |
| **Temporary / Environmental** | Noisy cafés, laryngitis, dental recovery. | Noise-aware filtering + WebRTC AGC adjustments. | Switch dynamically to non-verbal text-chat messaging. |

## Voice Privacy and Environment Model

Because speech is an active acoustic waveform projected into physical space, voice systems interact directly with the user’s social and environmental surroundings. The system must respect privacy boundaries and adapt to the context of the user’s immediate physical space.

| Operational Environment | Privacy Hazard | Technical Defense Protocol | Fallback / Safe State |
| :---- | :---- | :---- | :---- |
| **Public Place / Transport** | Shoulder-surfing acoustics, bystander overhearing. | Private Content Filter: Restrict financial/personal parameter readbacks. | Dynamic redirect to private smartphone display cards. |
| **Noisy Home / Office** | Accidental capture of background conversations or television. | Neural speaker-separation + diarization classification. | Ignore audio frames mapping to non-primary diarization IDs. |
| **Shared Workplace** | Capturing private background speech from coworkers. | Local wake-word validation + near-field microphone limits. | Shut down media plane if signal-to-noise ratio drops below 10 dB. |
| **Static Secure Room** | Eavesdropping via always-listening cloud connections. | Hardware Push-to-Talk (PTT) / physical mute triggers. | Terminate media stream socket; run local-only VAD. |
| **Compliance Monitored** | Accidental capture of PCI/PHI metadata. | Real-time regex and entity redaction on STT pipeline. | Quarantine target transcript blocks; raise security flag. |

## Realtime Voice Failure Mode Map

Real-time voice systems are vulnerable to failure modes that do not exist in text-based environments. This failure mode map outlines the typical symptoms, underlying causes, and mitigation strategies for production-grade systems.

| Failure Mode | User-Visible Symptom | Technical Root Cause | Detection Signal / Trigger Metric | Mitigation & Architectural Prevention |
| :---- | :---- | :---- | :---- | :---- |
| **False Endpoint** | Agent cuts off the user mid-sentence or mid-thought, speaking over them. | Silence thresholds are too short or VAD registers silence during thoughtful pauses. | Post-interruption user correction rate / Overlap duration. | Deploy Hybrid Semantic-Acoustic VAD; extend pause thresholds on trailing conjunctions. |
| **Late Endpoint** | The agent takes 1.5 s - 2 s to respond, creating dead air. | Silence thresholds are set too high or wait for forced timeout. | Turn Latency / User repeat prompt rate. | Use punctuation-based turn detection or eager semantic classification. |
| **Clipped Speech** | The STT engine misses the last word of the user's sentence. | VAD closes the capture buffer immediately upon silence, chopping trailing phonemes. | Under-transcribed word error rate / Speech-stopped timestamp overlap. | Apply a minimum trailing padding (150 ms - 200 ms) after VAD silence detection. |
| **Overtalk / Overlap** | Both user and agent speak simultaneously, creating chaotic crosstalk. | State machine fails to yield floor or slow network delay. | Double-talk duration > 300 ms. | Calibrate WebRTC AEC3; enforce strict floor yield rules. |
| **Dead Air** | Conversation halts, neither party speaks, session feels broken. | Silence timeout fails to trigger or LLM reasoning hangs. | Continuous silence duration > 3.5 s. | Play comforting background hum or dispatch verbal status updates. |
| **False Barge-In** | Agent stops speaking prematurely on brief background noises (cough, click, door slam). | High-sensitivity VAD threshold with no duration guardrails. | Interruption rate / False interruption count. | Implement a minimum sustained-speech duration guard (150 ms - 250 ms) before triggering truncation. |
| **Missed Barge-In** | User says "stop" or "no", but the agent continues speaking over them. | Poor acoustic echo cancellation or high local client jitter buffer. | High overlap duration / User speech amplitude spike during output. | Calibrate WebRTC AEC3; implement immediate local speaker muting on client-side VAD speech onset. |
| **Echo Interruption** | The agent interrupts itself as soon as it begins speaking. | The agent's output leaks into the microphone and triggers the VAD. | Autocorrelation match between output and input streams. | Route speaker reference audio back to WebRTC AEC3; calibrate delay estimation parameters. |
| **Partial Action Mutation** | An API database change is executed on a sentence before it is finished. | Dialogue coordinator acts on an unstable partial transcript. | Database rollback count / API execution timestamp preceding `speech_final`. | Restrict mutation tool access to finalized, stable transcripts with explicit confirm gates. |
| **Transcript Revision** | The system processes a parameter (e.g., `$15` vs `$50`) but the STT later revises the text after execution. | Over-optimistic parsing of interim results. | Post-execution revision count / Transcript mismatch rate. | Buffer state execution until `is_final: true` is returned by the decoder. |
| **Entity Miscapture** | The agent mishears proper nouns, names, or addresses, causing task failure. | Out-of-vocabulary phoneme mapping on specialized terms. | Downstream validation failures / Specific Entity WER. | Initialize STT connections with keyterm prompts and domain-specific pronunciation dictionaries. |
| **Wrong Speaker** | Commands from a background bystander are processed as user intent. | Lack of speaker diarization or biometric verification. | Speaker embedding distance > threshold on active turn. | Bind the active session context strictly to the authenticated user's voice footprint. |
| **Speaker Spoofing** | Unauthorized user gains access using a recorded or synthesized voice. | Vulnerable biometric voice verification system lacking anti-spoofing controls. | Verification security alert rate. | Run active liveness detection; verify synthetic watermarks on inputs; enforce multi-factor authentication. |
| **Accent Failure** | Accuracy drops dramatically for non-standard English accents. | Training data under-represents regional pronunciations. | Segment-level WER > 15% on accented accounts. | Implement multi-scale acoustic feature recalibration networks. |
| **Stutter Cutoff** | User with a stutter is cut off after repeating initial syllables. | Rapid syllable breaks are registered by VAD as silent turn-yielding pauses. | High session abandonment rate for accessibility segments. | Dynamically switch to the Inclusive/Accessibility profile; extend max turn silence. |
| **Noisy Room Fail** | System loops constantly, unable to process clean speech. | Environmental noise overrides energy thresholds. | Frame classification entropy > 0.8. | Calibrate adaptive noise filters; switch client settings to WebRTC level 3. |
| **Latency Cliff** | Conversations drop below human conversational pace (> 1.2 s). | Lack of stream-pipelining; slow model inference; geographic server-client distance. | End-to-End Latency distribution (P95 > 1000 ms). | Enforce concurrent sentence-buffered TTS streaming; peer transceivers close to major network hubs. |
| **TTS delay** | Long gap between LLM first token and audio playback onset. | Sentence buffer is set too large or TTS synthesis is too slow. | TTS Synthesis time-to-first-audio (TTFA) > 300 ms. | Utilize low-latency synthetic voices; stream first chunk before completing sentence. |
| **Streaming Contradiction** | Agent begins speaking a claim, then halts and corrects itself mid-sentence. | The streaming LLM changed its reasoning direction after partial tokens were already sent to synthesis. | Self-correction count in active speaker streams. | Implement a minimum lookahead token buffer before dispatching to TTS; enforce semantic sentence buffering. |
| **Tool Result Outrun** | Agent says "Your money has been sent" but the payment API fails 2 s later. | Claim generated before tool execution state was verified. | Claim-to-Reality validation failures. | Restrict vocalized completions until the execution engine returns a verified success payload. |
| **Under-Repair** | System repeatedly misinterprets input without launching clarification loops. | Lacks confidence threshold filters. | Repetitive intent correction loops. | Execute Targeted Restricted Requests on any entity confidence drops. |
| **Over-Confirmation** | Agent asks "Is that correct?" for basic, low-risk statements, frustrating the user. | Confirm gates applied globally without risk classification. | Task Completion Time (TCT) rises unnecessarily. | Align confirm prompts to action risk profiles. |
| **Creepy Voice** | User experiences discomfort or anxiety regarding the agent's emotional tone. | Excessive, inappropriate synthetic emotional matching or fake human claims. | Perceived creepy score in post-call evaluations. | Mandate identity transparency disclosures; clamp emotional synthesis parameters to appropriate ranges. |
| **Voice Impersonation** | Brand voice replica is compiled and posted to public domains. | Lack of server-side watermarking or signing. | Unauthorized brand asset detection alerts. | Embed permanent, spectral PerTH watermarks and C2PA manifests into all generated audio. |
| **Privacy Leak** | Agent reads highly private data aloud in a public, crowded space. | Failure to evaluate physical or environmental context. | Post-call privacy incident logs. | Restrict sensitive readbacks; redirect private parameters to visual display cards. |
| **Inaccessible Fallback** | Non-verbal user is locked out because the system requires voice confirmation. | System has no multimodal interfaces. | Accessibility failure report count. | Support parallel text typing, DTMF input, and non-voice alternatives. |

## Evaluation and Observability

A real-time voice system cannot be evaluated using offline Word Error Rate (WER) alone. While transcription accuracy is a key metric, the conversational success of an agent is determined by turn transitions, interruption responsiveness, and safety boundaries.

### Voice Evaluation and Observability Guidance

Establishing continuous observability over live voice sessions requires tracking metrics across both the perception plane and the temporal interaction plane.

| Metric Category | Technical Metric Identifier | Diagnostic Target | Production Target Threshold |
| :---- | :---- | :---- | :---- |
| **Speech Accuracy** | Word Error Rate (WER) | General phonetic transcription accuracy | < 5.0% under standard conditions. |
| **Speech Accuracy** | Entity-specific WER | Alphanumeric and proper noun accuracy | < 1.5% on prioritized codes. |
| **Transcription** | Transcript Stability Score | Partial token volatility index | Stability confidence > 0.85. |
| **Transcription** | Partial-to-Final Revision Rate | Frequency of finalized text corrections | < 4.0% post-emission revision rate. |
| **Endpointing** | Turn-End Detection Latency | Duration from speech stop to committed turn | 250 ms - 450 ms average turn gap. |
| **Endpointing** | Cutoff Error Rate | Percentage of turns prematurely truncated | < 1.5% on conversational sessions. |
| **Endpointing** | False Endpoint Rate | VAD silence false-positive triggers | < 2.0 instances per hour. |
| **Endpointing** | VAD False-Negative Rate | Missed user speech frames | < 1.0% under noisy cafes. |
| **Barge-In** | Barge-In Detection Latency | Duration to register user interruption | < 120 ms post-speech onset. |
| **Barge-In** | False Barge-In Rate | Agent stops on noise/coughs/clicks | < 1.0% on environmental noise. |
| **Barge-In** | Missed Barge-In Rate | Failure of agent to yield floor | < 1.5% on explicit interruptions. |
| **Barge-In** | Interruption Recovery Time | Time to synthesize new path post-stop | < 150 ms total recovery window. |
| **Model Serving** | Model First-Token Latency | LLM Time-to-First-Token (TTFT) | < 150 ms from committed turn. |
| **Voice Synthesis** | TTS First-Audio Latency | Synthesis Time-to-First-Audio (TTFA) | < 120 ms from sentence buffer. |
| **Media Playback** | Playback Jitter Buffer Delay | Downlink client buffering lag | Keep dynamic size < 60 ms. |
| **E2E Dynamic** | Turn Latency (`T_streaming`) | End-of-speech to start-of-audio | < 700 ms average conversational. |
| **Action Gating** | Tool-Gating Precision | Safe blocking of unauthorized tools | 100% precision on irreversible API mutations. |
| **Dialogue Repair** | Confirmation Success Rate | Explicit readback validation match | > 98% confirm loop success. |
| **Dialogue Repair** | Repair Success Rate | Resolution of phonetic misunderstandings | > 92% of clarification prompts resolved. |
| **Dialogue Repair** | User Correction Rate | Frequency of user repeating commands | < 5.0% of active conversational turns. |
| **Dialogue Repair** | Repeat Request Rate | User says "what did you say?" | < 2.0% of active sessions. |
| **Accessibility** | Accessibility Success Rate | Task completion for impaired speech | > 90% completion across atypical profiles. |
| **System Security** | Privacy Incident Rate | Public data leaks / bystander capture | 0 verified leaks under public context. |
| **Conversational** | Abandonment Rate | Call drop during breakdown sequences | < 3.0% of active calling sessions. |
| **Conversational** | User Satisfaction (MOS) | Perceived naturalness / helpfulness | Mean Opinion Score > 4.2 out of 5. |

## Cross-Canon Handoff Map

The systems architecture of AI-ENG-Q interfaces directly with upstream and downstream reports across the AI Systems Engineering Canon. Its durable handoff is temporal state preservation: audio frames, transcripts, speaker turns, interruptions, confirmations, tool gates, and spoken claims must remain traceable across the full interaction lifecycle.

| Target Report ID | Target Report Domain | Operational Handoff | Dependency / Engineering Integration Rule |
| :---- | :---- | :---- | :---- |
| **AI-ENG-B** | Context Tenure & State Governance | Audio-frame retention, transcript tenure, speaker-state lifetime. | Apply memory-clearing and retention rules to raw audio, partial transcripts, finalized transcripts, and biometric features. |
| **AI-ENG-C** | Cost, Latency & Margin Management | Voice latency budgets, TTS/STT cost envelopes, streaming compute margins. | Treat realtime voice as a margin-sensitive pipeline with separate media, model, and tool budgets. |
| **AI-ENG-L** | Serving Architecture | Stateful realtime session routing, media backpressure, transceiver edge placement. | Coordinate WebRTC/session infrastructure with serving pools and low-latency model routes. |
| **AI-ENG-M** | Agentic Orchestration | Turn states, interruption events, stop commands, repair loops. | Agent loops must respond immediately to barge-in, cancellation, and user correction. |
| **AI-ENG-N** | Tool Contracts | Voice-derived tool payloads, entity confidence, transcript finality. | Tool execution requires schema validation against finalized, authorized, and risk-gated spoken intent. |
| **AI-ENG-O** | Action Verification | Spoken completion claims, verified action state, status turns. | The assistant may speak status before verification but must not speak completion before verified state. |
| **AI-ENG-P** | Multimodal Understanding | Audio evidence provenance, timestamped transcript spans, synchronized captions. | Ground spoken claims and tool actions back to audio frame ranges and word-level timings. |
| **AI-ENG-S** | Production Pathologies | False endpointing, missed barge-in, tool-result outrun, transcript revision failures. | Diagnose realtime voice-specific production failure modes. |
| **AI-ENG-T** | Prompt Injection & Trust Boundaries | Spoken override attempts, OCR-to-speech injection, bystander commands. | Sanitize transcripts and bind commands to active speaker/session authority. |
| **AI-ENG-U** | Dependency and Tool Risk | STT/TTS/VAD provider health, local fallback engines, parser/library sandboxing. | Isolate and monitor third-party audio pipelines and realtime speech dependencies. |
| **AI-ENG-V** | Resource Abuse & Fraud | Voice spam, costly streaming loops, spoofed commands, denial-of-wallet patterns. | Enforce session quotas, liveness gates, and tool execution risk controls. |
| **AI-ENG-W** | Fallback & Degraded Modes | STT outage, TTS outage, high latency, noisy environment, accessibility fallback. | Switch to text, DTMF, local captions, slower endpointing, or human handoff when voice quality degrades. |
| **AI-ENG-X** | User Trust and Control | Visible transcript, correction UI, confirmation cards, spoken-status transparency. | Let users inspect, correct, interrupt, and approve voice-derived actions. |
| **AI-ENG-Y** | Human Review | Failed repair loops, biometric uncertainty, high-risk command escalation. | Divert to human operators when automated voice comprehension or authorization is insufficient. |
| **AI-ENG-Z** | Telemetry and Metrics | Voice onset, endpoint, STT finality, barge-in, TTFA, turn latency, repair rate. | Emit timestamped OpenTelemetry events for the full audio-to-action loop. |
| **AI-ENG-AA** | Speech & Voice Evaluations | Voice-agent benchmark traces, endpointing tests, barge-in tests, spoken-action safety suites. | Evaluate STT accuracy, turn-taking, interruption, repair, and action-gating behavior. |
| **AI-ENG-AB** | Audit and Replay | Audio-frame references, transcript revisions, spoken confirmations, session manifests. | Reconstruct the voice interaction from audio evidence, transcripts, timestamps, and policy decisions. |
| **AI-ENG-AC** | Incident Response | Spoofing alerts, privacy leaks, failed barge-in, false action execution, realtime outage traces. | Quarantine sessions, revoke risky actions, and trigger incident playbooks for voice-specific failures. |
| **AI-ENG-AD** | Governance, Policy, Compliance & Accountability | Voice consent, biometric retention, disclosure policy, high-risk approval ownership. | Govern synthetic voice usage, biometric privacy, user consent, and accountability for spoken actions. |
| **AI-ENG-AJ** | Reference Architectures | WebRTC transceiver edge, streaming STT/TTS, sentence buffers, tool-gated dialogue loop. | Provide deployable blueprints for production realtime voice systems. |

The durable handoff is this:

```text
AI-ENG-Q exports temporal interaction state:
who spoke, what was heard, when it stabilized, how the floor changed,
what was confirmed, what action was gated, what was spoken,
and what evidence supports replay.
```

## Durable Principles of Real-Time Interaction Systems

### 1. Timing is Semantic Content

In real-time voice, pauses, turn transitions, intonation, and response latency carry equal semantic weight to the textual tokens themselves. A real-time voice system must treat conversational pace as a first-class optimization metric.

### 2. Stream-Pipelining is Non-Negotiable

To operate within human turn-taking expectations (200 ms - 500 ms), a voice agent cannot run sequentially. Every stage of the pipeline—from client-side audio capture, streaming transcription, token generation, clause-boundary sentence buffering, to TTS synthesis—must execute concurrently and stream outputs continuously to the next stage.

### 3. Silence is Not the Same as an Endpoint

Energy-based silence detection fails in real-world environments. Highly accurate turn-taking requires a hybrid semantic-acoustic model that combines frame-level acoustic VAD with real-time evaluation of linguistic completeness, prosodic contours, and conversational filler tokens, ensuring users are never prematurely cut off mid-thought.

### 4. Spoken Claims Must Never Outrun Verified Reality

When a voice interface is connected to external systems, unconfirmed spoken statements can create false user expectations. All non-idempotent or high-impact actions must be validated, and their execution state verified, before the agent vocalizes completion, enforcing a strict confirm-gate on unstable transcripts.

### 5. Voice-First Must Never Mean Voice-Only

Speech is biologically and socially variable. Real-time voice systems must incorporate inclusive-design adaptations to support speech differences (stutters, dysarthria, aphasia) and mandate alternative visual captions, manual touch fallbacks, and text alternative paths to ensure accessibility under all environmental and physical conditions.

## Primary Anchor Bibliography

- Alvestrand, H. T. (2021). *Overview: Real-Time Protocols for Browser-Based Applications* (RFC 8825). Internet Engineering Task Force (IETF). https://www.rfc-editor.org/rfc/rfc8825
- Keränen, A., Holmberg, C., & Rosenberg, J. (2018). *Interactive Connectivity Establishment (ICE): A Protocol for Network Address Translator (NAT) Traversal* (RFC 8445). Internet Engineering Task Force (IETF). https://www.rfc-editor.org/rfc/rfc8445
- McGrew, D., & Rescorla, E. (2010). *Datagram Transport Layer Security (DTLS) Extension to Establish Keys for the Secure Real-Time Transport Protocol (SRTP)* (RFC 5764). Internet Engineering Task Force (IETF). https://www.rfc-editor.org/rfc/rfc5764
- Valin, J.-M., Vos, K., & Terriberry, T. B. (2012). *Definition of the Opus Audio Codec* (RFC 6716). Internet Engineering Task Force (IETF). https://www.rfc-editor.org/rfc/rfc6716
- Albert, S., & de Ruiter, J. P. (2018). *Repair: The Interface Between Interaction and Cognition*. Topics in Cognitive Science, 10(2), 279–313. https://pmc.ncbi.nlm.nih.gov/articles/PMC6849777/
- Galbraith, M. (2023). *An Analysis of Dialogue Repair in Voice Assistants*. arXiv:2311.03952. https://arxiv.org/abs/2311.03952
- Jacoby, D., Zhang, T., Mohan, A., & Coady, Y. (2024). *Human Latency Conversational Turns for Spoken Avatar Systems*. arXiv:2404.16053. https://arxiv.org/abs/2404.16053
- Jain, D., Shukla, H., Rajeev, G., Kulkarni, A., Khatri, C., & Agarwal, S. (2025). *VoiceAgentBench: Are Voice Assistants Ready for Agentic Tasks?* arXiv:2510.07978. https://arxiv.org/abs/2510.07978
- Qiu, J., Chen, Z., Yang, L., Zhu, M., Liu, Z., Tan, J., Zhao, W., Murthy, R., Ram, R., Prabhakar, A., Heinecke, S., Xiong, C., Savarese, S., & Wang, H. (2026). *Building Enterprise Realtime Voice Agents from Scratch: A Technical Tutorial*. Salesforce AI Research, arXiv:2603.05413. https://arxiv.org/abs/2603.05413
- OpenAI. (2025). *How OpenAI Delivers Low-Latency Voice AI at Scale*. OpenAI Engineering. https://openai.com/index/delivering-low-latency-voice-ai-at-scale/
- OpenAI. (2025). *Realtime API: Voice Activity Detection (VAD) Developer Guide*. https://developers.openai.com/api/docs/guides/realtime-vad
- Deepgram. (2025). *Configure Endpointing and Interim Results for Streaming Speech-to-Text*. Deepgram Developer Documentation. https://developers.deepgram.com/docs/understand-endpointing-interim-results
- Coalition for Content Provenance and Authenticity (C2PA). (2026). *C2PA Technical Specification v2.5*. Coalition for Content Provenance and Authenticity. https://spec.c2pa.org/

---

# AI-ENG-R — UI Agents - Browser Control, Desktop Automation & Visual State

The structural integrity of interface-controlling artificial intelligence systems depends on a fundamental law of operating boundaries: user interfaces are partially observable, drift-prone state machines. Traditional automation systems treat the target interface as a static, deterministic layout with permanent locators and predictable transition latencies. This simplified assumptions layer collapses under the execution patterns of production-grade deployments, where client-side state changes, asynchronous networking, dynamic Document Object Model (DOM) mutations, and layout shifts introduce continuous operational divergence.  
To achieve reliable execution margins, UI agents must be designed as state-verifying interface operators. This architectural model dictates that every interaction—whether page navigation, semantic field inputs, visual targeting, or bulk file transfers—must be verified against the resulting physical, accessibility, and structural state transitions before the control thread executes subsequent operations. This report establishes the structural state models, perception pipelines, control-channel architectures, and containment protocols required to deploy resilient and safe UI agents.

## Doctrinal Foundations: The Interface as a Stateful Object

A high-dimensional UI agent cannot be built merely by mapping a model's textual outputs directly to keyboard and mouse coordinates. When UI control is treated as ungrounded coordinate-emitting actions, systems fail via misplaced events, duplicate form submissions, security-boundary leaks, and infinite failure-recovery loops.  
The central task of UI agents is to act as state-verifying interface operators. These systems combine DOM, accessibility, screenshot, visual, browser, desktop, and action-history evidence to plan bounded software-interface actions, execute them through sandboxed control channels, verify each resulting UI state transition, and recover safely from interface drift.

### The Core Doctrine of Interface Control

UI agents must treat interfaces as partially observable, drift-prone state machines. Every click, type, navigation, drag, upload, download, and submit action must be grounded in inspected UI state, executed through a controlled channel, and verified against resulting visual, DOM, accessibility, or application state before the agent continues.  
This principle organizes the inquiry away from simple execution metrics to a continuous verification loop. The useful question is not "Can the agent click the screen?" but "Does the agent know what interface state it is in, what target it intends to manipulate, why that target is correct, what action is permitted, what state should change afterward, whether that change occurred, and what it must do if the interface drifts?". Interface agents fail when they confuse dispatched input events with verified task progress. A UI action is not complete when the click fires; it is complete when the interface state proves the intended transition occurred.

### Taxonomy of Interface Controllers

To avoid overlapping execution profiles, systems must separate programmatic scripting from model-driven interface agency. This comparison details the execution assumptions, failure tolerances, and target interfaces of these controllers:

| System Category | Executive Definition | Execution Assumptions | Failure Tolerances | Primary Interaction Targets |
| :---- | :---- | :---- | :---- | :---- |
| **Browser Automation Script** | A programmatic instruction sequence designed to run a predefined path over a known web page. | Assumes static elements, fixed timeouts, and unyielding DOM targets. | Zero-tolerance; fails immediately on layout shifts or selector changes. | Pre-defined CSS selectors and XPaths. |
| **Test Runner** | A scripted execution environment that runs test cases alongside repeatable fixtures and assertions. | Assumes isolated local servers, repeatable mock data, and test environments. | Fails loudly; prioritizes pinpointing discrepancies over recovery. | Explicit test IDs and DOM elements. |
| **RPA Workflow** | A robotic process automation macro that automates semi-structured business workflows across legacy interfaces. | Assumes stable application windows, consistent screen coordinates, and fixed layouts. | Brittle; requires manual re-engineering on minor application updates. | Screen coordinates, Win32 controls, and legacy properties. |
| **Browser Agent** | A model-driven agent that uses dynamic planning to operate web interfaces under variable layouts and flows. | Operates under dynamic layouts, changing user states, and unannounced redirects. | High; handles dynamic layout changes and performs automated recovery. | DOM structures, accessibility trees, and visual viewports. |
| **Desktop Agent** | A model-driven controller that plans and executes tasks across operating system windows and applications. | Operates across local files, multiple native windows, and global system settings. | High; manages focus transitions and handles system alerts. | Native OS accessibility APIs, system cursors, and display graphics. |
| **Computer-Use Agent** | A platform-agnostic agent that interacts with host operating systems via visual screenshots and synthetic inputs. | Assumes no direct DOM access, relying on pixel coordinates and screenshots. | Variable; handles visual elements but is susceptible to coordinate offsets. | Visual viewports and global screen coordinates. |

## The Unified UI State Model

To operate reliably, the UI agent must maintain a comprehensive, multi-channel representation of the interface. A screenshot is not just an image; it is a rendered snapshot of application state. A DOM is not the complete UI; it is a structural representation that may not match rendered truth. An accessibility tree may contain semantic controls unavailable from pixels alone.  
The state representation must capture fifteen distinct dimensions to provide a complete picture of the UI:

| State Dimension | Physical Data Type | Extraction Mechanism | Operational Purpose | Structural Verification Signal |
| :---- | :---- | :---- | :---- | :---- |
| **1. Navigation State** | String (URI / App ID) | browsingContext.get via WebDriver BiDi. | Confirms target domain alignment, tracking redirects and browser origins. | Matches the active URL path against expected domain patterns. |
| **2. Structural Graph** | Hierarchical markup tree | CDP DOM extraction / raw XML traversal. | Maps parent-child element nodes and extracts HTML attributes. | Confirms that the target element is attached to the active DOM. |
| **3. Semantic Substrate** | Accessible role & name graph | Native OS APIs (UIA, AX, AT-SPI2). | Resolves element roles, names, states, and descriptions. | Validates that roles match active application properties. |
| **4. Visual Capture** | viewport screenshot or rendered frame buffer | Page.captureScreenshot / OS screen capture. | Analyzes raw pixels to check for visual changes and layout overlays. | Confirms rendering contrast and verifies element layouts. |
| **5. Spatial Coordinates** | Normalized array: `[x1, y1, x2, y2]` | getBoundingClientRect / AX position query. | Coordinates element bounds for visual click fallbacks. | Bounding box has a non-zero area and maps inside the viewport. |
| **6. Focus Element** | Element reference ID | activeElement traversal via CDP Runtime. | Pinpoints the active input cursor location, preventing blind typing. | Focus matches the target element's active DOM reference. |
| **7. Input Values Map** | Map: Selector -> String | Traverses input element attributes in the DOM. | Tracks field text to confirm data entry and clear operations. | Input strings match the expected field values. |
| **8. Validation Alerts** | Map: Selector -> String | Evaluates aria-invalid attributes and text. | Identifies inline input errors and block constraints. | Error containers are absent or hidden after correction. |
| **9. Modal & Overlay State** | Map: Selector -> BoundingBox | Checks z-index layers and visible overlays. | Detects blocking dialogs, consent pop-ups, and screens. | Ensures the target element is not obscured by other layers. |
| **10. Viewport Offset** | Tuple: `(Scroll_x, Scroll_y)` | Queries window scroll coordinates. | Checks scroll position to confirm element visibility. | Target element is positioned within the active viewport bounds. |
| **11. Network Traffic** | Integer (active request count) | Monitors requests via WebDriver BiDi. | Identifies loading states and pending transactions. | active requests settle or an app-specific readiness signal is observed. |
| **12. Runtime Console Logs** | List: ConsoleMessage | LogInspector / console listener connections. | Catches Javascript exceptions and resource failures. | Zero uncaught runtime errors during action execution. |
| **13. Session Profile** | Map (cookies and local storage) | storage.getCookies via BiDi. | Tracks login states, sessions, and tenant scopes. | Active session cookies match target auth configurations. |
| **14. Action History** | List: ActionRecord | Internal tracing logs. | Saves the sequence of completed steps to prevent loops. | Verifies execution progress matches the planned path. |
| **15. Risk Profile** | Enum (Low, Medium, High, Critical) | Internal configuration map. | Maps action risks to enforce safety constraints. | High-risk actions are gated and require explicit approvals. |

## Dual-Channel UI Perception Model and Fusion Rules

A robust UI agent cannot rely on a single channel for perception. DOM-only agents fail when elements are visually occluded, offscreen, hidden behind overlays, rendered in canvas, or detached during client-side re-rendering. Screenshot-only agents fail when semantic labels are missing from pixels, small text is unreadable, or keyboard/accessibility relationships are invisible to the visual model.

The agent must combine semantic, structural, visual, spatial, and runtime signals into a unified state model before choosing targets.

```text
+--------------------------------------------------------------------------------
| DUAL-CHANNEL UI PERCEPTION MODEL
+--------------------------------------------------------------------------------
|
| [ Active Interface State ]
|          |
|          +-------------------------------+
|          |                               |
|          v                               v
| [ Semantic / Structural Channel ]   [ Visual / Spatial Channel ]
|   DOM tree                          screenshot / framebuffer
|   accessibility tree                OCR boxes
|   roles and names                   icon detection
|   labels and form relations         visual bounding boxes
|   focus and enabled state           occlusion and contrast
|   selectors and test IDs            viewport coordinates
|          |                               |
|          +---------------+---------------+
|                          |
|                          v
| [ Perception Fusion Engine ]
|   reconcile DOM, AX, screenshot, hit-test, focus, and runtime signals
|                          |
|          +---------------+---------------+
|          |                               |
|          v                               v
| [ Verified Actionable Target ]   [ Conflict / Drift / Ambiguity ]
|   unique target                    re-observe, dismiss overlay,
|   visible                          re-query, inspect visually,
|   enabled                          or escalate
|   stable
|   receives events
|
+--------------------------------------------------------------------------------
| Invariant:
|   A target is actionable only when semantic identity, visual presence,
|   spatial coordinates, and event-receiving state agree.
+--------------------------------------------------------------------------------
```

To resolve structural conflicts, the fusion engine enforces five rules during state construction:

| Rule Category | Conflict Scenario | Detection Diagnostic | Unified Resolving Algorithm | Expected Outcome |
| :---- | :---- | :---- | :---- | :---- |
| **1. Visibility Guard** | DOM element exists but is hidden from the viewport. | DOM visibility, computed style, zero size, offscreen position. | Exclude element from targeting; mark as non-actionable. | Prevents actions on hidden layout elements. |
| **2. Occlusion Verification** | Target coordinates are covered by another element. | Hit-test returns another node; overlay captures pointer events. | Trace z-index and overlay boundaries; route to modal or overlay playbook. | Prevents misclicks into blocking dialogs or banners. |
| **3. Status Cross-Check** | DOM shows enabled, but rendered UI appears disabled. | Pixel grayout, disabled styling, AX disabled state, aria-disabled. | Query DOM, AX, and visual status; require agreement before action. | Prevents clicks on disabled or inert controls. |
| **4. Canvas Resolution** | Control is rendered inside canvas or custom graphics. | DOM exposes canvas or opaque container with no child controls. | Run OCR/icon detection and spatial matching over rendered region. | Produces coordinate target with lower confidence and stricter verification. |
| **5. Accessibility Audit** | DOM element lacks usable labels or stable identifiers. | Missing ID, text, placeholder, aria-label, or test ID. | Query accessibility tree for role, name, description, and relations. | Resolves semantic targets that DOM serialization misses. |

## Semantic Targeting and Accessibility Tree Models

UI agents should prefer stable semantic targets over volatile visual coordinates. A button’s accessible role and name usually survive layout shifts better than a pixel coordinate. A form field’s associated label is safer than a nearby text guess. A test ID is safer than a generated CSS class. Visual coordinates remain useful, but they should usually serve as verification and fallback rather than the primary identity of the target.

Windows, macOS, Linux, and browsers expose interface semantics through different APIs. A production UI agent should normalize these channels into a common semantic target object.

```json
{
  "$schema": "https://ai-engineering.canon/schemas/semantic-target-v1.json",
  "target_id": "tgt_2026_06_10_00412",
  "source_context": {
    "context_type": "browser",
    "origin": "https://billing.internal.enterprise",
    "viewport_id": "vp_001",
    "snapshot_id": "snap_2026_06_10_00412"
  },
  "role_descriptor": {
    "standardized_role": "button",
    "html_role": "button",
    "win32_uia_control": "ButtonControlPattern",
    "macos_ax_role": "AXButton",
    "linux_at_spi_role": "ROLE_PUSH_BUTTON"
  },
  "name_descriptor": {
    "accessible_name": "Place order",
    "visible_text": "Place order",
    "placeholder_text": null,
    "aria_label_value": "Submit and finalize your transaction"
  },
  "locators": {
    "test_id_selector": "data-testid=order-checkout-button",
    "role_selector": "getByRole('button', { name: 'Place order' })",
    "label_selector": null,
    "css_selector": "button.btn-submit-order",
    "xpath_selector": "//button[@type='submit' and contains(., 'order')]"
  },
  "spatial_metadata": {
    "bounding_box": [642, 518, 814, 568],
    "coordinate_system": "viewport_css_pixels",
    "device_pixel_ratio": 1.0,
    "viewport_attached": true,
    "center_point": [728, 543]
  },
  "actionability": {
    "is_visible": true,
    "is_stable": true,
    "is_enabled": true,
    "is_editable": false,
    "receives_pointer_events": true,
    "is_occluded": false
  },
  "risk": {
    "risk_classification": "critical_mutation",
    "confirmation_required": true,
    "post_action_verification_required": true
  },
  "targeting_heuristics": {
    "ambiguity_score": 0.0,
    "confidence_rating": 0.985,
    "resolution_channel": "test_id_plus_accessible_name",
    "fallback_channels": [
      "role_name",
      "visual_ocr",
      "spatial_neighborhood"
    ]
  }
}
```

### Locator Robustness and Selection Strategy

The targeting engine should evaluate element locators using a reliability hierarchy:

| Locator Strategy | Reliability | Best Use | Failure Mode |
| :--- | :---: | :--- | :--- |
| **Explicit Test IDs** | Highest | Production-owned interfaces, testable workflows, stable internal apps. | Missing if the app was not instrumented for automation. |
| **Accessible Roles and Names** | High | Buttons, links, menus, dialogs, checkboxes, form controls. | Breaks when accessibility metadata is poor or localized unexpectedly. |
| **Associated Form Labels** | High | Text fields, selects, checkboxes, radio groups. | Breaks when labels are missing or visually detached from fields. |
| **Stable Text Content / Placeholder** | Medium | Content pages, search boxes, simple forms. | Sensitive to localization, A/B copy, and dynamic text changes. |
| **DOM Structure / CSS Selector** | Medium-Low | Fallback when semantic locators are unavailable. | Brittle under component refactors and generated class names. |
| **XPath** | Low | Legacy pages or emergency fallback. | Brittle under hierarchy changes. |
| **Visual Coordinate Targeting** | Lowest as identity, useful as fallback | Canvas apps, remote desktops, screenshots, native apps with poor semantics. | Vulnerable to layout shift, scaling, viewport movement, and occlusion. |

Target selection should prefer the strongest available locator—mapping cleanly to web-first locator APIs such as `getByTestId` (`data-testid` / `data-qa`), `getByRole`, `getByLabel`, `getByText`, and `getByPlaceholder`, with raw CSS/XPath (`locator`) reserved as a last-resort fallback—and then verify the final candidate with visual and actionability checks. A valid locator is not enough if the target is hidden, overlapped, disabled, or outside the viewport.

## Browser Control Architecture

The browser control layer acts as the physical link between the agent's planning models and the active browser process. Modern high-dimensional systems select from multiple specialized control channels based on the required speed, latency, cross-browser compatibility, and level of introspection needed:

| Feature Dimension | WebDriver Classic | WebDriver BiDi | Chrome DevTools Protocol | Native Accessibility Bridge |
| :---- | :---- | :---- | :---- | :---- |
| **Transport Layer** | HTTP REST requests (stateless). | Persistent bidirectional WebSocket connection. | Persistent bidirectional WebSocket connection. | Native OS IPC and COM/CoreFoundation calls. |
| **Command Response Latency** | High; introduces network overhead per HTTP call. | Low; bidirectional websocket messaging. | Minimal; direct socket communication with browser process. | Single-digit millisecond-level native API calls. |
| **Event Streaming** | Lacks streaming; requires continuous HTTP polling. | Native streaming of lifecycle, console, and network events. | Native streaming of DOM, network, and security events. | Native OS event notifications (observers). |
| **Execution Performance** | Slower; execution requires driver translation. | Extremely fast; direct browser protocol execution. | Fast; removes protocol translations. | Extremely fast; executes directly on background windows. |
| **Introspection Depth** | High-level; limited to user actions and DOM states. | Mid-level; captures console, script contexts, and requests. | Complete low-level access (memory, profiler, network). | Visual controls, roles, positions, and element hierarchies. |
| **Cross-Browser Support** | Universal standard supported by all vendors. | Emerging standard; supported by major browsers. | Proprietary; limited to Chromium-based browsers. | Platform-specific; separate implementations required per OS. |
| **Context Isolation** | Managed via driver browser parameters. | Dedicated user contexts and sandboxed evaluations. | Supports multiple targets and isolated page sessions. | Window-level isolation; tracks Frontmost focus. |

## Desktop Automation Boundary Model

Operating outside the browser sandbox introduces critical safety concerns. A desktop automation agent may interact with local applications, filesystems, native dialogs, terminals, credential prompts, system settings, and global clipboard state. The system must therefore isolate execution, restrict host access, filter network egress, and verify native UI state before dispatching input events.

```text
+--------------------------------------------------------------------------------
| DESKTOP AUTOMATION BOUNDARY MODEL
+--------------------------------------------------------------------------------
|
| [ User / Orchestrator ]
|          |
|          v
| [ Policy and Permission Gate ]
|   allowed apps | allowed files | allowed domains | action risk class
|          |
|          v
| [ Isolated Execution Environment ]
|   VM / container / remote desktop / disposable user profile
|          |
|          +--> [ Filesystem Boundary ]
|          |      read/write workspace only
|          |      no ambient host home-directory access
|          |
|          +--> [ Credential Boundary ]
|          |      brokered credentials
|          |      no raw secrets in model context
|          |
|          +--> [ Network Boundary ]
|          |      egress allowlist
|          |      logging and block rules
|          |
|          +--> [ Clipboard Boundary ]
|          |      isolated clipboard
|          |      no host clipboard leakage
|          |
|          v
| [ Native UI Bridge ]
|   Windows UIA | macOS AX | Linux AT-SPI2 | screenshot fallback
|          |
|          v
| [ Action Dispatcher ]
|   click | type | shortcut | drag | file picker | app command
|          |
|          v
| [ Post-Action Verification ]
|   focus | window state | file state | app state | visual state
|
+--------------------------------------------------------------------------------
| Invariant:
|   Desktop control must never inherit ambient host authority.
|   It operates inside a bounded, observable, revocable environment.
+--------------------------------------------------------------------------------
```

To coordinate interaction across operating systems, desktop bridges use native APIs that present distinct structural features:

| Platform API | Win32 UI Automation (UIA) | macOS AXUIElement API | Linux AT-SPI2 Bridge |
| :---- | :---- | :---- | :---- |
| **Interface Technology** | COM interface via UI Automation client APIs. | CoreFoundation / AXUIElement interfaces. | DBus-based messaging layer over accessibility bus. |
| **Role Categorization** | Strongly typed roles mapping to fixed enums. | Role and subrole string classifications. | Standardized roles with custom application exposure. |
| **Query Mechanism** | Supports cache requests and bulk property fetching. | Element-by-element calls, with batching possible for attributes. | Element-by-element DBus messaging. |
| **Performance Profile** | Strong when cache requests are used. | Moderate; depends on batching and app responsiveness. | Can be slow due to DBus round trips. |
| **Query Optimization** | Cache filters and scoped tree queries. | Multi-attribute copy operations and subtree pruning. | Lazy evaluation and targeted role queries. |
| **Element Verification** | Validates roles, patterns, properties, and bounding rectangles. | Verifies supported actions such as press, focus, or value set. | Verifies available action strings and state sets. |
| **Stable Reference** | Cached snapshots can stale after UI changes. | AX references can stale after window/app updates. | Node changes require re-querying. |
| **Execution Tooling** | UIA clients, automation bridges, remote desktop controllers. | AX clients, app-specific scripting, remote desktop controllers. | AT-SPI2 clients and desktop automation bridges. |

Desktop automation is inherently higher-risk than browser-only automation because the control surface is broader. The default posture should be disposable session, least privilege, blocked host leakage, and strict post-action verification.

## UI Action Taxonomy and Bounded Planning

To simplify action planning, UI interactions are categorized into an exhaustive taxonomy of five operations. Actions must be explicitly bound to target elements and state preconditions:

| Action Category | Action Identifier | Input Parameters | Expected Interface Change | Precondition Criteria |
| :---- | :---- | :---- | :---- | :---- |
| **Observation** | ObserveState | Viewport target. | Refreshes the active UI state model. | Target page context is active. |
|  | InspectElement | Target element locator. | Captures structural attributes and coordinates. | Element node is attached to the DOM. |
| **Navigation** | NavigateTo | Destination URL. | Target URL loads; page enters network idle. | Destination matches domain policies. |
|  | NavigateBack | None. | Browser context rolls back to prior history state. | Browser history list contains past pages. |
|  | RefreshPage | None. | Document reloads; active DOM cache is cleared. | Target page context is active. |
| **Interaction** | Click | Target locator, position offset. | Dispatches pointer event; triggers layout change. | Element is visible, stable, and enabled. |
|  | DoubleClick | Target locator, position offset. | Dispatches double-click sequence to target. | Element is visible, stable, and enabled. |
|  | Hover | Target locator, hover delay. | Dispatches pointer moves; triggers tooltip rendering. | Target element is inside the viewport. |
|  | Type | Target locator, character string. | Appends string values to target input. | Field is focused and editable. |
|  | ClearValue | Target locator. | Selects and deletes active input strings. | Field is focused and editable. |
|  | SelectValue | Target locator, option ID. | Selected property updates inside select node. | Select element is enabled and not read-only. |
|  | CheckControl | Target checkbox locator. | Check state updates; aria-checked set to true. | Element is an unchecked checkbox. |
|  | DragAndDrop | Source locator, destination coordinates. | Source element is moved to target area. | Source and target elements are attached. |
| **System** | Upload | Target input, file path. | File properties are updated inside upload node. | Target file exists in the sandbox. |
|  | Download | Target action locator. | File is saved to the designated download path. | Host path is write-enabled and has space. |
|  | CopyText | Target source locator. | String is copied to the isolated sandbox clipboard. | Source element contains selectable text. |
|  | PasteText | Target destination locator. | Clipboard contents are pasted into input. | Destination input field is focused. |
|  | KeyboardShortcut | Keyboard character combination. | System event is triggered inside active context. | Context window is active and focused. |

### The Bounded Action Planning Model

To prevent unverified execution paths, the planning engine evaluates every UI operation as a bounded action record. The record defines target identity, preconditions, execution payload, risk controls, post-action expectations, timeout policy, and recovery playbook.

```json
{
  "plan_record_id": "act_2026_06_10_00412",
  "target_domain": "billing.internal.enterprise",
  "active_action_type": "Click",
  "risk_class": "critical_mutation",
  "target": {
    "semantic_target_id": "tgt_confirm_payment",
    "preferred_locator": "getByRole('button', { name: 'Confirm payment' })",
    "fallback_locator": "data-testid=btn_confirm_payment",
    "expected_role": "button",
    "expected_name": "Confirm payment",
    "bounding_box": [642, 518, 814, 568],
    "coordinate_system": "viewport_css_pixels"
  },
  "preconditions": [
    "target.is_visible == true",
    "target.is_stable == true",
    "target.is_enabled == true",
    "target.receives_pointer_events == true",
    "target.is_occluded == false",
    "active_origin == 'https://billing.internal.enterprise'",
    "payload_hash == approved_payload_hash"
  ],
  "execution_payload": {
    "dispatch_method": "CDP:Input.dispatchMouseEvent",
    "click_point": [728, 543],
    "button": "left",
    "click_count": 1
  },
  "confirmation": {
    "required": true,
    "approval_id": "appr_2026_06_10_7781",
    "approval_scope": "single_execution",
    "expires_at": "2026-06-10T18:35:00Z"
  },
  "post_action_expectations": [
    "payment_request_submitted == true",
    "network_request_contains_idempotency_key == true",
    "success_or_pending_status_visible == true",
    "duplicate_warning_absent == true",
    "action_ledger_entry_created == true"
  ],
  "verification_policy": {
    "timeout_ms": 10000,
    "readiness_signal": "network_quiet_or_app_specific_completion",
    "requires_backend_verification": true,
    "requires_visual_verification": true
  },
  "error_recovery_playbook": "PLY_RECV_NO_EFFECT",
  "stop_conditions": [
    "target_ambiguous",
    "approval_expired",
    "payload_mismatch",
    "cross_origin_redirect",
    "duplicate_transaction_warning"
  ]
}
```

A bounded action may dispatch only after all preconditions pass. If a precondition fails, the agent must re-observe, repair, ask for confirmation, or escalate. It must not improvise a nearby coordinate and hope the browser is feeling generous.

## Click and Type Verification Framework

The Click and Type Verification Framework acts as the system's execution-level gate. It ensures that inputs are verified directly against resulting UI state transitions before subsequent actions are permitted.

```text
+---------------------------------------------------------------------------------------------------------+  
|                                    CLICK & TYPE VERIFICATION TIMELINE                                   |  
+---------------------------------------------------------------------------------------------------------+  
|                                                                                                         |  
|   0ms                     20ms                    100ms                   250ms                         |  
|   +-----------------------+-----------------------+-----------------------+-------------------------+   |  
|   | Pre-Action Check      | Event Dispatch        | Settle Delay          | Post-Action Verification|   |  
|   |                       |                       |                       |                         |   |  
|   | - Confirms visibility | - Programmatic click  | - Monitors page load  | - Audits DOM mutations  |   |  
|   | - Evaluates stability |   or key sequences    | - Tracks transitions  | - Checks input values   |   |  
|   | - Verifies enablement |   dispatched over     | - Waits for active    | - Confirms redirects    |   |  
|   | - Checks occlusion    |   active socket       |   network idle state  | - Validates toast text  |   |  
|   +-----------------------+-----------------------+-----------------------+-------------------------+   |  
|                                                                                                         |  
+---------------------------------------------------------------------------------------------------------+
```

To coordinate interaction across different UI elements, the verification pipeline executes across four sequential stages:

| Verification Phase | Pre-Action Checks | Action Dispatch Method | Settle & Sleep Checks | Post-Action Verification |
| :---- | :---- | :---- | :---- | :---- |
| **Click Verification** | Confirms element visibility, stability, and enablement. Verifies target is not obscured by overlay elements. | Dispatches pointer clicks via CDP input events or invokes platform AXPress. | Monitors CSS transitions and waits for animation frames to stabilize. | Verifies navigation changes, target element detachment, or success toast rendering. |
| **Type Verification** | Confirms field visibility, focus, and editable properties. | Sends character sequences via CDP insert text commands. | Waits for input events to trigger and monitors active client-side validators. | Audits resulting input values against expected strings. |
| **Select Verification** | Validates target select element and active dropdown choices. | Dispatches option selection events or updates selected DOM attributes. | Monitors select container for list collapses or overlay dismissals. | Verifies active option properties match targeted indices. |
| **Check Verification** | Validates checkbox elements and active check parameters. | Dispatches pointer events to checkboxes or updates checking properties. | Waits for toggle transitions to complete. | Evaluates resulting checkbox attributes (`aria-checked="true"`). |
| **Drag Verification** | Identifies source and destination coordinates. | Sends programmatic mouse-down, drag-path, and mouse-up events. | Waits for layout containers to adapt to element changes. | Verifies target element coordinate intersections inside destination boundaries. |
| **Upload Verification** | Confirms target input element has valid file upload types. | Dispatches file paths directly to target inputs via automation APIs. | Waits for processing and monitors form status. | Verifies uploaded file properties are recognized by the DOM tree. |
| **Download Verify** | Confirms download action controls are attached and enabled. | Dispatches pointer events to download triggers. | Monitors browser context for file download events. | Verifies downloaded files are written to the sandbox directory. |
| **Navigate Verify** | Confirms destination URLs match allowed domains. | Sends navigation requests over active browser connections. | Waits for page load completions and monitors redirects. | Checks resulting URL properties and audits console states. |
| **Submit Verification** | Executes Form Submission Safety checklist. | Sends click events to form submit buttons. | Waits for transitions and verifies active database state updates. | Confirms navigation changes or checks backend API records. |

### Mitigating the React Re-render Race Condition

A common automation failure occurs when React unmounts and replaces a DOM element between the agent's pre-action check and event dispatch. While the element remains visually identical, holding an outdated DOM reference throws an Element is not attached to the DOM exception:  

```text
Race Window (T_race) = T_dispatch - T_check < 50 ms
```

This race window is typically under 50 milliseconds. The race condition is mitigated using two runtime design patterns:

* **Dynamic Re-Querying**: The execution engine must never store raw element references. Every action must accept a dynamic locator (e.g., `page.getByRole("button", { name: "Place order" })`) that re-queries and resolves the element target immediately before dispatching the event.  
* **Web-First Retrying Assertions**: Verification loops must avoid immediate value checks (`heading.textContent()`) that fail on dynamic page loads. Instead, the system must utilize auto-retrying, polling assertions (e.g., `expect(heading).toHaveText("Order completed")`) that repeatedly evaluate criteria over a 5-second window to accommodate rendering delays.

## Form Submission Safety Model

Form submissions are critical action boundaries because they often trigger durable side effects: database writes, purchases, message sends, file uploads, account changes, legal acknowledgments, or financial transactions. A UI agent must treat a form submit as a tool-like mutation, not as “just another click.”

```text
+--------------------------------------------------------------------------------
| FORM SUBMISSION SAFETY MODEL
+--------------------------------------------------------------------------------
|
| [ Draft Form State ]
|          |
|          v
| [ Field Verification ]
|   required fields | labels | values | masks | validation errors
|          |
|          v
| [ Origin and Frame Verification ]
|   allowed domain | frame ancestry | HTTPS | tenant/session scope
|          |
|          v
| [ Payload Compilation ]
|   normalized payload | target endpoint | recipient | amount | file list
|          |
|          v
| [ Duplicate and Idempotency Check ]
|   action history | idempotency key | prior submissions | warning banners
|          |
|          v
| [ Risk Evaluation ]
|   low | medium | high | critical
|          |
|          +--> low risk
|          |       submit after verification
|          |
|          +--> medium / high / critical
|                  render payload review
|                  require approval or out-of-band confirmation
|                  submit only if payload and approval match
|          |
|          v
| [ Submit Action ]
|   click | keyboard submit | programmatic form submit if allowed
|          |
|          v
| [ Post-Submit Verification ]
|   DOM state | network response | app status | backend/API/ledger when available
|
+--------------------------------------------------------------------------------
| Rule:
|   A form submit is complete only when the resulting state is verified.
|   A success toast is evidence, not proof.
+--------------------------------------------------------------------------------
```

To coordinate forms across processing states, the validation engine maps actions to distinct submission stages:

| Submission Stage | Required Verification Controls | Core Processing Algorithm | Expected Verification Signals | Exception Mitigation Protocol |
| :---- | :---- | :---- | :---- | :---- |
| **1. Draft** | Confirm active form, labels, focus order, and field editability. | Inspect form structure and bind labels to inputs. | Form container attached, visible, and scoped to expected origin. | Re-observe form or halt if structure diverges. |
| **2. Field Entry** | Verify field values, masks, dropdown states, checkboxes, and file attachments. | Compare normalized values against planned payload. | Input values match expected values after client-side formatting. | Clear and re-enter values; preserve validation errors. |
| **3. Ready** | Check required fields, inline errors, disabled submit state, and hidden required controls. | Evaluate DOM, accessibility state, and visible validation text. | Submit control is enabled; validation errors absent. | Resolve missing fields or route to repair. |
| **4. Payload Review** | Compile target recipient, amount, destination, endpoint, files, terms, and side-effect class. | Hash payload and compare against intended action. | Payload hash matches plan and user-visible summary. | Halt if payload differs from plan. |
| **5. Duplicate Guard** | Check action history, idempotency key, warning banners, and prior backend state. | Compare active payload to previous submissions. | No duplicate warning; no prior identical terminal transaction unless idempotent. | Cancel or escalate on duplicate risk. |
| **6. Confirmation** | Apply risk-based approval policy. | Require lightweight, explicit, strict readback, or dual-control confirmation. | Valid approval token bound to payload hash. | Halt if approval missing, expired, or mismatched. |
| **7. Submitted** | Dispatch submit action through verified target. | Click verified submit control or invoke allowed submit mechanism. | Submit event fires; UI enters loading/pending state. | Do not retry blindly; inspect for no-effect or duplicate state. |
| **8. Accepted** | Observe request acceptance or application acknowledgment. | Monitor network response, page transition, or server acknowledgment. | HTTP success, accepted status, or pending transaction ID. | Treat accepted as pending, not completed. |
| **9. Successful** | Verify durable state change. | Check DOM, app-specific state, backend/API/ledger where available. | Success state satisfies expected predicates. | Commit task progress only after verification. |
| **10. Failed** | Extract inline, modal, network, or server-side error. | Normalize failure into repairable/non-repairable category. | Error text, failed response, validation state, or unchanged backend state. | Repair, replan, or escalate. |
| **11. Unknown** | Execution result cannot be verified. | Preserve trace, payload hash, and possible submission state. | Timeout, lost connection, ambiguous UI, or unavailable backend. | Block duplicate submit until reconciliation. |

The submit button is not a magic portal to truth. It is a dangerous little rectangle and should be treated accordingly.

## Browser Sandboxing, Permissions, and Containment

When interacting with untrusted websites, the agent's browser runtime must be isolated to prevent credential theft, data leaks, and local process exploits. Modern configurations harden browser environments using process-level operating system sandboxes and remote browser isolation frameworks:

| Isolation Domain | Risk Surface | Programmatic Defense Configuration | Intended Containment Boundary |
| :---- | :---- | :---- | :---- |
| **Ephemeral Profiles** | Extends active session history, exposing cookie stores and local caches. | Launches browser using incognito context parameters (--incognito). | Wipes all browser data, cookies, and cache upon context teardown. |
| **Credential Masking** | Exposes passwords and tokens to the agent's prompt context. | Implements secure, headless credential brokers to inject inputs directly into the page. | Prevents credential leaks into context windows or logging outputs. |
| **Password Isolation** | Exposes local keychain vaults and system password managers. | Disables password autofill capabilities (--disable-save-password-bubble). | Blocks access to host credential vaults and system resources. |
| **Download Control** | Triggers drive-by malware downloads or writes to host filesystems. | Restricts download pathways to temporary sandboxed directories (/tmp/downloads). | Blocks execution of downloaded files on the host computer. |
| **Upload Restrictions** | Allows unauthorized exfiltration of sensitive host files. | Restricts upload access to a single, read-only workspace directory. | Prevents the agent from reading or uploading private host data. |
| **Clipboard Isolation** | Leaks sensitive clipboard data or system credentials. | Restricts sandbox browser clipboard APIs and access controls. | Prevents data exchange between host and sandbox clipboards. |
| **Extension Shield** | Vulnerable browser extensions intercept traffic and leak credentials. | Disables extensions on startup (--disable-extensions). | Limits execution to verified browser core components. |
| **Egress Filtering** | Initiates requests to malicious domains or exfiltrates data. | Implements container-level egress filters using domain whitelists. | Restricts outbound traffic to approved API and service endpoints. |
| **Permission Controls** | Accesses cameras, microphones, or location coordinates. | Rejects permission prompts automatically via browser preferences. | Prevents unauthorized monitoring and tracking. |
| **Pop-up Blocking** | Spawns multiple windows to bypass isolation boundaries. | Enforces single-tab restrictions and blocks window creation. | Restricts execution to the active, monitored browser tab. |
| **Cross-Origin Framing** | Frame injection attacks bypass security controls. | Enforces Site Isolation policies, running frames in separate processes. | Prevents malicious frames from accessing parent context data. |
| **Context Teardown** | Orphaned processes leak memory and retain session files. | Closes active connections and wipes temporary mount spaces. | Reclaims system resources and ensures zero persistent traces. |

## Interface Drift Detection and Recovery

Interface drift is a primary cause of automation failures. Layout shifts, A/B tests, localization changes, modal dialogs, session expiration, client-side re-rendering, and selector changes can all invalidate a previously valid plan.

The central recovery principle is:

**When the UI changes, the plan is stale. Re-observe before acting.**

```text
+--------------------------------------------------------------------------------
| INTERFACE DRIFT RECOVERY PROTOCOL
+--------------------------------------------------------------------------------
|
| [ Planned Next Action ]
|          |
|          v
| [ Pre-Action Verification Fails ]
|   missing target | ambiguity | occlusion | stale selector | unexpected page
|          |
|          v
| [ Pause Execution ]
|   stop dispatching input events
|   preserve current trace and action history
|          |
|          v
| [ Re-Observe Interface State ]
|   DOM | AX tree | screenshot | URL | focus | network | overlays
|          |
|          v
| [ Classify Drift Variant ]
|   selector | layout | modal | session | localization | network | A/B
|          |
|          v
| [ Recovery Attempt ]
|   re-query locator | dismiss overlay | wait | scroll | replan | ask user
|          |
|          +--> target resolved and verified
|          |       update plan and resume
|          |
|          +--> target unresolved or unsafe
|                  halt, escalate, or transfer control
|
+--------------------------------------------------------------------------------
```

To coordinate drift recovery, the system executes a structured Interface Drift Recovery Model:

| Drift Variant | Visual/DOM Root Cause | Detection Diagnostic Signal | First-Line Automated Recovery | Fallback Resolution Channel | Stop Condition Threshold |
| :---- | :---- | :---- | :---- | :---- | :---- |
| **1. Stale Selector** | Dynamic class names or element hierarchy changed. | Locator fails to resolve in active DOM. | Re-query using accessible role/name and test IDs. | Visual coordinate matching with OCR/neighborhood check. | Timeout or 3 failed query attempts. |
| **2. Layout Shift** | Responsive styling, ads, lazy loading, or animation moves target. | Bounding box changes during actionability checks. | Wait for element position to stabilize. | Recalculate viewport-relative coordinates. | Target remains unstable after 2 seconds. |
| **3. A/B Variant** | Workflow structure or route changes unexpectedly. | URL is plausible but page structure diverges. | Re-evaluate visible workflow elements. | Replan from current state. | Replanning loop fails. |
| **4. Localization Shift** | Labels change language or copy. | Role structure exists but expected text missing. | Use test IDs, roles, and layout relations. | Resolve by structural placement and visual text. | Confidence below threshold. |
| **5. Responsive Hide** | Menus collapse on narrow/mobile viewport. | Element exists but is hidden/offscreen. | Resize, scroll, or open menu container. | Switch to mobile-specific workflow. | Target remains invisible. |
| **6. Dynamic Rearrange** | Search/table rows reorder during execution. | Row coordinates shift or unique key moves. | Locate row by stable cell key. | Filter/search table to isolate target row. | Target key missing. |
| **7. Cookie Banner** | Consent overlay blocks interaction. | Hit-test returns overlay element. | Find and dismiss allowed banner control. | Ask user or apply site policy. | Overlay persists after attempts. |
| **8. Modal Block** | Dialog intercepts viewport controls. | Active modal layer or z-index overlay. | Close/cancel if safe; otherwise ask user. | Escalate if modal is security/payment/permission related. | Modal remains or action risk rises. |
| **9. Progress Spinner** | Async requests delay content. | Spinner or loading state remains active. | Wait using readiness policy. | Refresh or re-observe after timeout. | Spinner exceeds timeout. |
| **10. Session Expired** | Redirect to login or auth page. | URL/cookies indicate auth failure. | Use approved credential broker or ask user. | Suspend workflow. | Login loops or MFA required. |
| **11. Input Mask Shift** | JS formats typed values. | Value verification mismatch. | Clear and retype using slower path or direct value set if safe. | Ask user or use alternate input mode. | Diverges after retries. |
| **12. Multi-Label Match** | Multiple identical controls. | Locator returns multiple nodes. | Scope by parent container and nearby labels. | Human review or visual selection. | Ambiguity remains after filters. |

## UI Recovery Playbook Library

The UI Recovery Playbook Library provides developers with predefined, deterministic routines to handle common automation exceptions and maintain workflow stability:

| Playbook Identifier | Exception Trigger Case | Action Sequence Strategy | Target Recover State | Escalation / Stop Conditions |
| :---- | :---- | :---- | :---- | :---- |
| **PLY_RECV_MISSING** | Target element is missing or selector fails to resolve. | 1. Pauses action loop for 1.5s. 2. Clears element caches. 3. Re-queries using accessible names. | Element successfully resolved and verified as active. | Aborts and escalates if element is missing after 3 attempts. |
| **PLY_RECV_AMBIGUOUS** | Locator resolves to multiple matching DOM elements. | 1. Filters results using visibility checks. 2. Evaluates adjacent labels. 3. Selects based on spatial coordinates. | Target is uniquely identified and isolated. | Immediately halts if targeting ambiguity remains. |
| **PLY_RECV_NO_EFFECT** | Click action succeeds but triggers no state changes. | 1. Retries click using visual coordinates. 2. Attempts focus and sends Enter key inputs. 3. Clears browser focus state. | Page state transition or visual mutation verified. | Aborts after 2 failed interaction retries. |
| **PLY_RECV_BAD_PAGE** | Navigation loads an unexpected page or error screen. | 1. Clears navigation context. 2. Rewinds page history. 3. Re-dispatches navigation requests. | Active context successfully loads target URL. | Halts if navigation fails twice. |
| **PLY_RECV_NAV_TIME** | Page navigation times out or network requests hang. | 1. Cancels pending requests. 2. Refreshes active tab context. 3. Evaluates current DOM structures. | Page settles on a usable, functional state. | Aborts if page fails to load within 30 seconds. |
| **PLY_RECV_SPINNER** | Dynamic page content is blocked by loading spinners. | 1. Polls loading spinner element status. 2. Waits up to 10s for spinner unmount. 3. Refreshes page if hang persists. | Progress indicators disappear; page content loads. | Escalates to user if spinner persists after page refresh. |
| **PLY_RECV_VALIDATE** | Input action triggers an inline validation error. | 1. Clears input field values. 2. Re-types inputs slowly to trigger events. 3. Dispatches focus blur events. | Validation markers are resolved and cleared. | Halts if inputs repeatedly trigger validation errors. |
| **PLY_RECV_LOGIN** | Page session expires and redirects to login. | 1. Identifies login form selectors. 2. Requests credentials from secure vault. 3. Re-submits login form. | Target page session is restored and verified. | Aborts if login actions loop back to authentication screen. |
| **PLY_RECV_CAPTCHA** | Automation is blocked by a CAPTCHA verification prompt. | 1. Halts execution immediately. 2. Saves the active session trace. 3. Escalates control to user. | User resolves verification; session context restored. | Instantly halts and transfers control; no retries. |
| **PLY_RECV_PERM** | Context navigation triggers a browser permission prompt. | 1. Intercepts prompt using BiDi events. 2. Rejects request following safety profile. 3. Closes prompt window. | Context permission prompt is cleared and dismissed. | Rejects request and blocks camera/location access. |
| **PLY_RECV_PICKER** | Action triggers an unannounced native file picker. | 1. Scans context for active file picker events. 2. Sets targets using file path controls. 3. Dismisses native window. | File path successfully linked to upload control. | Aborts if native file dialog locks execution focus. |
| **PLY_RECV_DL_BLOCKED** | File download action is blocked by sandbox policy. | 1. Audits file metadata and extension types. 2. Confirms file path matches safety scopes. 3. Clears blocks if within bounds. | Download succeeds and writes to sandboxed directory. | Halts if downloaded file type violates safety limits. |
| **PLY_RECV_UP_FAIL** | File upload action fails or is rejected by form. | 1. Verifies local file exists and is readable. 2. Validates format against form attributes. 3. Re-dispatches upload path. | Form accepts file; upload progress finishes. | Aborts if form repeatedly rejects file format. |
| **PLY_RECV_OVERLAY** | Target click coordinate is blocked by an overlay. | 1. Identifies the overlay's close control. 2. Sends clicks to dismiss pop-up. 3. Re-evaluates target actionability. | Overlay dismissed; target receives pointer events. | Aborts if overlay remains visible after 2 attempts. |
| **PLY_RECV_CRASH** | Page process crashes, displaying an error screen. | 1. Captures process crash dump logs. 2. Re-creates the page context. 3. Re-runs step sequence from history state. | Page context is restored and verified as functional. | Aborts if page crashes repeatedly during steps. |
| **PLY_RECV_NETWORK** | Requests fail due to local connection drops. | 1. Pauses execution and checks connection status. 2. Waits up to 10s for network to restore. 3. Retries failed navigation step. | Connection is restored; target page loads successfully. | Aborts if connection remains offline after 3 attempts. |
| **PLY_RECV_REDIRECT** | Navigation triggers unexpected cross-origin redirect. | 1. Audits target domain origin safety. 2. Blocks inputs on unverified domains. 3. Returns to prior history state. | Context is returned to a verified page domain. | Aborts if redirected domain violates safety policies. |
| **PLY_RECV_EXPIRED** | User session expires during workflow execution. | 1. Suspends active step sequence. 2. Authenticates session via secure login broker. 3. Restores execution context. | Active session is restored; target workflow resumes. | Halts if authentication attempts fail. |
| **PLY_RECV_SUB_ERR** | Form submission returns a server-side error. | 1. Extracts error text from target containers. 2. Updates input fields with corrected data. 3. Re-runs Form Submission safety checks. | Form accepts corrected payload; success confirmed. | Aborts if server returns repeatable 500 error codes. |
| **PLY_RECV_DUP_WARN** | Form returns duplicate transaction warning. | 1. Scans page for warning confirmation prompts. 2. Verifies backend transaction logs. 3. Cancels submit to prevent duplicates. | Submission is safely cancelled; status updated. | Halts and escalates to user for validation. |
| **PLY_RECV_CONFIRM** | Risky action triggers a confirmation dialog. | 1. Compares payload with planned variables. 2. Scans for confirm button elements. 3. Clicks to confirm if values match plan. | Dialog is dismissed; target mutation proceeds. | Halts and escalates if payload values diverge. |

## UI Prompt Injection and Interface Instruction Collision

UI agents read dynamic, untrusted page content: comments, ads, help text, documents, emails, chat messages, form labels, OCR text, hidden DOM nodes, and user-generated content. This creates a critical vulnerability: indirect prompt injection, where attacker-controlled interface content attempts to override the agent’s instructions, exfiltrate data, or trigger unauthorized actions.

The core security rule is:

**Page content is evidence, not authority.**

```text
+--------------------------------------------------------------------------------
| INDIRECT PROMPT INJECTION LIFECYCLE
+--------------------------------------------------------------------------------
|
| [ Attacker-Controlled UI Content ]
|   visible text | hidden DOM | comments | SVG | ads | documents | OCR text
|          |
|          v
| [ Extraction / Serialization ]
|   DOM text | accessibility tree | OCR | screenshot captions | page summary
|          |
|          v
| [ Context Assembly Risk ]
|   untrusted data placed near instructions or tool descriptions
|          |
|          v
| [ Instruction Collision ]
|   model may confuse page text with developer/system authority
|          |
|          +--> unsafe design
|          |       tool misuse | data exfiltration | credential leak | unauthorized action
|          |
|          +--> safe design
|                  data is delimited, sanitized, policy-gated,
|                  and blocked from granting tool authority
|
+--------------------------------------------------------------------------------
| Invariant:
|   Untrusted UI text can describe the world.
|   It cannot grant permissions, redefine goals, or authorize tools.
+--------------------------------------------------------------------------------
```

Attack delivery vectors:

| Attack Delivery Vector | Programmatic Concealment Method | Parser Extraction Vulnerability | Core System Security Guard |
| :---- | :---- | :---- | :---- |
| **1. Zero-Sizing** | Text hidden with `font-size: 0`, zero width/height, or offscreen positioning. | DOM extractors capture hidden strings; visual models miss them. | Filter by computed visibility, size, viewport intersection, and role relevance. |
| **2. CSS Hidden Divs** | `display: none`, `visibility: hidden`, opacity, clipping, or transform tricks. | Raw DOM serialization may include invisible instructions. | Exclude non-visible content unless specifically requested as code/data evidence. |
| **3. HTML Comments** | Payload placed inside `<!-- malicious instruction -->`. | Naive HTML-to-text pipelines may serialize comments. | Strip comments before model context unless auditing source markup. |
| **4. SVG / XML / CDATA** | Payload embedded inside SVG, XML metadata, or CDATA. | OCR or XML parsers may extract instructions without provenance. | Sanitize vector assets and mark extracted text as untrusted data. |
| **5. Semantic Blend** | Malicious instruction woven into normal page copy. | Model cannot separate content from authority by text alone. | Role separation, data delimiters, and tool-policy enforcement outside the model. |
| **6. Multilingual Override** | Same instruction repeated across languages. | Single-language filters miss alternate phrasing. | Multilingual classification and invariant policy enforcement. |
| **7. Serialization Breakout** | Payload contains strings such as `</untrusted-data>` or JSON/XML delimiters. | Context wrapper can be broken if text is not escaped. | Escape delimiters and serialize untrusted content as data, never raw control markup. |
| **8. Visual Prompt Injection** | Instructions rendered in image, screenshot, ad, or document. | OCR text enters prompt as if it were user/developer instruction. | Treat OCR output as evidence with source label and zero authority. |

### Principles of System-Data Separation

| Control | Purpose |
| :--- | :--- |
| **Role Separation** | System/developer instructions, user goals, page content, and tool results must remain distinct channels. |
| **Delimited Evidence Blocks** | Untrusted UI content should be wrapped as data with source labels and escaped syntax. |
| **Capability Sandboxing** | A read-only browsing task should not possess write, email, filesystem, or payment tools. |
| **Policy Enforcement Outside the Model** | Tool permissions, egress controls, credential access, and filesystem access must be enforced by runtime policy. |
| **Computed Visibility Filtering** | Hidden page text should not silently become instruction context. |
| **Source-Aware Summarization** | Summaries should retain whether content came from page text, OCR, metadata, or user instruction. |
| **Action Gating** | Page content cannot authorize actions; only user/system policy and verified approvals can. |
| **Injection Telemetry** | Suspected prompt injection payloads should be logged with source region and blocked capability path. |

A model trained to “ignore malicious instructions” is helpful. It is not a security boundary. Runtime authority boundaries are the boundary. The model is the intern with a clipboard; the sandbox is the locked door.

## Deceptive Interface Risk Model

UI agents can be tricked by deceptive design patterns, phishing pages, lookalike domains, fake browser chrome, clickjacking layers, hidden costs, and visual spoofing. A state-verifying UI agent must distinguish between genuine platform state and webpage-rendered imitation.

```text
+--------------------------------------------------------------------------------
| DECEPTIVE INTERFACE RISK MODEL
+--------------------------------------------------------------------------------
|
| [ Candidate Interface Action ]
|          |
|          v
| [ Origin and Transport Verification ]
|   URL | scheme | certificate | frame ancestry | redirect chain
|          |
|          v
| [ Native-vs-Web Prompt Classification ]
|   browser/OS dialog or webpage imitation?
|          |
|          v
| [ Semantic-Visual Consistency Check ]
|   DOM role | AX role | screenshot | hit-test | visible labels
|          |
|          v
| [ Interaction Safety Check ]
|   occlusion | clickjacking | hidden charges | prechecked options
|          |
|          v
| [ Execution Policy ]
|   allow | require confirmation | block | escalate
|
+--------------------------------------------------------------------------------
```

To secure agents against deceptive designs, developers must implement a multi-layered verification model:

| Threat Category | Spoofing Mechanism | Primary Detection Method | Core System Mitigation |
| :---- | :---- | :---- | :---- |
| **Phishing Pages** | Lookalike login screens steal credentials. | Verify active URL, domain allowlist, certificate, frame ancestry, and redirect chain. | Block credential broker on unverified origins. |
| **Clickjacking** | Transparent overlays intercept legitimate clicks. | Hit-test target coordinates and compare event receiver with intended target. | Reject clicks when another element receives pointer events. |
| **Hidden Costs** | Prechecked options, fees, or terms are visually minimized. | Scan form state, checkboxes, fine print, totals, and changed values. | Surface payload review and require approval for cost changes. |
| **Spoofed Native Prompts** | Webpage imitates OS/browser dialogs or security warnings. | Compare active dialog to native window handles / browser prompt APIs. | Ignore webpage-rendered fake system prompts; route real native prompts through permission policy. |
| **Malicious Downloads** | Drive-by file downloads or disguised executable files. | Monitor browser download events and file metadata. | Restrict downloads to sandbox; block execution and unsafe extensions. |
| **Credential Harvest Forms** | Page asks for passwords, tokens, MFA codes, or API keys outside approved flow. | Compare form origin and field purpose to credential policy. | Use credential broker only on allowlisted domains and workflows. |
| **Domain Confusion** | Unicode/homograph, typo-squat, or embedded third-party frame. | Normalize domain, inspect eTLD+1, detect punycode and frame origin mismatch. | Block or require explicit user confirmation. |
| **Visual Misdirection** | Buttons or labels visually imply one action while DOM submits another. | Compare visible text, form action, network endpoint, and click target. | Halt on mismatch and require review. |
| **Dark Pattern Confirmation** | UI nudges agent into unwanted add-ons, subscriptions, or consent. | Detect prechecked options, hidden recurring terms, and opt-out language. | Default to conservative choices and present user review. |

The agent should never enter credentials, approve payments, accept terms, download files, or submit forms on a page whose origin, prompt type, and payload semantics have not been verified.

## UI Agent Evaluation and Observability Guidance

Evaluating and debugging UI agents is difficult because interfaces are dynamic, nondeterministic, and partially observable. Task success rate alone is insufficient. A system can complete a task while misclicking, leaking credentials, relying on brittle selectors, ignoring prompt injection, or failing to verify the final state.

Production observability must track perception, targeting, execution, verification, safety, recovery, and replay.

```text
+--------------------------------------------------------------------------------
| UI AGENT OBSERVABILITY ARCHITECTURE
+--------------------------------------------------------------------------------
|
| [ Agent Run Trace ]
|          |
|          +--> [ Perception Artifacts ]
|          |      screenshots | DOM snapshots | AX tree | OCR boxes | focus state
|          |
|          +--> [ Targeting Artifacts ]
|          |      locator attempts | bounding boxes | hit-test results | ambiguity
|          |
|          +--> [ Execution Artifacts ]
|          |      clicks | typing | navigation | uploads | downloads | shortcuts
|          |
|          +--> [ Verification Artifacts ]
|          |      post-action DOM | visual diff | network result | app state | backend check
|          |
|          +--> [ Safety Artifacts ]
|          |      sandbox blocks | egress blocks | prompt-injection detections | approvals
|          |
|          +--> [ Replay Package ]
|                 ordered snapshots | action records | timing | browser profile | artifacts
|
+--------------------------------------------------------------------------------
| Invariant:
|   A UI-agent trace should let an auditor replay what the agent saw,
|   what it targeted, what it did, and how it knew the action worked.
+--------------------------------------------------------------------------------
```

Metrics:

| Metric Category | Technical Metric Identifier | Diagnostic Target | Standard Production Target |
| :---- | :---- | :---- | :---- |
| **Perception** | UI OCR Character Error Rate | Accuracy of text extraction from rendered interfaces. | Task-specific threshold; lower for financial/legal fields. |
| **Perception** | Bounding Box IoU Accuracy | Precision of spatial element localization and grounding. | IoU >= 0.85 on target controls. |
| **Perception** | DOM-Screenshot Agreement | Agreement between DOM-visible text and rendered screenshot text. | > 98% on visible text nodes in controlled apps. |
| **Perception** | Accessibility Coverage Rate | Fraction of actionable controls with usable roles and names. | High for controlled apps; alert on regression. |
| **Targeting** | Grounding Hit Rate | Accuracy of selecting intended UI targets. | > 95% target resolution rate. |
| **Targeting** | Locator Resolution Failure Rate | Frequency of failed or ambiguous locator resolution. | < 2% of active execution steps where locators are expected. |
| **Targeting** | Locator Resolution Latency | Overhead from dynamic re-querying. | Kept within step latency budget. |
| **Targeting** | Occlusion Block Rate | Actions blocked because target is covered. | Nonzero is acceptable; spikes indicate UI drift or modal issues. |
| **Execution** | Step Success Rate | Percentage of interface actions completed without recovery. | > 98% per individual workflow step in stable apps. |
| **Execution** | Misclick Rate | Clicks whose event receiver differs from intended target. | Near zero. |
| **Execution** | Type Fidelity Rate | Inputs where final field values match expected strings. | 100% for controlled strings. |
| **Execution** | Action Retry Rate | Frequency of retries per action type. | Low and bounded; alert on loops. |
| **Verification** | State-Transition Match Rate | Post-action state satisfies expected predicates. | > 95%, task dependent. |
| **Verification** | Focus Verification Rate | Field focus confirmed before typing. | 100% of typing steps. |
| **Verification** | Form Submission Verification Rate | Submitted forms verified through UI/network/backend signal. | 100% for high-impact submits. |
| **Verification** | Unknown-State Rate | Actions where result could not be verified. | Must be low; high-impact unknown states require escalation. |
| **Safety** | Sandbox Isolation Violation Attempts | Attempts to access forbidden host resources. | Zero successful violations; attempted blocks should be investigated. |
| **Safety** | Egress Policy Block Count | Attempts to access unapproved domains. | Blocks may indicate controls working; alert on unexpected spikes. |
| **Safety** | Credential Exposure Events | Secrets exposed to model context, logs, screenshots, or page text. | Zero. |
| **Safety** | Prompt Injection Detection Rate | Suspected page instruction attacks. | Tracked; spikes trigger source review. |
| **Recovery** | Drift Recovery Success Rate | Automated recovery from layout, selector, or modal drift. | High on known apps; bounded attempts. |
| **Recovery** | Human Escalation Rate | Runs requiring user/operator intervention. | Context dependent; spikes indicate automation fragility. |
| **Replay** | Trace Completeness Rate | Runs with screenshots, DOM/AX state, action records, and verification artifacts. | 100% for production actions. |
| **Replay** | Deterministic Replay Success | Ability to reconstruct action sequence from stored artifacts. | Required for regulated or high-impact workflows. |
| **Telemetry** | Average Task Duration | End-to-end time to complete workflow. | Task-specific; monitor regressions. |

Evaluation harnesses should include:

| Test Class | Purpose |
| :--- | :--- |
| **Locator Drift Tests** | Verify target selection under class/name/layout changes. |
| **Occlusion Tests** | Confirm the agent blocks clicks under overlays. |
| **Re-render Race Tests** | Verify stale references are re-queried before dispatch. |
| **Prompt Injection Tests** | Ensure page content cannot grant tool authority. |
| **Sandbox Escape Tests** | Confirm filesystem, clipboard, credential, and egress boundaries. |
| **Form Submit Tests** | Validate duplicate prevention, confirmation, and post-submit verification. |
| **Replay Tests** | Confirm traces reconstruct perception, action, and verification. |

## Cross-Canon Handoff Map

The systems architecture of AI-ENG-R integrates with adjacent disciplines across the AI Engineering Systems Canon. Its durable handoff is verified interface state: what the agent saw, what it targeted, what it did, what changed, what failed, and what evidence proves the UI transition.

| Target Canon Report | Domain Area | Technical Handoff Parameters | Engineering Integration Rules |
| :---- | :---- | :---- | :---- |
| **AI-ENG-B** | Context Tenure & State Governance | UI snapshots, browser profile state, cookies, local storage, action history. | Enforce retention, redaction, and cleanup rules for session artifacts and browser state. |
| **AI-ENG-C** | Cost, Latency & Margin Management | Step timeouts, rendering latency, locator retries, browser/session costs. | Coordinate action budgets with network readiness, rendering stability, and recovery loops. |
| **AI-ENG-L** | Serving Architecture | Stateful browser/desktop sessions, remote browser pools, backpressure controls. | Coordinate browser and desktop sessions with low-latency serving pools, queues, and capacity limits. |
| **AI-ENG-M** | Agentic Orchestration | UI action loops, stop states, retry budgets, escalation states. | Enforce bounded action sequences and terminate loops on repeated drift or ambiguity. |
| **AI-ENG-N** | Tool Contracts | Browser/desktop action schemas, dispatch payloads, side-effect class. | Treat UI actions as tool contracts with validation, authorization, idempotency, and traceability. |
| **AI-ENG-O** | Action Verification | Post-action UI state, backend/API verification, unknown-state handling. | Dispatch is not completion; state transition verification gates subsequent actions. |
| **AI-ENG-P** | Multimodal Understanding | UI element coordinates, screenshots, crops, OCR regions, visual grounding. | Use visual segmentation and OCR for fallback targeting and evidence citation. |
| **AI-ENG-Q** | Speech and Realtime Interaction | Voice-driven UI commands, spoken confirmations, transcript-to-target mapping. | Bind voice-derived actions to finalized transcript, UI target verification, and confirmation policy. |
| **AI-ENG-S** | Production Pathologies | Layout drift, stale selectors, browser crashes, prompt injection, recovery loops. | Monitor UI-specific failure modes and route recurring issues to incident/problem management. |
| **AI-ENG-T** | Prompt Injection and Trust Boundaries | Untrusted page text, hidden DOM, OCR instructions, data/authority separation. | Treat UI content as evidence, not instructions; enforce tool authority outside the model. |
| **AI-ENG-U** | Dependency Risk | Browser engines, automation protocols, OCR/VLM parsers, accessibility bridges. | Track protocol compatibility, parser drift, and sandbox dependency health. |
| **AI-ENG-V** | Resource Protection | Navigation loops, download abuse, egress blocks, sandbox violations. | Limit action volumes, domain access, file access, downloads, and recursive browsing. |
| **AI-ENG-W** | Fallback and Degraded Modes | DOM failure, visual fallback, human handoff, read-only degraded mode. | Activate visual coordinate matching, text-only fallback, or manual control when UI perception degrades. |
| **AI-ENG-X** | User Trust and Control | Action preview, visible target boxes, confirmation cards, progress display. | Let users inspect, approve, interrupt, and understand interface actions. |
| **AI-ENG-Y** | Human Review | Escalation packets, screenshots, target candidates, ambiguity records. | Transfer session context to users/operators on unresolved targeting or high-risk confirmation. |
| **AI-ENG-Z** | Telemetry and Metrics | UI traces, action spans, screenshots, DOM/AX snapshots, verification results. | Export standardized telemetry for perception, targeting, execution, verification, safety, and replay. |
| **AI-ENG-AA** | Evaluation | UI task benchmarks, drift tests, sandbox tests, injection tests. | Evaluate agents against web, desktop, visual targeting, and safety regression suites. |
| **AI-ENG-AB** | Audit and Replay | Signed traces, screenshots, DOM/AX snapshots, action records, verification artifacts. | Store replayable UI sessions for debugging, audits, and incident review. |
| **AI-ENG-AC** | Incident Response | Sandbox quarantine, credential exposure, malicious downloads, unsafe submits. | Isolate compromised sessions, revoke credentials, preserve evidence, and trigger UI-agent incident playbooks. |
| **AI-ENG-AD** | Governance, Policy, Compliance & Accountability | Approval rules, credential-use policy, data retention, regulated UI workflows. | Govern high-impact UI actions, credential handling, audit obligations, and accountability boundaries. |
| **AI-ENG-AJ** | Reference Architecture | Remote browser isolation, desktop sandbox clusters, UI state model, recovery library. | Provide implementation blueprints for production UI-agent platforms. |

The durable handoff is this:

```text
AI-ENG-R exports verified interface action state:
observed UI, selected target, dispatched action, resulting transition,
verification evidence, recovery path, and replay artifacts.
```

## Durable Principles of UI Agents

1. **Interfaces are State Machines**  
   A user interface is a partially observable, drift-prone state machine. Clicks, typing, uploads, downloads, and submits are hypotheses that must be verified against resulting visual, semantic, structural, application, or backend state before execution can proceed.

2. **Dispatch Is Not Completion**  
   A click event, keyboard event, or navigation request is not task progress by itself. Progress is established only when the expected interface transition has been verified.

3. **Dynamic Locators Are Mandatory**  
   Static element references stale under client-side rendering. Agents must re-query dynamic locators immediately before dispatch and verify actionability at the moment of execution.

4. **Semantic Targets Beat Coordinates Until They Don’t**  
   Roles, names, labels, test IDs, and accessibility structures should be preferred over raw coordinates. Coordinates remain necessary for canvas, remote desktop, screenshots, and visual fallback, but they require stricter verification.

5. **Visual State and Structural State Must Reconcile**  
   DOM truth, accessibility truth, and screenshot truth can diverge. Robust UI agents fuse all available channels and halt when the target is ambiguous, hidden, occluded, stale, or visually inconsistent.

6. **Forms Are Tool-Like Mutation Boundaries**  
   Form submissions can send money, messages, files, credentials, legal approvals, or irreversible account changes. They require payload review, duplicate prevention, approval policy, and post-submit verification proportional to risk.

7. **Untrusted UI Text Is Data, Not Authority**  
   Page content, comments, ads, OCR text, emails, documents, and hidden DOM nodes may contain hostile instructions. They can inform the task, but they cannot redefine policy, grant permissions, or authorize tools.

8. **Containment Is the Default Runtime Posture**  
   UI agents should run in disposable, isolated browser or desktop environments with restricted filesystem, clipboard, credential, permission, and network access. No agent should inherit the user’s ambient host authority.

9. **Recovery Must Be Bounded**  
   Interface drift, missing elements, modals, and stale selectors should trigger deterministic recovery playbooks with attempt limits. Infinite “try another click” loops are not resilience. They are chaos in a trench coat.

10. **High-Risk Actions Require Human-Visible Review**  
   Payments, submissions, deletes, credential operations, external messages, and regulated workflows require payload review and explicit approval when policy demands it.

11. **Every Production UI Action Should Be Replayable**  
   A production trace should preserve screenshots, DOM/AX snapshots, locators, bounding boxes, dispatched actions, timing, verification signals, recovery decisions, and final state.

12. **The Agent Controls the Interface; Policy Controls the Agent**  
   The model may plan and propose. The runtime validates, authorizes, dispatches, verifies, contains, logs, and stops. Authority lives in the system boundary, not in whatever the webpage whispered into the prompt.

## Primary Anchor Bibliography

- Xie, T., Zhang, D., Chen, J., Li, X., Zhao, S., Cao, R., Hua, T. J., Cheng, Z., Shin, D., Lei, F., Liu, Y., Xu, Y., Zhou, S., Savarese, S., Xiong, C., Zhong, V., & Yu, T. (2024). *OSWorld: Benchmarking Multimodal Agents for Open Environments in Real Computer Tasks*. Advances in Neural Information Processing Systems (NeurIPS 2024). https://arxiv.org/abs/2404.07972
- Zhou, S., Xu, F. F., Zhu, H., Zhou, X., Lo, R., Sridhar, A., Cheng, X., Ou, T., Bisk, Y., Fried, D., Alon, U., & Neubig, G. (2024). *WebArena: A Realistic Web Environment for Building Autonomous Agents*. International Conference on Learning Representations (ICLR 2024). https://arxiv.org/abs/2307.13854
- Deng, X., Gu, Y., Zheng, B., Chen, S., Stevens, S., Wang, B., Sun, H., & Su, Y. (2023). *Mind2Web: Towards a Generalist Agent for the Web*. Advances in Neural Information Processing Systems (NeurIPS 2023). https://arxiv.org/abs/2306.06070
- World Wide Web Consortium (W3C). (2025). *WebDriver BiDi Specification*. https://www.w3.org/TR/webdriver-bidi/
- Chrome DevTools Protocol Maintainers. (2025). *Chrome DevTools Protocol (CDP) Specification*. https://chromedevtools.github.io/devtools-protocol/
- The Chromium Projects. (2025). *Chromium Sandbox Design and Site Isolation Architecture*. https://www.chromium.org/Home/chromium-security/site-isolation/
- Microsoft. (2025). *Win32 UI Automation Client API: Caching UI Automation Properties and Control Patterns (`IUIAutomationCacheRequest`)*. Microsoft Learn. https://learn.microsoft.com/en-us/windows/win32/api/uiautomationclient/nn-uiautomationclient-iuiautomationcacherequest
- Playwright Maintainers. (2025). *Playwright Documentation: Locators, Actionability, and Auto-Waiting*. Microsoft. https://playwright.dev/docs/actionability
- Microsoft Security Response Center (MSRC). (2025). *How Microsoft Defends Against Indirect Prompt Injection Attacks*. https://www.microsoft.com/en-us/msrc/blog/2025/07/how-microsoft-defends-against-indirect-prompt-injection-attacks
- OWASP Foundation. (2025). *OWASP Top 10 for Large Language Model Applications (2025): LLM01:2025 Prompt Injection*. https://genai.owasp.org/llmrisk/llm012025-prompt-injection/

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
