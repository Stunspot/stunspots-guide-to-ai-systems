---
type: Reference
title: "AI-ENG-Q — Speech, Voice, and Real-Time Interaction Systems"
description: "Covers speech-to-text, text-to-speech, turn-taking, interruption handling, latency budgets, streaming generation, conversational repair, voice identity, accessibility, and the UX consequences of real-time AI behavior."
tags:
  - ai-systems
  - ai-engineering
  - ai-eng-q
  - speech
  - voice
  - real-time
  - interaction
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
  - id: canon-ai-eng-c
    resource: "/volume-01/ai-eng-c-economic-physics-of-inference.md"
    title: "AI-ENG-C — The Economic Physics of Inference - Tradeoffs, Cost Attribution & System Margins"
  - id: canon-ai-eng-l
    resource: "/volume-04/ai-eng-l-model-serving-architecture.md"
    title: "AI-ENG-L — Model Serving Architecture - Routing, Load Balancing & Deployment Topologies"
  - id: ai-systems-canon
    resource: "https://github.com/Stunspot/stunspots-guide-to-ai-systems"
    title: "Stunspot's Guide to AI Systems (canonical repository)"
    author: "human:stunspot"
x-cd-canon: "Stunspot's Guide to AI Systems"
x-cd-canon-version: "1.2"
x-cd-report-code: "AI-ENG-Q"
x-cd-volume: "Volume 6 — Multimodal and Interface-Controlling Systems"
x-cd-part: "Part II — Agentic and Multimodal Systems (Volumes 5–6)"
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
