---
type: Reference
title: "AI-ENG-AG — Adoption Systems - Training, Feedback Loops & Change Management"
description: "Covers onboarding, user education, internal champions, feedback capture, support burden, behavioral incentives, team resistance, process redesign, and the practical sociology of getting humans to use AI systems well."
tags:
  - ai-systems
  - ai-engineering
  - ai-eng-ag
  - adoption
  - training
  - feedback
  - loops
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
  - id: canon-ai-eng-ac
    resource: "/volume-10/ai-eng-ac-ai-operations.md"
    title: "AI-ENG-AC — AI Operations - Incident Response, Rollback & Runbook Design"
  - id: canon-ai-eng-ad
    resource: "/volume-10/ai-eng-ad-governance-architecture.md"
    title: "AI-ENG-AD — Governance Architecture - Policy, Audit, Compliance & Accountability"
  - id: canon-ai-eng-ae
    resource: "/volume-10/ai-eng-ae-sustainable-ai.md"
    title: "AI-ENG-AE — Sustainable AI - Energy, Infrastructure Efficiency & Lifecycle Impact"
  - id: canon-ai-eng-af
    resource: "/volume-11/ai-eng-af-ai-product-architecture.md"
    title: "AI-ENG-AF — AI Product Architecture - Use-Case Selection, Workflow Fit & Value Design"
  - id: canon-ai-eng-ah
    resource: "/volume-11/ai-eng-ah-build-buy-open-source-vendor-strategy.md"
    title: "AI-ENG-AH — Build, Buy, Open Source & Vendor Strategy - Doctrinal Knowledge Base for Strategic Dependency Architecture"
  - id: canon-ai-eng-ai
    resource: "/volume-12/ai-eng-ai-contract-thinking.md"
    title: "AI-ENG-AI — Contract Thinking - Deterministic Edges Around Probabilistic Cores"
  - id: canon-ai-eng-aj
    resource: "/volume-12/ai-eng-aj-ai-system-design-patterns.md"
    title: "AI-ENG-AJ — AI System Design Patterns - Reference Architectures & Failure-Aware Blueprints"
  - id: ai-systems-canon
    resource: "https://github.com/Stunspot/stunspots-guide-to-ai-systems"
    title: "Stunspot's Guide to AI Systems (canonical repository)"
    author: "human:stunspot"
x-cd-canon: "Stunspot's Guide to AI Systems"
x-cd-canon-version: "1.2"
x-cd-report-code: "AI-ENG-AG"
x-cd-volume: "Volume 11 — Product, Business, and Organizational Architecture"
x-cd-part: "Part V — Product Doctrine and Engineering Method (Volumes 11–12)"
---
# AI-ENG-AG — Adoption Systems - Training, Feedback Loops & Change Management

## The Sociotechnical Architecture of Enterprise AI Adoption

AI adoption systems represent the structural, organizational, and psychological transmission layer that converts a valid artificial intelligence product into a durable, safe, and value-producing human workflow. Within high-dimensional enterprise product architectures, a foundational doctrine governs this transition: AI adoption is not achieved by access. It is achieved by trained, incentivized, supported, feedback-connected humans using AI inside redesigned workflows with clear boundaries, visible value, trusted escalation paths, and correction loops that improve the system over time. Consequently, the primary query for an enterprise program owner is not whether users have been provisioned license access, but rather whether those users possess the structural support and behavioral telemetry required to know when to use the AI system, when to refuse it, how to verify its outputs, how to correct its failures, and how the organization systematically rewards safe, useful adoption rather than blind, complacent usage.  
To establish this architecture, organizations must transition from a pure technology deployment mindset toward sociotechnical and job design frameworks. Job design acts as the structural enabler of technology adoption by shaping how tasks, autonomy, and feedback are allocated across human and machine actors. When integrating intelligent technologies, work design parameters must be intentionally configured to prevent technology from standardizing human labor into highly specialized, deskilled micro-tasks, which systematically erodes cognitive motivation and professional agency. Instead, system designers should leverage AI to enhance skill variety—the degree to which a job requires a diverse range of cognitive activities, such as drafting, synthesis, ideation, troubleshooting, and iterative refinement. High skill variety creates repeated, high-value use cases for generative models, which naturally increases the frequency and depth of tool integration.

### Parker & Grote Work Design Parameters in AI Workflows

| Work Design Parameter | Legacy Technology Pattern | Generative AI Risk State | Optimized AI Adoption State |
| :---- | :---- | :---- | :---- |
| **Skill Variety** | Low variety; highly repetitive data entry or administrative execution. | Hyper-specialization; human reduced to a passive, repetitive "button-clicker" verifying automated outputs. | High cognitive variety; human orchestrates multi-agent systems, focusing on edge-case exceptions and strategic design. |
| **Task Discretion & Autonomy** | Rigid execution paths dictated by deterministic legacy software rules. | Algorithmic management; machine-driven pacing, surveillance, and automated performance ranking. | Dynamic authority allocation; user maintains ultimate veto rights, choosing when and how to delegate tasks to AI. |
| **Feedback Loop Integration** | Delayed performance metrics or manual supervisory reviews. | Algorithmic feedback loops optimized for surveillance and punitive enforcement. | Bidirectional, real-time feedback; telemetry tracks edit distance to improve RAG accuracy and reward human insight. |
| **Task Significance** | Human executes isolated micro-tasks with limited visibility into systemic outcomes. | Demoralization; human feels their intellectual contributions are trivialized by automated generators. | Outcome-based significance; human is accountable for context calibration, ethical alignment, and ultimate output quality. |

To guide the enterprise toward a mature adoption state, the organization must assess its progress against the four stages of the MIT Center for Information Systems Research (CISR) AI Maturity Model. Moving through these stages requires deliberate investments in both technical capabilities and human enablement systems:

### MIT CISR AI Maturity Model Progression

To guide enterprise adoption, organizations can assess progress against the MIT CISR Enterprise AI Maturity Model. The model describes four broad stages: **Experiment and Prepare**, **Build Pilots and Capabilities**, **Develop AI Ways of Working**, and **Become AI Future Ready**. These stages should not be treated as a software deployment ladder alone. Each stage requires both technical capability and human adoption capability.

| Maturity Stage | Behavioral Characteristics | Adoption System Capability | Technical Capability | Change Management Intervention |
| :---- | :---- | :---- | :---- | :---- |
| **Stage: Experiment and Prepare** | Isolated experimentation; inconsistent prompt sharing; uneven literacy; unclear boundaries. | Basic AI literacy, acceptable-use policy, early role-specific examples. | Sandboxes, limited data access, initial model/tool exploration. | Establish steering group, define safe-use rules, identify priority workflows, and create baseline training. |
| **Stage: Build Pilots and Capabilities** | Bounded pilots; emerging champions; early workflow redesign; growing demand for support. | Champion network, pilot playbooks, feedback capture, initial support channel. | Approved tools, basic RAG or workflow integrations, early evals and telemetry. | Run structured pilots, protect learning time, define success metrics, and capture corrections. |
| **Stage: Develop AI Ways of Working** | AI becomes embedded in daily workflows; roles and review habits change; teams learn when not to use AI. | Role-specific training, manager coaching, review rituals, adoption telemetry, escalation paths. | Production routes, policy gates, operational monitoring, evaluation loops. | Redesign jobs and incentives around verified outcomes, not raw AI usage. |
| **Stage: Become AI Future Ready** | Organization continuously updates workflows, roles, governance, and platforms as AI capability changes. | Adaptive learning system, mature change network, skill-preservation practices, institutional feedback loops. | Governed platform, reusable patterns, lifecycle management, cross-system telemetry. | Tie AI adoption to strategy, workforce planning, governance, and continuous improvement. |

The adoption lesson is that maturity is not measured by license count. It is measured by whether people, workflows, data, governance, training, and incentives have changed enough for AI to produce durable value.

## The Psychological Dimensions of Change: Identity, Status, and Resistance

AI adoption is identity-relevant. Intelligent systems do not merely change tools; they change how people understand their expertise, status, autonomy, and value inside the organization. Resistance should therefore be treated as diagnostic signal, not as laziness, irrationality, or simple anti-technology sentiment.

When AI enters a workflow, employees may reasonably ask:

```text
What part of my work is still mine?
What judgment am I expected to retain?
Will this tool make me better, replace me, monitor me, or deskill me?
Who is accountable when the system is wrong?
Will productivity gains become relief, or just more work?
```

A mature adoption system answers those questions structurally through role design, workflow boundaries, governance, training, incentives, and support.

### Identity-Relevant Adoption Concerns

| Concern | What It Means | Adoption Risk | Product / Change Response |
| :---- | :---- | :---- | :---- |
| **Autonomy Concern** | Users fear losing professional discretion, pacing, or judgment. | Passive resistance, tool avoidance, low-quality compliance. | Preserve human authority where judgment matters; make delegation voluntary or bounded where possible. |
| **Skill Erosion Concern** | Users fear that expertise will decay or become irrelevant. | Under-use, resentment, anxiety, or overdependence. | Preserve skill-building tasks, unassisted practice, critique steps, and expert calibration roles. |
| **Status Concern** | Users fear loss of distinctiveness, influence, or career value. | Defensive dismissal, political resistance, public skepticism. | Reframe expert roles around review, policy, calibration, edge cases, and workflow design. |
| **Surveillance Concern** | Users fear telemetry will be used to punish or rank them unfairly. | Shadow workflows, data withholding, distrust of feedback systems. | Separate improvement telemetry from punitive monitoring; define transparency, access, appeal, and privacy rules. |
| **Quality Concern** | Users have seen AI fail and do not trust it for serious work. | Rejection or manual bypass. | Show eval results, known limits, confidence, evidence, and escalation paths. |
| **Workload Concern** | Users experience AI as extra review, cleanup, or documentation burden. | Burnout, correction fatigue, abandonment. | Reduce output volume, improve routing, protect learning time, and measure total task time. |
| **Ethical / Labor Concern** | Users object to data use, attribution, labor displacement, or social impact. | Organized opposition or reputational risk. | Create participatory governance, provenance rules, opt-out paths where feasible, and transparent policy. |

### Resistance Pattern Diagnostic

| Resistance Pattern | Possible Signal | What Not To Do | Useful Intervention |
| :---- | :---- | :---- | :---- |
| **Open Skepticism** | Users doubt reliability, value, or safety. | Label skeptics as blockers. | Invite them into eval design, red-team pilots, and workflow-fit review. |
| **Quiet Under-Use** | Feature does not fit real work, or users fear looking incompetent. | Increase pressure or mandate usage blindly. | Run manager check-ins, usability studies, and workflow observation. |
| **Shadow Tool Use** | Approved tools are too weak, slow, restricted, or disconnected. | Respond only with bans. | Improve approved tools, clarify policy, and create fast procurement/review paths. |
| **Rubber-Stamping** | Users overtrust outputs or feel pressured for speed. | Reward raw throughput alone. | Require evidence review, correction capture, and quality metrics. |
| **Excessive Manual Rework** | AI output is not good enough or review surface is poor. | Blame users for not “prompting better.” | Redesign route, data, prompt, UI, or task scope. |
| **Public Moral Objection** | Ethical, labor, privacy, or status concerns are unresolved. | Treat objections as bad faith by default. | Create governance forums and make tradeoffs explicit. |
| **Champion Burnout** | Early adopters are doing enablement as unpaid extra labor. | Praise them while adding more work. | Allocate time, recognition, manager support, and backfill capacity. |

### AI-Inclusive Professional Identity

The adoption goal is not to make employees subordinate to AI. It is to help them form an AI-inclusive professional identity:

| Dimension | Healthy Form |
| :---- | :---- |
| **Agency** | “I decide when and how to use AI.” |
| **Expertise** | “AI handles some execution; I own judgment, context, and quality.” |
| **Status** | “My role becomes more valuable because I can design, verify, and improve higher-leverage workflows.” |
| **Learning** | “The system helps me grow rather than bypassing the skills I need.” |
| **Accountability** | “The organization has clear rules for who approves, acts, and bears responsibility.” |

Resistance is not a defect to crush. It is information about where the adoption architecture is incomplete.

## Cognitive Engineering: Skill Preservation and Cognitive Apprenticeship

AI systems can help people work faster, but they can also change what people practice. When users repeatedly outsource reading, synthesis, drafting, debugging, judgment, or explanation, the organization may lose the very human capabilities it needs to supervise AI well.

The risk is not that every user becomes cognitively weaker. The risk is more specific:

```text
Experts may stop practicing skills they already have.
Novices may skip the practice needed to build those skills in the first place.
Teams may mistake fluent output for retained understanding.
```

Adoption systems must therefore preserve human learning, judgment, and explanation ability while still allowing AI to remove low-value toil.

### Skill Preservation Model

| User Class | Adoption Risk | Failure Pattern | Design Response |
| :---- | :---- | :---- | :---- |
| **Novice** | Uses AI before building internal schemas. | Can produce work but cannot explain, debug, or transfer knowledge. | Require pre-draft reasoning, worked examples, manual reps, source explanation, and mentor review. |
| **Intermediate** | Uses AI to avoid difficult synthesis. | Accepts plausible drafts, misses edge cases, weakens independent critique. | Require critique steps, evidence checks, comparison of alternatives, and periodic unassisted tasks. |
| **Expert** | Offloads routine work and loses sharpness in rare cases. | Maintains output volume but becomes slower at novel, ambiguous, or out-of-distribution problems. | Preserve edge-case drills, red-team review, calibration work, and unassisted intervals. |
| **Manager / Reviewer** | Treats AI output as proof of work. | Rewards volume instead of understanding or quality. | Evaluate explanation quality, correction quality, and downstream outcomes. |
| **Team** | Normalizes machine-generated output without shared standards. | Quality appears high until unusual failures reveal weak understanding. | Maintain shared rubrics, review rituals, incident learning, and examples of known AI failure modes. |

### Desirable Difficulty UX Matrix

| Cognitive Risk | Interface Intervention | Purpose | Use Carefully When |
| :---- | :---- | :---- | :---- |
| **Blind Acceptance** | Require users to review highlighted claims, calculations, or citations before acceptance. | Prevents passive approval of fluent output. | Low-risk creative drafting may not need heavy friction. |
| **Weak Problem Framing** | Ask user for a short goal, constraints, or proposed outline before generating. | Builds problem formulation skill. | Time-critical workflows may need templates instead. |
| **Poor Source Evaluation** | Show source snippets, provenance, freshness, and confidence next to generated claims. | Keeps evidence visible during review. | Evidence display must not overwhelm the user. |
| **Loss of Explanation Ability** | Ask user to select or write a brief rationale for final decision in high-impact workflows. | Preserves accountability and reasoning. | Do not require rationales for trivial tasks. |
| **Over-Reliance in Novices** | Use apprenticeship mode: hints, examples, partial completions, and delayed full answers. | Helps users learn rather than bypassing learning. | Must be balanced against productivity needs. |
| **Expert Skill Decay** | Schedule unassisted review, drills, or manual fallback practice. | Maintains readiness for AI failure or edge cases. | Avoid turning practice into meaningless compliance theater. |

### Cognitive Apprenticeship Pattern

```text
novice observes -> novice attempts -> AI critiques -> human mentor reviews
       -> user retries -> system records learning gaps -> training improves
```

AI training should not only teach prompts. It should teach users how to frame problems, inspect evidence, challenge outputs, understand failure modes, and explain final decisions.

The adoption objective is not frictionless acceptance. It is calibrated assistance that preserves the human ability to think when the machine is unavailable, wrong, or insufficient.

## Dynamic Authority Regulation and Trust Calibration

Human-AI collaboration requires explicit authority states. A user should always know whether the AI is informing, drafting, recommending, executing, waiting for approval, or blocked from action. Authority must be dynamic because risk, confidence, task type, user role, and context change during a workflow.

Dynamic Authority Regulation defines how authority moves between human and machine during a task.

### Authority State Model

| Authority State | AI Role | Human Role | Allowed Actions | Typical Trigger |
| :---- | :---- | :---- | :---- | :---- |
| **Human Primacy** | Organizes evidence or answers questions. | Makes decision and executes. | Read, summarize, compare, explain. | High ambiguity, high consequence, low confidence, regulated context. |
| **AI Assist** | Drafts, suggests, extracts, or highlights. | Reviews, edits, approves, or rejects. | Draft, classify, flag, recommend. | Medium-risk work with reviewable output. |
| **Shared Review** | Produces analysis and uncertainty; waits for human judgment. | Resolves ambiguity or approves next step. | Risk analysis, options, evidence packages. | Conflicting evidence, edge cases, low confidence, high-value workflow. |
| **AI Delegation** | Executes bounded subtasks under policy. | Monitors exceptions and reviews results. | Route, extract, transform, test, queue. | Low-to-medium risk, reversible, verifiable tasks. |
| **AI Automation** | Acts independently inside narrow constraints. | Owns oversight and periodic audit. | Low-risk routing, filtering, deduplication, background classification. | High-volume, low-consequence, easily verified work. |
| **Human Override / Safe Hold** | Stops, preserves state, and explains why. | Decides recovery path. | Freeze, escalate, rollback, route to manual review. | Safety, privacy, policy, uncertainty, or verification failure. |

### Authority Transition Triggers

| Trigger | Direction of Movement |
| :---- | :---- |
| **Confidence drops** | Toward human primacy or shared review. |
| **Risk tier increases** | Toward human approval or safe hold. |
| **Action becomes irreversible** | Toward human approval or manual-only execution. |
| **Task becomes routine and verified** | Toward delegation or automation. |
| **User lacks permission** | Toward block or escalation. |
| **Evidence conflict appears** | Toward shared review. |
| **Policy boundary is hit** | Toward safe hold. |
| **Repeated user correction appears** | Toward lower autonomy and retraining/review. |
| **Long passive monitoring period occurs** | Toward revalidation or human check-in. |

### Handoff Controls

| Control | Purpose |
| :---- | :---- |
| **Authority Banner** | UI clearly states whether AI is suggesting, drafting, reviewing, acting, or blocked. |
| **Reason for Handoff** | System explains why authority changed. |
| **Evidence Packet** | Human receives context, source references, uncertainty, and prior actions. |
| **Override Reason Capture** | Human override is recorded as improvement signal, not punishment by default. |
| **Hysteresis Thresholds** | Prevent rapid oscillation between human and AI control. |
| **Safe-Exit Timers** | Require human revalidation after prolonged autonomous monitoring. |
| **State Preservation** | Workflow can pause without losing context or corrupting downstream systems. |
| **Retention Policy** | Authority logs are retained according to risk, privacy, and audit requirements. |

### Trust Rupture and Recovery

| Rupture Pattern | What Happened | Recovery Requirement |
| :---- | :---- | :---- |
| **Graceful Limitation** | System disclosed uncertainty and handed off safely. | Reinforce accurate mental model; improve guidance if needed. |
| **Silent Failure** | System appeared confident but was wrong. | Incident review, user notification where appropriate, eval update, visible fix. |
| **Repeated Minor Errors** | Small failures accumulate and erode confidence. | Analyze correction patterns, improve route/data/UI, communicate known limits. |
| **Over-Automation Event** | System acted with too much authority. | Reduce autonomy, add approval gate, update policy and training. |
| **User Overtrust** | Human rubber-stamped output. | Add friction, evidence review, independent judgment step, or manager coaching. |
| **User Undertrust** | Human rejects useful system behavior. | Improve transparency, reliability, onboarding, and scope clarity. |

Trust calibration is not achieved by telling users to “trust the AI.” It is achieved by making system authority visible, bounded, reversible, explainable, and correctable.

## Change Management Transmission: Champion Networks, Sprints, and Frameworks

Enterprise transformation programs that rely strictly on top-down executive mandates fail because employees trust peer credibility over corporate policy. To bridge the gap between strategic leadership and front-line execution, successful AI adoption systems deploy a coordinated, three-tier change management transmission layer:

```text
[Executive Steering Committee] (5-9 Leaders, Biweekly)
         │
         ▼  (Air Cover, Budget & Strategic Mandate)
[AI Working Group] (6-10 Enablement/Ops, Weekly)
         │
         ▼  (Playbooks, Tools & Guardrail Templates)
[Champion Network] (1 Champion per 50-75 Employees)
         │
         ▼  (Hands-on Peer Training & Ground-up Use Case Discovery)
```

At the execution layer, organizations often struggle to choose between Kotter's 8-Step Model and the Prosci ADKAR framework. In technical and engineering environments, Kotter’s heavy emphasis on creating a top-down sense of organizational urgency often conflicts with technical teams, who prefer evidence-based decision-making over executive mandates.  
Further, Kotter's extended sequential timeline can introduce bureaucratic overhead that stifles developer autonomy.  
In contrast, the Prosci ADKAR model focuses on the individual's skill progression, aligning naturally with iterative, sprint-level technical changes.

### Comparative Framework Alignment for AI Adoption

| Change Phase | Kotter 8-Step Application | Prosci ADKAR Application | Recommended Technical Synthesis |
| :---- | :---- | :---- | :---- |
| **Phase: Preparation** | **Create Urgency:** Highlight the competitive threat of non-adoption. | **Awareness:** Build understanding of the specific strategic need for AI. | Execute Prosci Phase 1 (Prepare Approach); run maturity diagnostics and stakeholder power mapping. |
| **Phase: Enablement** | **Build Guiding Coalition:** Assemble key sponsors and departmental heads. | **Desire & Knowledge:** Foster willingness to engage; deliver targeted learning. | Launch the Champion Network; establish the Working Group; deliver role-specific hands-on training. |
| **Phase: Integration** | **Empower Action:** Remove obstacles; update systems and workflows. | **Ability:** Provide real-world coaching and structured integration opportunities. | Run Two-Week Champion Sprints in live, messy operational conditions to validate playbooks. |
| **Phase: Reinforcement** | **Institutionalize Change:** Embed technology into corporate culture. | **Reinforcement:** Implement rewards, recognition, and continuous correction loops. | Connect telemetry (edit distance, click tracking) to performance scorecards and digital rewards. |

To operationalize this transmission layer, champions execute iterative **Two-Week Champion Sprints** to discover and validate high-value use cases.  
During **Week 1 (Explore and Test)**, three to five champions in a specific department pick a real, repetitive manual task and execute it using the AI tool chain under live, messy operational conditions where edge cases naturally surface.  
During **Week 2 (Validate and Package)**, the champions refine their prompt strategies, draft a simple, highly actionable one-page guide, and present a structured recommendation to the Working Group: roll out the workflow widely, modify its parameters, or kill it.

```text
Week 1: Real-World Testing ──> Identify Friction & Edge Cases ──> Week 2: Package & Standardize ──> Deploy to Production
```

To ensure the durability of this network, the Working Group must monitor and actively remediate several enablement anti-patterns:

* **Treating Enablement as Unpaid Extra Work:** Champions already have full-time jobs; expecting them to drive change without workload adjustments leads directly to burnout. Organizations must explicitly allocate 10% to 20% of their contracted time to enablement and make it a formal part of their performance goals.  
* **The Expanded Workload Trap:** UC Berkeley research reveals that productivity gains from AI often morph into expanded workloads rather than freed-up time. When champions automate tasks, managers frequently dump more tasks onto their plates, collapsing the incentive to innovate. Leadership must step in to protect champions from this workflow inflation.  
* **Technical Echo Chambers:** Recruiting only technologists or enthusiasts to the champion network creates a bias bubble. Program owners must intentionally recruit pragmatists, skeptics, and non-technical business users to ensure the tools actually work for everyday employees.  
* **Unstructured Enthusiasm:** Relying on early volunteer excitement instead of putting established structures, cadences, and boundaries in place. Unstructured enthusiasm is unsustainable and eventually kills the program.

## Enablement Architectures: The Workload Paradox and Training Curriculum

AI adoption often creates a workload paradox. Leaders expect productivity gains, while front-line employees experience more review, correction, training, coordination, and tool-management work. A credible adoption system must plan for this transition cost instead of pretending AI instantly creates free capacity.

Published workforce research has reported a sharp gap between executive expectations and employee experience: many leaders expect AI to improve productivity, while many employees report that AI has increased workload. The architectural lesson is not “AI fails.” It is that AI produces value only when workflow redesign, training, review burden, support, and incentives are managed together.

### The Workload Paradox

```text
Management expectation:
  AI reduces effort immediately.

Operational reality:
  AI can increase review, correction, training, prompt iteration,
  support load, governance work, and output volume.

Adoption architecture:
  protect learning time, reduce old workload temporarily,
  measure total task time, and redesign workflows around verified outcomes.
```

| Workload Source | Why It Appears | Adoption Control |
| :---- | :---- | :---- |
| **Review Burden** | More AI drafts means more material to inspect. | Limit output volume; use evidence display and risk-tiered review. |
| **Correction Burden** | Early outputs fail in edge cases or messy workflows. | Capture corrections and route them into evals, prompts, data, and training. |
| **Training Burden** | Users need new mental models and safe-use practices. | Provide protected time and role-specific practice. |
| **Coordination Burden** | Teams must decide where AI fits and who owns outcomes. | Define workflow roles, authority states, and escalation paths. |
| **Governance Burden** | Users must learn data, privacy, IP, and policy boundaries. | Build policy into product surfaces and training examples. |
| **Output Inflation** | Faster generation creates more artifacts than teams can validate. | Reward quality and verified outcomes, not volume. |

### Protected Time Policy

Protected time is not a perk. It is adoption infrastructure. Teams cannot learn new workflows while being measured as if nothing changed.

| Rollout Intensity | Recommended Protected Time | Management Adjustment |
| :---- | :---- | :---- |
| **Lightweight tool introduction** | Short training blocks and office hours. | Do not penalize early experimentation time. |
| **Role-specific workflow adoption** | Recurring weekly practice or lab time during rollout. | Temporarily reduce competing delivery expectations. |
| **Major workflow redesign** | Formal sprint capacity allocation. | Plan backfill, slower throughput, and manager coaching. |
| **High-risk / regulated workflow** | Structured training, certification, and supervised practice. | Gate access by demonstrated competence. |

Exact time allocations should be set by role, risk, workload, and rollout intensity. The principle is durable: adoption requires protected capacity.

### Doctrinal Enablement Curriculum

| Training Level | Core Objective | Target Audience | Curriculum Topics | Evidence of Completion |
| :---- | :---- | :---- | :---- | :---- |
| **Level: AI Literacy** | Establish basic understanding and safe boundaries. | All employees exposed to AI tools. | Probabilistic outputs, hallucination, data boundaries, privacy/IP basics, when not to use AI. | Scenario quiz, safe-use acknowledgment, basic practice task. |
| **Level: Workflow Adoption** | Teach role-specific use inside real tasks. | Business units and functional teams. | Prompt/context patterns, verification, review surfaces, escalation, correction capture. | Completed workflow lab, accepted/rejected examples, manager sign-off. |
| **Level: Domain Transformation** | Redesign work around AI-assisted capability. | Power users, champions, analysts, technical leads. | Workflow decomposition, eval design, feedback loops, authority states, operational metrics. | Validated use-case package, pilot results, playbook contribution. |
| **Level: System Stewardship** | Govern, monitor, and improve AI-enabled workflows. | Champions, product owners, governance, operations. | Drift, incidents, runbooks, audit, telemetry, model/data limitations, change management. | Runbook drill, evaluation review, incident simulation, governance review. |

### Complementary Human Capabilities for AI Adoption

The MIT EPOCH framing identifies human capabilities that complement AI rather than merely compete with it: empathy, presence, opinion/judgment, creativity, and hope. In enterprise adoption, these map to practical workforce capabilities.

| Capability | Adoption Meaning | Workflow Application |
| :---- | :---- | :---- |
| **Empathy** | Understanding human needs, fears, context, and stakeholder impact. | Customer support, change management, sensitive communications, employee coaching. |
| **Presence** | Being accountable, attentive, and socially available in real situations. | Leadership, facilitation, negotiation, escalation, conflict resolution. |
| **Opinion / Judgment** | Making value-laden decisions under ambiguity. | Risk review, policy interpretation, prioritization, exception handling. |
| **Creativity** | Reframing problems and generating novel constraints or approaches. | Product design, workflow redesign, strategy, synthesis beyond pattern replay. |
| **Hope / Leadership** | Creating shared direction and confidence during uncertainty. | Transformation narratives, adoption sponsorship, team resilience. |

AI training should not merely increase tool usage. It should strengthen the human capabilities that make AI safe and valuable in real organizations.

## Help Desk and Support Operations: Deflection, Resolution, and Escalation Handoffs

Support operations are a proving ground for AI adoption because they expose the difference between apparent automation and actual resolution. A bot can inflate deflection numbers by trapping users, hiding escalation, or forcing repeated rephrasing. That is not adoption success. That is containment theater with a headset.

A mature support AI program measures resolved outcomes, customer experience, handoff quality, and repeat-contact reduction.

### Support Stack Architecture

```text
SUPPORT AI STACK

Layer 1: Self-Service / Autonomous Resolution
  Best for: high-volume, low-risk, well-documented intents
  Controls: confidence threshold, source grounding, easy escalation

Layer 2: Agent Assist
  Best for: human-led support with AI summaries, suggested replies, policy lookup
  Controls: human send action, source links, edit capture

Layer 3: Human Escalation
  Best for: complex, emotional, regulated, ambiguous, or high-value cases
  Controls: structured handoff packet, full context, escalation reason

Layer 4: Knowledge and Improvement Loop
  Best for: turning failures, repeats, and corrections into better workflows
  Controls: intent review, article updates, evals, routing changes
```

### Deflection vs. Resolution Metrics

| Metric | What It Measures | Failure Mode If Used Alone |
| :---- | :---- | :---- |
| **Deflection / Containment Rate** | Share of interactions not escalated to a human. | Can reward trapping users. |
| **True Resolution Rate** | Share of issues solved without repeat contact or negative follow-up. | Requires good identity and ticket linking. |
| **CSAT / Sentiment Delta** | Customer experience by intent, tier, and handoff path. | Can hide failures if only averaged globally. |
| **Repeat Contact Rate** | Whether users return with the same unresolved issue. | Needs intent matching and time-window definition. |
| **Escalation Quality** | Whether handoff to human contains useful context. | Poor packets create “tell me again” frustration. |
| **Context-Loss Rate** | How often users must repeat information after escalation. | Direct indicator of failed AI-human handoff. |
| **Wrong-Answer Rate** | Unsupported, stale, or policy-incorrect answers. | Requires audit sampling or user correction capture. |
| **Agent Handle-Time Delta** | Whether AI assist helps human agents. | Can hide quality decline if speed is overvalued. |
| **Knowledge Gap Rate** | Intents where AI fails due to missing or bad content. | Should feed knowledge-base improvement. |

### Launch-Control Model

| Phase | Traffic Exposure | Core Work | Exit Gate |
| :---- | :---- | :---- | :---- |
| **Phase: Knowledge and Instrumentation** | No live autonomous traffic. | Inventory intents, SOPs, knowledge articles, escalation paths, baseline CSAT and repeat contact. | Held-out evaluation passes; escalation packet format approved. |
| **Phase: Shadow / Agent-Assist Pilot** | Human-visible assist only or shadow mode. | Compare AI suggestions to human actions; tune retrieval and confidence thresholds. | No material quality degradation; useful agent feedback; known failure modes documented. |
| **Phase: Limited Self-Service Pilot** | Small slice of low-risk intents. | Allow autonomous resolution only for high-confidence, well-grounded cases. | Stable CSAT, low repeat contact, audited answer quality, clean escalation handoffs. |
| **Phase: Controlled Ramp** | Gradual expansion by intent, not blanket traffic. | Add intents only after evidence, knowledge coverage, and handoff quality pass. | Intent-level performance remains within thresholds. |
| **Phase: Continuous Improvement** | Mature operation. | Weekly failure review, knowledge updates, eval additions, routing changes. | Measured improvement in resolution, cost, and customer experience. |

### Escalation Handoff Packet

Every escalation from AI to human should include:

| Packet Field | Purpose |
| :---- | :---- |
| **Customer intent** | Explains what the user is trying to solve. |
| **Conversation summary** | Prevents the user from repeating the whole interaction. |
| **Known account/context fields** | Gives the agent relevant source-of-record facts. |
| **AI actions already taken** | Prevents duplicate troubleshooting. |
| **Confidence and failure reason** | Explains why escalation occurred. |
| **Relevant source articles / policies** | Supports fast human resolution. |
| **User sentiment / urgency signal** | Helps prioritize distressed or high-risk cases. |
| **Compliance or privacy flags** | Prevents unsafe handling. |

### Support Platform Selection Criteria

Instead of embedding a brittle vendor comparison, evaluate support platforms by capability class:

| Capability | Product Requirement |
| :---- | :---- |
| **System-of-record integration** | Connects to ticketing, CRM, account, billing, and knowledge systems. |
| **Grounded answer generation** | Uses approved knowledge with citations and freshness controls. |
| **Escalation orchestration** | Passes structured handoff packets to human agents. |
| **Intent-level analytics** | Reports CSAT, repeat contact, deflection, and failure by intent. |
| **Governance controls** | Supports permissions, audit logs, data retention, and redaction. |
| **Feedback loop** | Converts corrections and unresolved tickets into knowledge/eval updates. |
| **Model/provider flexibility** | Allows route changes as cost, quality, and policy needs change. |

Support AI success is not “fewer humans touched the ticket.” Success is fewer unresolved issues, less repetition, faster correct resolution, better agent leverage, and safer customer experience.

## Quantitative Telemetry: Feedback Loops, Corrections, and Adoption Signals

Adoption systems need behavioral telemetry, but not all telemetry should become performance surveillance. The goal is to learn whether AI improves work, where users correct it, when they ignore it, where it creates burden, and how the system should improve.

Telemetry should be designed around product improvement, workflow safety, and user trust.

### Adoption Telemetry Model

| Signal Family | Example Metrics | What It Reveals | Guardrail |
| :---- | :---- | :---- | :---- |
| **Usage** | Activation, repeat use, feature path, session frequency. | Whether users try and return to the feature. | Usage alone is not success. |
| **Acceptance** | Accept, reject, edit, regenerate, abandon. | Whether AI output is useful. | Avoid rewarding blind acceptance. |
| **Correction** | Edit distance, field corrections, override reasons, rejected claims. | Where the model, data, prompt, or UI fails. | Store sensitive content by secure reference where needed. |
| **Verification** | Citation checks, schema validation, source-of-record confirmation. | Whether output is safe to use. | Do not rely on model self-report. |
| **Workflow Outcome** | Time-to-completion, repeat work, rework, escalation, handoff success. | Whether total work improved. | Measure end-to-end task, not draft speed. |
| **Trust Calibration** | Over-acceptance, under-use, repeated overrides, manual bypass. | Whether users trust appropriately. | Interpret as signal, not employee defect. |
| **Support Load** | Help tickets, training questions, failure reports, confusion signals. | Whether adoption burden is rising. | Feed training and product redesign. |
| **Quality Drift** | Error trends, eval degradation, correction clusters. | Whether model/data/workflow performance changes. | Connect to owner and runbook. |

### Edit Distance as One Signal

Edit distance can be useful for draft workflows: it compares AI-generated text with the human-approved final version. Low edit distance may indicate high usefulness, but it can also indicate rubber-stamping. High edit distance may indicate poor output, but it can also indicate active expert refinement.

| Edit Pattern | Possible Interpretation | Follow-Up |
| :---- | :---- | :---- |
| **Near-zero edits** | Strong fit, or blind acceptance. | Check error rate, task risk, and review behavior. |
| **Moderate edits** | Useful draft with human refinement. | Inspect correction categories and improve prompts/data. |
| **High edits** | Poor model fit, wrong context, or user using AI as rough ideation. | Segment by task type before judging. |
| **Repeated same edits** | Systematic prompt/data/style gap. | Add eval case, template, or product control. |
| **Edits concentrated in sensitive fields** | Risky extraction or hallucination pattern. | Add validation, evidence display, or human gate. |

There is no universal “optimal” edit-distance band. The expected range depends on task, role, risk, surface, and whether the AI is drafting, extracting, summarizing, or brainstorming.

### Structured Feedback Event Schema

Use a structured event model rather than raw transcript dumps wherever possible.

```json
{
  "event_type": "ai_feedback_event",
  "workflow_id": "contract_review",
  "route_id": "governed_synthesis",
  "task_type": "draft_review",
  "user_role": "legal_reviewer",
  "risk_tier": "high",
  "ai_action": "drafted_summary",
  "human_action": "edited_and_approved",
  "edit_summary": {
    "edit_distance_bucket": "moderate",
    "correction_categories": ["missing_citation", "overbroad_claim"],
    "sensitive_content_ref": "secure-ref://payload/abc123"
  },
  "verification": {
    "schema_valid": true,
    "citations_verified": false,
    "source_of_record_checked": true
  },
  "outcome": {
    "task_completed": true,
    "escalated": false,
    "rework_required": false
  }
}
```

### Feedback Routing

| Signal | Routed To | Action |
| :---- | :---- | :---- |
| Repeated user correction | Product / Prompt owner | Revise template, UI, or route. |
| Citation failure | Retrieval / Corpus owner | Fix source, chunking, ranking, or citation verifier. |
| Schema failure | Tool / Workflow owner | Tighten schema, validators, or field-level UI. |
| High rejection rate | Product owner | Reassess use case, user tolerance, or model fit. |
| Over-acceptance in risky workflow | Adoption / Governance owner | Add friction, training, or independent review. |
| Rising support questions | Enablement owner | Improve training and documentation. |
| Drift or regression | Eval / Ops owner | Add eval case, rollback, or incident review. |
| Privacy-sensitive correction | Governance / Privacy owner | Review retention, redaction, and access controls. |

Adoption telemetry should improve the system and support users. If telemetry becomes a punishment machine, users will route around it, corrupt it, or stop trusting the adoption program.

## Behavioral Incentives, Performance Systems, and Compensation Architectures

AI adoption is shaped by incentives. If employees are rewarded only for raw output volume, they will generate more artifacts. If they are rewarded only for speed, they will skip verification. If they are measured by prompts submitted or licenses used, they will game usage metrics. If telemetry feels punitive, they will avoid the system or move work into shadow channels.

The goal is to reward safe, useful, workflow-improving adoption—not AI activity for its own sake.

### Incentive Design Principles

| Principle | Meaning |
| :---- | :---- |
| **Reward outcomes, not usage.** | License activation, prompt count, and click volume are weak adoption metrics. |
| **Reward verification, not rubber-stamping.** | Users should be recognized for catching errors, improving workflows, and preserving quality. |
| **Protect learning time.** | Adoption requires time; do not punish teams for the temporary slowdown needed to learn. |
| **Avoid surveillance incentives.** | Telemetry should support improvement, not opaque individual punishment. |
| **Make managers accountable for workflow redesign.** | Front-line workers cannot realize value if managers simply add AI on top of old workloads. |
| **Recognize shared improvement.** | Champions, reviewers, prompt maintainers, data stewards, and support staff all contribute. |
| **Preserve fairness and appeal.** | AI-informed performance systems need transparency, bias review, and human appeal paths. |

### Adoption Incentive Scorecard

| Dimension | Good Evidence | Bad Proxy to Avoid | Reward Pattern |
| :---- | :---- | :---- | :---- |
| **Workflow Improvement** | Reduced total task time, lower rework, higher verified throughput. | Number of AI-generated artifacts. | Team recognition, process improvement credit. |
| **Quality and Verification** | Error catches, source corrections, improved eval cases, fewer downstream defects. | Blind accept rate. | Quality credit and reviewer recognition. |
| **Knowledge Sharing** | Reusable playbooks, validated examples, peer coaching, office hours. | Posting random prompt tricks. | Champion credit, protected time, promotion evidence. |
| **Responsible Use** | Safe data handling, correct escalation, policy adherence, good judgment. | Zero reported issues because nobody reports problems. | Recognition for reporting and fixing issues. |
| **Adoption Learning** | Training completion plus demonstrated task competence. | LMS completion alone. | Role readiness badge, access expansion. |
| **Innovation** | Validated use cases with measured value and adoption. | Novel demos with no workflow impact. | Pilot funding, team-level reward. |
| **Manager Enablement** | Protected time, workload adjustment, support of experimentation, reduced blockers. | Mandated usage targets. | Leadership score tied to safe realized value. |

### Telemetry Use Guardrails

| Guardrail | Requirement |
| :---- | :---- |
| **Transparency** | Employees should know what adoption telemetry is collected and why. |
| **Purpose Limitation** | Telemetry collected for product improvement should not silently become disciplinary evidence. |
| **Aggregation First** | Prefer team/workflow-level analysis over individual ranking where possible. |
| **Human Review** | Performance decisions should not be made solely by automated telemetry. |
| **Bias Review** | Check whether adoption metrics disadvantage certain roles, regions, disabilities, seniority levels, or work types. |
| **Appeal Path** | Employees need a way to contest or contextualize AI-derived performance signals. |
| **Retention Limits** | Keep telemetry only as long as needed for improvement, audit, or policy. |
| **Sensitive Data Handling** | Store raw content only when necessary, with redaction, secure references, and access controls. |

### Compensation and Pay Transparency Considerations

AI-informed performance systems must be designed carefully around fairness, explainability, and equal-treatment obligations. In the EU, the Pay Transparency Directive—**Directive (EU) 2023/970**—reached its Member State transposition deadline on June 7, 2026. Adoption scorecards should therefore avoid opaque or biased AI-driven compensation effects.

| Risk | Control |
| :---- | :---- |
| **AI usage becomes hidden performance pressure.** | State whether AI adoption is expected, optional, or role-specific. |
| **Telemetry rewards high-volume roles unfairly.** | Normalize by workflow, role, risk, and opportunity. |
| **Correction-heavy users look “less efficient.”** | Treat corrections as quality signals, not automatic negatives. |
| **Managers dump more work onto AI-capable employees.** | Track workload inflation and protect capacity. |
| **Employees fear reporting AI failures.** | Reward transparent failure reporting and improvement contributions. |

The mature incentive system does not ask, “Who used AI the most?” It asks, “Which teams improved verified outcomes safely, fairly, and sustainably?”

## Cross-Canon Handoff Map

AI-ENG-AG defines the adoption layer of the AI Engineering Systems Canon. It explains how valid AI products become durable human workflows through training, role design, feedback loops, support systems, trust calibration, incentives, and change management.

AG consumes product, governance, UX, telemetry, review, and operations constraints from earlier reports and hands organizational adoption patterns forward into sourcing strategy, contract thinking, and system design patterns.

### Upstream Canon Inputs

| Canon Report | What AG Consumes | Adoption Use |
| :---- | :---- | :---- |
| **AI-ENG-AF — AI Product Architecture** | Use-case fit, workflow mapping, user tolerance, product pattern, no-AI decisions. | Determines what users are being asked to adopt and whether adoption is structurally plausible. |
| **AI-ENG-AD — Governance Architecture** | Policy, accountability, audit, procurement, risk classification. | Defines safe-use rules, escalation paths, and adoption boundaries. |
| **AI-ENG-Y — Human Review** | Review queues, reviewer quality, escalation, maker-checker patterns. | Shapes human oversight training and review workload design. |
| **AI-ENG-X — User Trust** | Transparency, contestability, disclosure, trust calibration. | Informs trust repair, user education, and product-surface expectations. |
| **AI-ENG-W — UX Resilience** | Degraded modes, fallback, continuity, user state. | Defines how adoption survives outages, uncertainty, and fallback states. |
| **AI-ENG-Z — Strategic Telemetry** | Traces, metrics, correction signals, privacy-aware observability. | Feeds adoption telemetry, workflow learning, and support intervention. |
| **AI-ENG-AA — Evaluation Architecture** | Golden sets, rubrics, regression gates, quality thresholds. | Turns user corrections into eval cases and role-specific training. |
| **AI-ENG-AC — AI Operations** | Incidents, runbooks, rollback, containment, postmortems. | Connects adoption failures to operational response and learning loops. |
| **AI-ENG-AE — Sustainable AI** | Workload burden, output inflation, resource efficiency, lifecycle review. | Prevents adoption programs from generating wasteful output and review overload. |
| **AI-ENG-N — Tool Contracts** | Tool authority, schemas, side effects, permission boundaries. | Teaches users what AI can safely do and where approval is required. |
| **AI-ENG-O — Action Verification** | Source-of-record verification, action ledgers, false-success prevention. | Defines when users can trust completion claims and when they must verify. |
| **AI-ENG-T — Boundary Defense** | Prompt injection, tenant isolation, egress, policy hierarchy. | Shapes safe-use training and shadow-AI prevention. |
| **AI-ENG-S — Production Pathologies** | Failure modes, brittle chains, loop failures, false confidence. | Supplies adoption training examples and trust-calibration scenarios. |

### Forward Handoff to Sourcing, Contracts, and Design Patterns

| Target Report | AG Concept Handed Forward | Downstream Use |
| :---- | :---- | :---- |
| **AI-ENG-AH — Build, Buy, Open Source & Vendor Strategy** | Adoption lock-in, retraining costs, support burden, workflow enablement needs, and feedback-ownership requirements. | Shapes build/buy/hybrid TCO, vendor support diligence, and user-transition exit plans. |
| **AI-ENG-AI — Contract Thinking: Deterministic Edges Around Probabilistic Cores** | Dynamic authority states, disclosure expectations, correction-capture schemas, and human-override boundaries. | Converts human-AI collaboration rules into explicit interface, permission, and expectation contracts. |
| **AI-ENG-AJ — AI System Design Patterns: Reference Architectures & Failure-Aware Blueprints** | Adoption playbooks, feedback loops, support stack, and authority-state UX patterns. | Embeds calibration, escalation handoffs, and feedback capture into reusable system blueprints. |

### Core Handoff Rule

Adoption is not the final mile of AI deployment. It is part of the architecture. If users are not trained, incentivized, supported, protected from overload, connected to feedback loops, and given clear authority boundaries, the system has not actually been deployed. It has merely been installed.

## Primary Anchor Bibliography

- Parker, S. K., & Grote, G. (2022). "Automation, Algorithms, and Beyond: Why Work Design Matters More Than Ever in a Digital World." *Applied Psychology*, 71(4), 1171–1204.
- Woerner, S. L., Weill, P., & Sebastian, I. M. (2024). *The Enterprise AI Maturity Model*. MIT Center for Information Systems Research (MIT CISR), Research Briefing.
- Loaiza, I., & Rigobon, R. (2024). *The EPOCH of AI: Human-Machine Complementarities at Work*. MIT Sloan School of Management Working Paper.
- Kotter, J. P. (1996). *Leading Change*. Harvard Business Review Press.
- Hiatt, J. M. (2006). *ADKAR: A Model for Change in Business, Government and Our Community*. Prosci Learning Center Publications.
- Collins, A., Brown, J. S., & Newman, S. E. (1989). "Cognitive Apprenticeship: Teaching the Crafts of Reading, Writing, and Mathematics." In L. B. Resnick (Ed.), *Knowing, Learning, and Instruction*, Lawrence Erlbaum Associates, 453–494.
- Lee, J. D., & See, K. A. (2004). "Trust in Automation: Designing for Appropriate Reliance." *Human Factors*, 46(1), 50–80.
- European Parliament and Council of the European Union (2023). *Directive (EU) 2023/970 of 10 May 2023 to Strengthen the Application of the Principle of Equal Pay for Equal Work or Work of Equal Value Between Men and Women Through Pay Transparency and Enforcement Mechanisms*. Official Journal of the European Union, OJ L 132.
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
