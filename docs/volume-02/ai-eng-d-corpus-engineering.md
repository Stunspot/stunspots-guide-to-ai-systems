---
type: Reference
title: "AI-ENG-D — Corpus Engineering - Data Provenance, Knowledge Hygiene & Source Authority"
description: "Establishes the knowledge substrate beneath RAG and memory."
tags:
  - ai-systems
  - ai-engineering
  - ai-eng-d
  - corpus
  - engineering
  - data
  - provenance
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
  - id: canon-ai-eng-ah
    resource: "/volume-11/ai-eng-ah-build-buy-open-source-vendor-strategy.md"
    title: "AI-ENG-AH — Build, Buy, Open Source & Vendor Strategy - Doctrinal Knowledge Base for Strategic Dependency Architecture"
  - id: canon-ai-eng-b
    resource: "/volume-01/ai-eng-b-context-architecture.md"
    title: "AI-ENG-B — Context Architecture - State Management & The Tenure Principle"
  - id: canon-ai-eng-c
    resource: "/volume-01/ai-eng-c-economic-physics-of-inference.md"
    title: "AI-ENG-C — The Economic Physics of Inference - Tradeoffs, Cost Attribution & System Margins"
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
x-cd-report-code: "AI-ENG-D"
x-cd-volume: "Volume 2 — Knowledge, Data, and Corpus Engineering"
x-cd-part: "Part I — Foundations of AI Systems (Volumes 1–4)"
---
# AI-ENG-D — Corpus Engineering - Data Provenance, Knowledge Hygiene & Source Authority

## The Foundations of Knowledge Supply Chain Control

The mature artificial intelligence enterprise does not treat its data as an unmanaged document landfill, a collection of flat PDFs, or a basic vector database filled with disconnected text chunks. Instead, the corpus is modeled as an engineered, governed knowledge substrate. This report defines the architectural discipline of **corpus engineering** as the end-to-end knowledge supply-chain management that transforms raw, unstructured organizational information into clean, versioned, deduplicated, permission-aware, canonical, conflict-aware, and lifecycle-governed knowledge assets. These assets are designed to support retrieval-augmented generation (RAG), multi-agent memory structures, verifiably accurate citations, and model-facing context compilation.

```
+------------------------------------------------------------------------------------------------+
|                          KNOWLEDGE SUPPLY CHAIN CONTROL MODEL                                  |
+------------------------------------------------------------------------------------------------+
|
|  Rule: provenance, permission, authority, hygiene, and lifecycle checks happen before semantic
|  retrieval. Relevance is not allowed to outrank legitimacy.
|
|  +------------------------------------------------------------------------------------------+
|  |                               Raw Organizational Sources                                 |
|  |                                                                                          |
|  |  PDFs | Wikis | SQL records | APIs | tickets | emails | manuals | policies | uploads     |
|  +---------------------------------------------+--------------------------------------------+
|                                                |
|                                                v
|  +------------------------------------------------------------------------------------------+
|  |                         Discovery, Registration, and Source Lock                         |
|  |                                                                                          |
|  |  discover asset -> assign canonical_source_id -> capture source_uri -> lock raw replica  |
|  +---------------------------------------------+--------------------------------------------+
|                                                |
|                                                v
|  +------------------------------------------------------------------------------------------+
|  |                         Provenance and Permission Preflight                              |
|  |                                                                                          |
|  |  verify origin | hydrate ACLs | assign tenant scope | capture owner/steward/jurisdiction |
|  |  reject assets with missing source authority or unverifiable access boundaries           |
|  +---------------------------------------------+--------------------------------------------+
|                                                |
|                                                v
|  +------------------------------------------------------------------------------------------+
|  |                         Parsing, Normalization, and Hygiene                              |
|  |                                                                                          |
|  |  parse/OCR -> normalize structure -> remove boilerplate -> redact PII -> deduplicate     |
|  |  preserve layout, tables, headings, timestamps, units, locale, and citation coordinates  |
|  +---------------------------------------------+--------------------------------------------+
|                                                |
|                                                v
|  +------------------------------------------------------------------------------------------+
|  |                         Metadata, Authority, and Lifecycle Gates                         |
|  |                                                                                          |
|  |  source_authority | version_state | valid_from/until | retention_class | conflict_status |
|  |  supersession links | archival state | legal hold | lineage trail | sensitivity class    |
|  +---------------------------------------------+--------------------------------------------+
|                                                |
|                                                v
|  +------------------------------------------------------------------------------------------+
|  |                              Governed Corpus Object Store                                |
|  |                                                                                          |
|  |  Corpus Objects become parent assets for chunks, embeddings, claims, summaries, entities,|
|  |  and citation anchors. All derivatives inherit provenance, permissions, and sensitivity. |
|  +---------------------------------------------+--------------------------------------------+
|                                                |
|                                                v
|  +------------------------------------------------------------------------------------------+
|  |                              Secure Retrieval Substrate                                  |
|  |                                                                                          |
|  |  vector index | keyword index | graph index | claim store | citation map | lineage ledger|
|  +---------------------------------------------+--------------------------------------------+
|                                                |
|                                                v
|  +------------------------------------------------------------------------------------------+
|  |                              Pre-Retrieval Eligibility Filter                            |
|  |                                                                                          |
|  |  enforce tenant, role, group, jurisdiction, version, archival, legal-hold, and freshness |
|  |  constraints before ANN/vector similarity scoring.                                       |
|  +---------------------------------------------+--------------------------------------------+
|                                                |
|                                                v
|  +------------------------------------------------------------------------------------------+
|  |                              Retrieval and Context Assembly                              |
|  |                                                                                          |
|  |  candidate search -> rerank -> citation verification -> conflict checks -> Context Object|
|  |  assembly -> model-facing context window                                                 |
|  +---------------------------------------------+--------------------------------------------+
|                                                |
|                                                v
|                                      [ LLM Synthesizer ]
|
+------------------------------------------------------------------------------------------------+
| Doctrine: the corpus substrate is not a pile of documents. It is a governed supply chain that  |
| decides which knowledge is eligible to become model-facing context.                            |
+------------------------------------------------------------------------------------------------+
```

Corpus engineering represents a distinct architectural shift from standard data ingestion, document management, RAG preprocessing, retrieval engineering, and memory architectures. The following comparative matrix outlines these structural boundaries:

| Functional Layer | Principal Focus | Operational Scope | Typical Failure Modes |
| :---- | :---- | :---- | :---- |
| **Data Ingestion** | Bulk transport of raw bytes from point A to point B. | ETL pipelines, cloud sync, replication. | Ignores document layout, parses non-printable characters, lacks semantic indexing. |
| **Document Management** | Storage, indexing, and human-facing access control of files. | Folder structures, metadata cards, search indexes. | Fails to segment text, lacks vector representations, ignores model compatibility. |
| **RAG Preprocessing** | Ad-hoc text splitting and bulk embedding generation. | Blind character-limit chunking, basic vector loading. | Creates fragmented text, severs logical relations, leaks confidential data. |
| **Corpus Engineering** | **Upstream governance, provenance validation, and lifecycle control.** | Ingestion-time security, deduplication, canonical ID assignment, source authority. | Vector DB bloat, citation laundering, stale index retrieval. |
| **Retrieval Engineering** | Dynamic search execution, similarity scoring, and reranking. | Hybrid search, query expansion, vector distance checks. | Evaluates unauthorized or outdated document chunks. |
| **Memory Architecture** | Read/write management of state during agent execution. | Short-term prompt caching, long-term state databases. | Writes hallucinated data back into permanent storage. |

Before an external retrieval system, semantic memory, or context compiler can safely expose source data to a large language model (LLM), specific criteria must be strictly verified. The retrieval engine must not operate under the assumption that semantic similarity translates to factual legitimacy. A text passage can match a user’s query with near-perfect cosine similarity while remaining factually obsolete, unapproved, duplicated, poisoned, misparsed, or entirely restricted under organizational access control policies.
To build a secure and accurate retrieval system, the corpus substrate must enforce the following rule:
**Provenance before relevance: no knowledge object should enter retrieval, memory, citation, or model-facing context unless the system knows where it came from, who owns it, what authority it carries, what scope it applies to, what transformations it has undergone, and how its lifecycle is governed.**
Corpus engineering operates as the upstream control system that prevents retrieval frameworks from becoming very fast machinery for finding the wrong information with absolute confidence.

## The Epistemic Hierarchy of Corpus Artifacts

Raw organizational information is transformed through several discrete states before it is loaded into an LLM's active context window. This architectural progression is governed by the **Epistemic Hierarchy**, which maps raw source files to structured, model-ready context objects.

```
+------------------------------------------------------------------------------------------------+
|                              EPISTEMIC HIERARCHY OF CORPUS ARTIFACTS                           |
+------------------------------------------------------------------------------------------------+
|
|  Goal: track how raw organizational information becomes structured, governed, retrievable,
|  citeable, and finally eligible for model-facing context.
|
|  +------------------------------------------------------------------------------------------+
|  |  1. Raw Source                                                                           |
|  |                                                                                          |
|  |  Native artifact: PDF, DOCX, HTML, SQL row, API payload, ticket, wiki page, scanned file.|
|  |  Stored in system of record; not directly trusted as model context.                      |
|  +---------------------------------------------+--------------------------------------------+
|                                                |
|                                                v
|  +------------------------------------------------------------------------------------------+
|  |  2. Normalized Document                                                                  |
|  |                                                                                          |
|  |  Parsed and normalized representation: Markdown, extracted tables, OCR text, section     |
|  |  boundaries, page coordinates, timestamps, locale, units, and structural layout.         |
|  +---------------------------------------------+--------------------------------------------+
|                                                |
|                                                v
|  +------------------------------------------------------------------------------------------+
|  |  3. Corpus Object                                                                        |
|  |  Canonical governed asset with object_id, source_uri, source authority, lifecycle state, |
|  |  ACLs, tenant scope, sensitivity class, provenance,                                      |
|  |  retention rules, and lineage pointers.                                                  |
|  +---------------------+----------------------+----------------------+----------------------+
|                        |                      |                      |
|                        v                      v                      v
|       +-------------------------+  +-----------------------+  +-----------------------------+
|       | 4A. Canonical Chunks    |  | 4B. Extracted Claims  |  | 4C. Embedding Records       |
|       |                         |  |                       |  |                             |
|       | Structure-aware text    |  | Atomic propositions   |  | Vector representations tied |
|       | segments with parent    |  | derived from source   |  | to chunk IDs, model version,|
|       | pointers, section IDs,  |  | material for conflict |  | source object, and ACLs.    |
|       | and security metadata.  |  | checks and grounding. |  |                             |
|       +-----------+-------------+  +-----------+-----------+  +-------------+---------------+
|                   |                            |                            |
|                   v                            v                            v
|     +-------------------------+  +-----------------------+  +-----------------------------+
|     | 4D. Generated Summaries |  | 4E. Entity Records    |  | 4F. Citation Anchors        |
|     |                         |  |                       |  |                             |
|     | Corpus-level or cluster |  | Canonical graph nodes |  | Stable coordinates mapping  |
|     | overviews used for      |  | with aliases, IDs,    |  | generated claims back to    |
|     | broad discovery.        |  | relationships, scope. |  | source, page, section, span.|
|     +-----------+-------------+  +-----------+-----------+  +-------------+---------------+
|                 |                            |                            |
|                 +----------------------------+----------------------------+
|                                              |
|                                              v
|  +------------------------------------------------------------------------------------------+
|  |  5. Retrieval Candidate Set                                                              |
|  |                                                                                          |
|  |  Permission-filtered, freshness-aware, authority-weighted candidate objects selected from|
|  |  vector, keyword, graph, claim, and citation indexes.                                    |
|  +---------------------------------------------+--------------------------------------------+
|                                                |
|                                                v
|  +------------------------------------------------------------------------------------------+
|  |  6. Context Object                                                                       |
|  |                                                                                          |
|  |  Transient, validated, permission-safe, task-relevant model-facing block compiled into   |
|  |  the active context window. Deleted or archived after the generation session.            |
|  +------------------------------------------------------------------------------------------+
|
+------------------------------------------------------------------------------------------------+
| Rule: each lower artifact must preserve lineage to its parent. Chunks, embeddings, summaries,  |
| claims, and citations do not get to wander off wearing fake mustaches.                         |
+------------------------------------------------------------------------------------------------+
```

The table below defines the structural boundaries, ingestion mechanics, and operational lifespans of each artifact within the epistemic hierarchy:

| Artifact State | Structural Definition | Ingestion/Transformation Mechanic | Lifespan and Operational Scope |
| :---- | :---- | :---- | :---- |
| **Raw Source** | Unprocessed file stored in its native format (e.g., PDF, DOCX, HTML, SQL record). | File discovery, system connection polling, web scraping. | Permanent storage inside the enterprise system of record (e.g., SharePoint, Confluence). |
| **Normalized Document** | Structured Markdown text representing the structural elements of the raw source file. | Structural layout analysis, OCR processing, and table cell formatting. | Ephemeral, middle-tier object. Deleted or archived after downstream parsing completes. |
| **Corpus Object** | The primary, metadata-anchored unit of governed source knowledge. | Identity assignment, security metadata mapping, and source authority evaluation. | Permanent. Serves as the primary parent asset in the knowledge database. |
| **Canonical Chunk** | A semantically cohesive segment of text derived from a parent Corpus Object. | Recursive or structure-aware text splitting with parent-child metadata pointers. | Stored permanently in the vector database alongside its embeddings. |
| **Extracted Claim** | An atomic, model-verifiable assertion derived from a document (e.g., a single fact). | Multi-agent schema extraction, logic isolation, and confidence scoring. | Stored in relational tables or graph databases for factual contradiction checks. |
| **Embedding Record** | High-dimensional vector representation of a Canonical Chunk. | Vectorization via an embedding model (e.g., text-embedding-3-large). | Kept in sync with its corresponding chunk. Deleted immediately if the chunk is deprecated. |
| **Generated Summary** | An LLM-synthesized overview of a Corpus Object or cluster. | Summarization routines run during document ingestion. | Stored in the metadata index to accelerate broad, top-down discovery queries. |
| **Entity Record** | A unique node in the enterprise knowledge graph mapping to a real-world concept. | Named Entity Recognition (NER), entity clustering, and alias table mapping. | Permanent. Updated dynamically as new documents reference the target entity. |
| **Citation** | A structural pointer mapping generated text back to its exact document coordinates. | Real-time context alignment and source-evidence verification during model generation. | Session-bound. Stored in system telemetry logs for audit trail compliance. |
| **Context Object** | A managed, validated, and permission-filtered context block loaded into active memory. | Retrieval execution, security pre-filtering, and token-budget context compilation. | Transient. Deleted immediately upon completion of the generation session. |

## Conceptual Glossary

To establish a standard terminology across the engineering canon, the following table defines the critical concepts of corpus design and knowledge supply chain control:

| Term | Technical Definition | Operational Implication |
| :---- | :---- | :---- |
| **Corpus Engineering** | The systematic discipline of designing, constructing, and maintaining the end-to-end organizational knowledge supply chain. | Shifts focus from ad-hoc chunking to structured, metadata-rich, lineage-tracked asset management. |
| **Corpus Object** | The canonical, uniquely identified unit of governed source knowledge containing both structural content and administrative metadata. | Serves as the primary parent asset from which chunks, embeddings, and summaries are derived. |
| **Knowledge Supply Chain** | The multi-stage pipeline that ingests raw data, enforces hygiene, extracts metadata, evaluates authority, and indexes objects safely. | Ensures every step of document transformation is deterministic, validated, and auditable. |
| **Data Provenance** | Detailed documentation tracking the origin, authorship, ownership, and chain of custody of a knowledge asset. | Enables downstream models to cite sources with verifiable structural authority. |
| **Data Lineage** | The complete history of structural transformations, parsers, and processing steps applied to an asset. | Allows tracing of downstream artifacts (such as chunks or embeddings) back to exact source versions. |
| **Source Authority** | A quantitative or categorical metric representing the structural weight, trust level, and compliance status of a source system. | Prevents low-authority draft documents from overriding high-authority systems of record during retrieval. |
| **Knowledge Hygiene** | The operational practice of extracting noise, resolving OCR/parsing errors, and deleting duplicate information. | Eliminates context-window bloating, redundant embedding costs, and model distraction. |
| **Canonical ID** | A persistent, globally unique identifier assigned to an entity, document, or concept within the enterprise knowledge graph. | Prevents duplicate records by establishing a single source of truth across disparate source files. |
| **Alias Table** | A mapping schema that associates surface-name variations, historical acronyms, and abbreviations with a single Canonical ID. | Enables the retrieval system to resolve lexical variants to the same underlying entity profile. |
| **Deduplication** | The removal of exact, near-exact, or semantic duplicates from the active index using lexical hashes or semantic clustering. | Lowers overall storage footprint, reduces inference latency, and prevents bias in generation. |
| **Normalization** | The standardization of document formats, metadata fields, timestamps, schemas, and locales across all ingested documents. | Ensures uniform query filtering and reliable metadata-based partitioning in the database. |
| **Sensitivity Inheritance** | The rule forcing derived elements (chunks, embeddings, summaries) to carry the classification of their parent source. | Prevents the accidental laundering of classified or sensitive information into open context windows. |
| **Permission-Aware Indexing** | The injection of access control lists (ACLs) directly into vector indexes and metadata schemas at ingestion time. | Evaluates user and group authorization *prior* to vector scoring, preventing side-channel leakage. |
| **Supersession** | A directed relationship linking an outdated version of a document to its valid, current counterpart. | Directs active retrievals to the current standard while preserving old versions for audit trails. |
| **Retention Class** | A metadata attribute defining the legally mandated lifespan of a document based on regulatory compliance. | Automates the safe, defensible deletion of expired records from physical storage and vector indexes. |
| **Archival State** | The lifecycle stage indicating if an object is active, cold-stored, under a legal hold, or marked for permanent deletion. | Segregates active business context from historical, compliance-only records. |
| **Redaction Propagation** | The programmatic removal of sensitive terms or PII across all downstream chunks, summaries, and embeddings. | Guarantees that deleting or masking a term in a source document instantly sanitizes all derivative objects. |
| **Conflict Status** | A metadata flag indicating that an object contains claims that contradict another active knowledge source. | Triggers specialized multi-step reasoning models to isolate and resolve epistemic differences. |
| **Citation Fidelity** | The mathematical and structural match between the generated answer text and the referenced source coordinates. | Detects and blocks "citation laundering," where irrelevant files are cited to support hallucinated claims. |

## Corpus Object Schema

A robust, enterprise-grade metadata payload must be bound to every Corpus Object at ingestion. This metadata allows downstream retrieval engines, security checkers, and context compilers to filter out out-of-scope, invalid, or unauthorized materials before running search algorithms.

```
┌────────────────────────────────────────────────────────────────────────┐
│                          CORPUS OBJECT SCHEMA                          │
├────────────────────────────────────────────────────────────────────────┤
│ IDENTITY      : object_id (UUID), canonical_source_id (UUID)           │
│ ORIGIN        : source_system (Str), source_uri (Str), jurisdiction    │
│ PROVENANCE    : creator (Str), owner (Str), steward (Str)              │
│ LIFECYCLE     : version_id (Str), valid_from, valid_until (Timestamps) │
│ STATE         : version_state (Enum), archival_state (Enum)            │
│ RELATIONSHIPS : supersedes (UUID), superseded_by (UUID), lineage_parent│
│ SECURITY      : classification (Enum), permission_scope (JSON/ACL)     │
│ COMPLIANCE    : retention_class (Enum), legal_hold (Bool)              │
│ EPISTEMIC     : source_authority (Float), conflict_status (Enum)       │
└────────────────────────────────────────────────────────────────────────┘
```

The fields below define the technical metadata schema of the standard Corpus Object:

```json
{
  "$schema": "http://json-schema.org/draft-07/schema#",
  "title": "CorpusObjectSchema",
  "type": "object",
  "properties": {
    "identity": {
      "type": "object",
      "properties": {
        "object_id": { "type": "string", "format": "uuid" },
        "object_type": { "type": "string", "enum": ["document", "chunk", "claim", "table_row", "entity_profile", "summary"] },
        "canonical_source_id": { "type": "string", "format": "uuid" }
      },
      "required": ["object_id", "object_type", "canonical_source_id"]
    },
    "origin": {
      "type": "object",
      "properties": {
        "source_system": { "type": "string" },
        "source_uri": { "type": "string", "format": "uri" },
        "jurisdiction": { "type": "string" },
        "product_scope": { "type": "array", "items": { "type": "string" } }
      },
      "required": ["source_system", "source_uri"]
    },
    "provenance": {
      "type": "object",
      "properties": {
        "creator": { "type": "string" },
        "owner": { "type": "string" },
        "steward": { "type": "string" },
        "creation_date": { "type": "string", "format": "date-time" },
        "ingestion_date": { "type": "string", "format": "date-time" },
        "observed_date": { "type": "string", "format": "date-time" }
      },
      "required": ["creator", "owner", "steward", "creation_date", "ingestion_date"]
    },
    "lifecycle": {
      "type": "object",
      "properties": {
        "valid_from": { "type": "string", "format": "date-time" },
        "valid_until": { "type": "string", "format": "date-time" },
        "version_id": { "type": "string" },
        "version_state": { "type": "string", "enum": ["draft", "approved", "active", "deprecated", "superseded", "archived", "deleted"] },
        "supersedes": { "type": "string", "format": "uuid" },
        "superseded_by": { "type": "string", "format": "uuid" },
        "lineage_parent": { "type": "string", "format": "uuid" },
        "lineage_children": { "type": "array", "items": { "type": "string", "format": "uuid" } },
        "transformation_history": {
          "type": "array",
          "items": {
            "type": "object",
            "properties": {
              "activity_id": { "type": "string", "format": "uuid" },
              "parser_method": { "type": "string" },
              "normalization_method": { "type": "string" },
              "timestamp": { "type": "string", "format": "date-time" }
            }
          }
        }
      },
      "required": ["valid_from", "version_id", "version_state"]
    },
    "security": {
      "type": "object",
      "properties": {
        "sensitivity_class": { "type": "string", "enum": ["public", "internal", "confidential", "secret"] },
        "redaction_status": { "type": "string", "enum": ["unredacted", "pii_masked", "privilege_cleared"] },
        "permission_scope": {
          "type": "object",
          "properties": {
            "allowed_users": { "type": "array", "items": { "type": "string" } },
            "allowed_roles": { "type": "array", "items": { "type": "string" } },
            "allowed_groups": { "type": "array", "items": { "type": "string" } },
            "row_level_security_tags": { "type": "array", "items": { "type": "string" } }
          }
        },
        "tenant_scope": { "type": "string" }
      },
      "required": ["sensitivity_class", "redaction_status", "permission_scope", "tenant_scope"]
    },
    "compliance": {
      "type": "object",
      "properties": {
        "retention_class": { "type": "string" },
        "archival_state": { "type": "string", "enum": ["active", "cold_archive", "legal_hold", "disposed"] },
        "legal_hold_status": { "type": "boolean" },
        "deletion_timestamp": { "type": "string", "format": "date-time" },
        "review_trigger": {
          "type": "object",
          "properties": {
            "trigger_type": { "type": "string", "enum": ["temporal", "event_driven"] },
            "trigger_rule": { "type": "string" },
            "next_review_date": { "type": "string", "format": "date-time" }
          }
        }
      },
      "required": ["retention_class", "archival_state", "legal_hold_status"]
    },
    "epistemic": {
      "type": "object",
      "properties": {
        "canonical_entity_ids": { "type": "array", "items": { "type": "string", "format": "uuid" } },
        "aliases": { "type": "array", "items": { "type": "string" } },
        "extracted_claims": { "type": "array", "items": { "type": "object" } },
        "source_authority": { "type": "number", "minimum": 0.0, "maximum": 1.0 },
        "confidence_score": { "type": "number", "minimum": 0.0, "maximum": 1.0 },
        "citation_label": { "type": "string" },
        "conflict_status": { "type": "string", "enum": ["resolved", "disputed", "uncontested"] }
      },
      "required": ["source_authority", "citation_label", "conflict_status"]
    }
  },
  "required": ["identity", "origin", "provenance", "lifecycle", "security", "compliance", "epistemic"]
}
```

## Knowledge Supply Chain Pipeline

The transformation of raw source systems into governed, context-ready Corpus Objects requires a strict, multi-stage processing pipeline. The pipeline is continuous, executing micro-batching and event-driven updates rather than episodic ingestion, to keep the system synchronized with enterprise system changes.

```
                     RAW SOURCE SYSTEMS
                             │
     ┌───────────────────────┼───────────────────────┐
     ▼                       ▼                       ▼
SharePoint              Confluence             SQL Databases
     │                       │                       │
     └───────────────────────┬───────────────────────┘
                             │
                     STAGE 1: Discovery & Registration
                             │
                     STAGE 2: Permission Preflight
                             │
                     STAGE 3: Ingestion & Lock
                             │
                     STAGE 4: Parsing & OCR
                             │
                     STAGE 5: Format Normalization
                             │
                     STAGE 6: Boilerplate Removal
                             │
                     STAGE 7: Redaction & PII Masking
                             │
                     STAGE 8: Deduplication
                             │
                     STAGE 9: Entity Resolution
                             │
                     STAGE 10: Metadata Tagging
                             │
                     STAGE 11: Authority Scoring
                             │
                     STAGE 12: Lineage Recording
                             │
                     STAGE 13: Index Loading
                             │
                             ▼
                  GOVERNED CORPUS OBJECTS
```

### 13-Stage Pipeline Execution Map

Each stage in the knowledge supply chain operates with a distinct architectural goal, processing raw data deterministically and documenting the execution metrics at every transition point:

| Stage | Process Name | Operational Execution Mechanics | Failure Impact on Retrieval Quality |
| :---- | :---- | :---- | :---- |
| **1** | **Discovery & Registration** | Continuous scanning of enterprise data system connectors; generates a unique, persistent asset ID for discovered files. | Unregistered files create blind spots in the enterprise search space. |
| **2** | **Permission Preflight** | Inherits and caches access control lists (ACLs) from the source system *prior* to parsing the file content. | Prevents the ingestion of unauthorized files, eliminating permission drift. |
| **3** | **Ingestion & Lock** | Pulls raw binary bytes; creates a write-locked, immutable replica inside a temporary landing bucket. | Modifications to the source file during processing can corrupt downstream parser outputs. |
| **4** | **Parsing & OCR** | Runs layout analysis, separates text from figures, and processes scanned documents using OCR. | OCR errors misinterpret numeric data, corrupting downstream generation. |
| **5** | **Format Normalization** | Translates parsed elements into a structured, strict UTF-8 Markdown representation. | Unnormalized syntax structure breaks consistent chunking algorithms. |
| **6** | **Boilerplate Removal** | Strips headers, footers, licensing text, and web navigation markers. | Boilerplate noise pollutes vector search spaces, inflating context costs. |
| **7** | **Redaction & PII Masking** | Runs regex and NER classifiers to redact or replace credentials and customer PII. | Missing redactions expose confidential records to external processing endpoints. |
| **8** | **Deduplication** | Runs exact byte hashes and MinHash LSH queries to identify and drop duplicate files. | Redundant files inflate index sizes and cause bias in retrieved content. |
| **9** | **Entity Resolution** | Maps extracted text entities to unique Graph IDs using alias tables. | Ambiguous entities lead to retrieval errors across similar projects or users. |
| **10** | **Metadata Tagging** | Evaluates document structural headers, mapping attributes to the target JSON schema. | Missing metadata tags prevent effective query-time pre-filtering. |
| **11** | **Authority Scoring** | Computes a quantitative authority score based on origin system and review status. | Treats unapproved drafts as equal to systems of record during retrieval. |
| **12** | **Lineage Recording** | Logs the activities, agents, and processing steps in a PROV-O-compliant ledger. | Inability to audit the transformation history limits forensic debugging. |
| **13** | **Index Loading** | Loads the finalized, partitioned vectors, keywords, and graph records into active storage. | Out-of-sync indexes serve stale or deleted knowledge assets. |

### Parsing Performance Analysis

The parser selected for Stage 4 dictates the structural quality ceiling of the entire corpus. If the parser misaligns tables, merges distinct columns, or ignores layout hierarchies, downstream semantic retrieval is fundamentally limited.
The following evaluation table compares three industry-standard document parsing engines based on empirical evaluation data:

| Metric / Capability | Docling (IBM Research) | Unstructured (Unstructured.io) | LlamaParse (LlamaIndex) |
| :---- | :---- | :---- | :---- |
| **Core Structural Engine** | Layout analysis via DocLayNet; table cell parsing via TableFormer. | Transformer-based layout analysis and OCR pipeline. | Agentic OCR with expert model orchestration. |
| **Table Cell Extraction Accuracy** | **97.9% accuracy** on multi-level, nested, and complex table structures. | **100% on simple tables**, but drops to **75% on complex, multi-row structures**. | **100% on simple tables**, but fails on complex layouts with column shifts. |
| **Text Extraction Fidelity** | High. Preserves paragraph breaks and technical phrasing. | Inconsistent line breaks; merges paragraph breaks; prone to over-extraction. | Inconsistent with complex layouts; prone to word merging and content hallucinations. |
| **Single-Page Parse Latency** | **6.28 seconds**. | **51.06 seconds** (very slow; highly inefficient for large pipelines). | **~6.00 seconds**. |
| **50-Page Parse Latency** | **65.12 seconds** (demonstrates predictable, linear scaling). | **141.02 seconds** (non-linear scaling issues). | **~6.00 seconds** (highly optimized cloud extraction). |
| **Markdown Structural Output** | Good. Clear section headers, though nested headings are sometimes flattened to `##`. | Basic structure extraction; struggles with multi-level section hierarchies. | Struggles with deep layout hierarchies; merges section boundaries into blocks. |
| **Downstream Architectural Fit** | Best for processing technical documents and dense financial reports. | Suitable for batch-oriented ETL data normalization but restricted by latency limitations. | Best for high-velocity, lightweight agent workflows where speed is prioritized over table accuracy. |

## Source Authority and Provenance Models

A mature enterprise corpus must account for the reality that organizational documents carry varying levels of authority. Treating a casual conversation or an unapproved draft with the same weight as a validated system-of-record entry introduces serious compliance and factual risks.

### Source Authority Model

To solve this, the system assigns a quantitative **Source Authority Score** (`A_s ∈ [0.0, 1.0]`) to every ingested resource. At query time, this score is used as a weight factor during vector retrieval scoring.
The table below defines the authority tiers of enterprise knowledge sources:

| Source Class | Target System | `A_s` | Volatility | Ownership and Stewards | Compliance Auditing | Appropriate Context Use Case |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| **Tier 1: Enterprise System of Record** | Production PostgreSQL DB, Core SAP, Salesforce. | 1.00 | Extremely Low | IT Database Administrators, Security Officers. | Complete ACID transaction logs and security reviews. | Verifying customer transaction values, current product stock, and billing amounts. |
| **Tier 2: Certified Corporate Policy** | Legal DMS, Approved HR Handbooks, Regulatory Manuals. | 0.90 | Low | Legal Counsel, Department Stewards. | Annual reviews and formal revision control. | Authoritative regulatory compliance answers and security protocols. |
| **Tier 3: Product Specifications** | GitHub Releases, Jira Epic specs, Product databases. | 0.75 | Moderate | Product Managers, Engineering Leads. | Code repository history and commit signatures. | Resolving current product hardware dimensions and API schemas. |
| **Tier 4: Dynamic Team Wikis** | Confluence, Notion Teams, Shared Google Docs. | 0.50 | High | Collaborative team creators. | Basic document modification history. | Finding internal team operational guides and system deployment tips. |
| **Tier 5: External Web Scrapes** | Scraped partner APIs, public vendor blogs. | 0.30 | Very High | Automated crawl agents. | Excluded from primary compliance boundaries. | Competitor pricing trends and industry news aggregation. |
| **Tier 6: User-Generated Uploads** | Active chat uploads, unclassified local PDFs. | 0.20 | Dynamic | End-user during active session. | Sandbox scanning and DLP inspection logs. | Dynamic analysis and summarization of local user files. |
| **Tier 7: Generated Summaries** | Background summaries, model claim extractions. | 0.10 | Instantaneous | Background AI processors, verification agents. | Complete PROV-O lineage tracking. | Accelerating broad topic discovery and semantic link indexing. |

### Provenance and Lineage Tracking via PROV-O

To guarantee complete auditability, the corpus platform must map every step of document discovery, parsing, translation, and chunking using the W3C Provenance Ontology (PROV-O). PROV-O uses a tripartite structure: **Entities** (assets, chunks, or claims), **Activities** (parser runs, chunk splits, or translation steps), and **Agents** (software systems or curators).
The RDF Turtle block below illustrates a complete lineage trail from a raw PDF document to a retrieved citation:

```turtle
@prefix prov: <http://www.w3.org/ns/prov#>.
@prefix xsd: <http://www.w3.org/2001/XMLSchema#>.
@prefix corp: <http://enterprise.ai/corpus/>.
@prefix agent: <http://enterprise.ai/agents/>.
@prefix act: <http://enterprise.ai/activities/>.

# 1. Raw Source Entity representation
corp:raw_hr_policy_pdf
    a prov:Entity ;
    prov:wasAttributedTo agent:hr_policy_director ;
    prov:generatedAtTime "2026-01-15T09:00:00Z"^^xsd:dateTime.

# 2. Parsing Activity
act:docling_parser_run_452
    a prov:Activity ;
    prov:startedAtTime "2026-06-06T10:00:00Z"^^xsd:dateTime ;
    prov:endedAtTime "2026-06-06T10:00:06Z"^^xsd:dateTime ;
    prov:wasAssociatedWith agent:docling_parser_engine.

# 3. Normalized Document Entity
corp:normalized_hr_policy_md
    a prov:Entity ;
    prov:wasDerivedFrom corp:raw_hr_policy_pdf ;
    prov:wasGeneratedBy act:docling_parser_run_452.

# 4. Chunking Activity
act:recursive_splitter_run_893
    a prov:Activity ;
    prov:startedAtTime "2026-06-06T10:01:00Z"^^xsd:dateTime ;
    prov:wasAssociatedWith agent:chunking_service.

# 5. Canonical Chunk Entity
corp:canonical_chunk_segment_12
    a prov:Entity ;
    prov:wasDerivedFrom corp:normalized_hr_policy_md ;
    prov:wasGeneratedBy act:recursive_splitter_run_893.

# 6. RAG Retrieval Activity
act:vector_retrieval_query_901
    a prov:Activity ;
    prov:startedAtTime "2026-06-06T13:45:00Z"^^xsd:dateTime ;
    prov:wasAssociatedWith agent:retrieval_orchestrator.

# 7. Context Object Entity
corp:context_object_claim_901
    a prov:Entity ;
    prov:wasDerivedFrom corp:canonical_chunk_segment_12 ;
    prov:wasGeneratedBy act:vector_retrieval_query_901.

# Agents
agent:hr_policy_director a prov:Agent.
agent:docling_parser_engine a prov:Agent ; prov:actedOnBehalfOf agent:it_data_platform_steward.
agent:chunking_service a prov:Agent.
agent:retrieval_orchestrator a prov:Agent.
agent:it_data_platform_steward a prov:Agent.
```

Using this structural ledger, a downstream model or auditor can perform recursive graph queries to trace a generated claim back to its raw source. If a model cites `context_object_claim_901`, the system can trace the chain back through `canonical_chunk_segment_12` and `normalized_hr_policy_md` to confirm that the source was `raw_hr_policy_pdf`, which was created by `hr_policy_director`.

## Normalization, Deduplication, and Canonicalization

Unstructured enterprise information frequently contains layout differences, formatting noise, and duplicate content. If ignored, this noise pollutes semantic indexes and causes retrieved results to contain redundant or conflicting sections.

```
+-------------------------------------------------------------------------------------------------+
|                         NORMALIZATION, DEDUPLICATION, AND CANONICALIZATION                      |
+-------------------------------------------------------------------------------------------------+
|
|  Goal: clean raw source material, remove duplicate knowledge, retain the highest-authority
|  version, and map entity variants to canonical graph records before retrieval.
|
|  [ Raw Sources ]
|        |
|        v
|  +------------------------------------------------------------------------------------------+
|  |                              1. Format Normalization                                     |
|  |                                                                                          |
|  |  UTF-8 cleanup | Markdown structure | ISO 8601 timestamps | SI units | locale tags       |
|  |  section boundaries | table structure | citation coordinates | schema-normalized fields  |
|  +---------------------------------------------+--------------------------------------------+
|                                                |
|                                                v
|  +------------------------------------------------------------------------------------------+
|  |                              2. Noise and Safety Cleanup                                 |
|  |                                                                                          |
|  |  remove boilerplate | strip headers/footers/nav | redact PII/secrets | repair OCR errors |
|  |  preserve source coordinates and transformation lineage                                  |
|  +---------------------------------------------+--------------------------------------------+
|                                                |
|                                                v
|  +------------------------------------------------------------------------------------------+
|  |                              3. Duplicate Detection                                      |
|  |                                                                                          |
|  |  exact byte hash -> lexical hash -> MinHash LSH -> semantic similarity clustering        |
|  |                                                                                          |
|  |  near-duplicate threshold example: Jaccard >= 0.80                                       |
|  +---------------------------------------------+--------------------------------------------+
|                                                |
|                                      [ Duplicate or Near-Duplicate? ]
|                                           /                    \
|                                    No    /                      \   Yes
|                                         v                        v
|                         [ Continue to Entity Pass ]       +----------------------------------+
|                                                           | 4. Duplicate Resolution          |
|                                                           |                                  |
|                                                           | Same version/timestamp: discard  |
|                                                           | Minor version difference: retain |
|                                                           | current or higher-authority copy |
|                                                           | System-of-record conflict:       |
|                                                           | retain stronger source and flag  |
|                                                           | weaker source for review         |
|                                                           +----------------+-----------------+
|                                                                            |
|                                                                            v
|  +------------------------------------------------------------------------------------------+
|  |                              5. Supersession and Lineage Update                          |
|  |                                                                                          |
|  |  mark old object superseded | link superseded_by | preserve audit trail | update indexes |
|  |  ensure derived chunks, embeddings, summaries, and claims follow the retained parent     |
|  +---------------------------------------------+--------------------------------------------+
|                                                |
|                                                v
|  +------------------------------------------------------------------------------------------+
|  |                              6. Entity Extraction and Alias Matching                     |
|  |                                                                                          |
|  |  extract entity mentions -> match aliases -> compare graph neighborhoods -> score match  |
|  |  examples: "Sony", "Sony Interactive", "SIE" -> canonical entity candidate               |
|  +---------------------------------------------+--------------------------------------------+
|                                                |
|                                  [ Canonical Entity Match? ]
|                                      /             |             \
|                                     /              |              \
|                                    v               v               v
|                           High Confidence   Ambiguous Match      No Match
|                                 |                |                |
|                                 v                v                v
|                    [ Merge to Canonical ID ] [ Review Queue ] [ Create New Entity ]
|                                 |                |                |
|                                 +----------------+----------------+
|                                                  |
|                                                  v
|  +------------------------------------------------------------------------------------------+
|  |                              7. Governed Corpus Update                                   |
|  |                                                                                          |
|  |  write canonical IDs, aliases, parent pointers, duplicate decisions, authority choices,  |
|  |  redaction state, and lineage events to the corpus object store and graph index.         |
|  +------------------------------------------------------------------------------------------+
|
+-------------------------------------------------------------------------------------------------+
| Rule: normalize before splitting, deduplicate before indexing, and canonicalize entities before |
| writing graph memory. Otherwise the retrieval system learns your filing cabinet’s bad habits.   |
+-------------------------------------------------------------------------------------------------+
```

### Multi-Level Normalization Protocol

The ingestion pipeline enforces strict normalization standards to ensure uniform metadata filtering and clean text formatting:

* **Document and Text Normalization**: Raw inputs are processed, characters are converted to strict UTF-8, and non-printable elements are stripped. Headings are mapped to standard Markdown `#` heading structures.
* **Temporal Normalization**: All document dates are parsed and converted to ISO 8601 UTC format (YYYY-MM-DDTHH:MM:SSZ).
* **Unit and Schema Normalization**: Measurements are converted to standard SI base units, and structural metadata parameters are mapped to strict schema types (e.g., UUID format for identifier fields).
* **Language and Locale Handling**: Documents are analyzed via language detection models and tagged with ISO 639-1 codes. Multilingual files map to parallel translation references.
* **Citation Normalization**: Author fields are parsed and formatted to a uniform corporate format, ensuring consistency in downstream citation generation.

### Near-Duplicate Detection via MinHash LSH

The pipeline uses MinHash Locality-Sensitive Hashing (LSH) to identify near-duplicate documents and chunks, preventing redundant files from cluttering the index.
For document token sets `A` and `B`, the system calculates their Jaccard similarity:

```text
J(A, B) = |A ∩ B| / |A ∪ B|
```

MinHash approximates this similarity by applying independent hash functions to represent token permutations. The probability that two MinHash signatures match equals the Jaccard similarity:

```text
P(MinHash(A) = MinHash(B)) = J(A, B)
```

By building a signature matrix from `k = 128` independent hash functions and partitioning the rows into `b` bands of `r` rows (`k = b * r`), the probability that a document pair hashes to the same bucket in at least one band is:

```text
P_match = 1 - (1 - s^r)^b
```

where `s = J(A, B)`. With `b = 16` and `r = 8`, the LSH S-curve inflection point lies at `t ≈ (1 / b)^(1 / r) = 16^(-1/8) ≈ 0.71`, which yields a `94.7%` candidate-pair match probability at `s = 0.80` (and `99.4%` at `s = 0.85`). Candidate pairs flagged by LSH are then verified by exact Jaccard computation against the operational duplicate threshold (`T = 0.80` or `0.85` depending on corpus strictness).
The system resolves duplicate flags using the following logic:

* **Exact Metadata Match**: If the duplicate file carries the exact same version and timestamp as an existing entry, the system discards the duplicate to save index space.
* **Variant with Version Difference**: If the duplicate contains minor updates or a different version string, the system retains the higher-tier version and marks the older entry as superseded.
* **Variant with System-of-Record Discrepancy**: If near-duplicate content is found across different systems of record, the entry from the higher-authority source (`A_s`) is retained, and the other is flagged for human review.

### Canonical Entity and Alias Model

When documents refer to a single entity using different names (e.g., *"Sony"*, *"Sony Interactive"*, *"SIE"*), standard vector searches return fragmented contexts. To prevent this, systems must implement **Proxy-Pointer RAG**.


```
+------------------------------------------------------------------------------------------------+
|                               CANONICAL ENTITY AND ALIAS MODEL                                 |
+------------------------------------------------------------------------------------------------+
|
|  Goal: prevent entity sprawl by resolving names, aliases, acronyms, and local references to
|  stable canonical IDs before writing chunks, claims, or graph edges.
|
|  [ Ingested Document / Chunk / Claim ]
|        |
|        v
|  +------------------------------------------------------------------------------------------+
|  |                              1. Entity Profile Construction                              |
|  |                                                                                          |
|  |  Extract: surface name, entity type, local context, relationships, document section,     |
|  |  tenant/project scope, source authority, language, and nearby entities.                  |
|  |                                                                                          |
|  |  Example profile:                                                                        |
|  |      surface_name = "Sony"                                                               |
|  |      related_terms = ["PlayStation", "SIE", "trademark", "console division"]             |
|  +---------------------------------------------+--------------------------------------------+
|                                                |
|                                                v
|  +------------------------------------------------------------------------------------------+
|  |                              2. Multi-Track Query Decomposition                          |
|  |                                                                                          |
|  |  Generate targeted checks:                                                               |
|  |                                                                                          |
|  |  - raw name search: "Sony"                                                               |
|  |  - alias search: "Sony Interactive", "SIE"                                               |
|  |  - relationship search: "owns PlayStation trademark"                                     |
|  |  - scoped search: active tenant, project, corpus, jurisdiction                           |
|  |  - graph search: nearby nodes and existing canonical IDs                                 |
|  +----------------------+----------------------+----------------------+-------------------- +
|                         |                      |                      |
|                         v                      v                      v
|      +-------------------------+  +-----------------------+  +-----------------------------+
|      | Vector / Hybrid Search  |  | Alias Table Lookup    |  | Knowledge Graph Lookup      |
|      |                         |  |                       |  |                             |
|      | finds candidate chunks  |  | finds known spelling, |  | finds existing nodes,       |
|      | and parent sections     |  | acronym, old-name     |  | edges, parent entities,     |
|      |                         |  | variants              |  | and relationship patterns   |
|      +-----------+-------------+  +-----------+-----------+  +-------------+---------------+
|                  |                            |                            |
|                  +----------------------------+----------------------------+
|                                               |
|                                               v
|  +------------------------------------------------------------------------------------------+
|  |                              3. Parent-Section Loading                                   |
|  |                                                                                          |
|  |  Do not reconcile from isolated chunks alone. Load the structurally intact parent section|
|  |  so the reconciler can see local definitions, headings, tables, and relationship context.|
|  +---------------------------------------------+--------------------------------------------+
|                                                |
|                                                v
|  +------------------------------------------------------------------------------------------+
|  |                              4. Reconciliation Scoring                                   |
|  |                                                                                          |
|  |  Compare candidate entities using:                                                       |
|  |                                                                                          |
|  |  name similarity | alias match | entity type | relationship match | source authority     |
|  |  tenant/project scope | graph-neighborhood fit | temporal validity | confidence score    |
|  +---------------------------------------------+--------------------------------------------+
|                                                |
|                                      [ Reconciliation Decision ]
|                                      /             |             \
|                                     /              |              \
|                                    v               v               v
|                          Strong Existing     Ambiguous Existing      No Existing
|                              Match                Match                Match
|                                |                   |                   |
|                                v                   v                   v
|               +-------------------------+ +--------------------+ +---------------------------+
|               | Merge to Canonical ID   | | Pending Entity     | | Create Canonical Entity   |
|               |                         | | Review             | |                           |
|               | attach alias, update    | | hold graph write,  | | assign new ID, store      |
|               | confidence, preserve    | | request resolver,  | | aliases, provenance,      |
|               | lineage and source      | | avoid false merge  | | scope, and initial edges  |
|               +------------+------------+ +---------+----------+ +-------------+-------------+
|                            |                        |                          |
|                            +------------------------+--------------------------+
|                                                     |
|                                                     v
|  +------------------------------------------------------------------------------------------+
|  |                              5. Graph and Corpus Write                                   |
|  |                                                                                          |
|  |  Write canonical_entity_id to chunks, claims, summaries, embeddings, citations, and      |
|  |  Corpus Object metadata. Store alias history and reconciliation evidence for audit.      |
|  +------------------------------------------------------------------------------------------+
|
+------------------------------------------------------------------------------------------------+
| Rule: entity aliases are resolved at the database layer, not left for the model to guess during|
| answer generation. Retrieval should return canonical knowledge, not name soup.                 |
+------------------------------------------------------------------------------------------------+
```

Under this model, the system processes entities as follows:

1. **Entity Profile Construction**: When a new document is ingested, an upstream model extracts entity names and builds an **Entity Profile** that captures the surrounding context and relations.
2. **Multi-Track Query Decomposition**: The query engine decomposes this profile into targeted sub-queries, checking raw entity names, specific relationship definitions, and broader semantic contexts.
3. **Pointers to Parent Sections**: When a vector hit is returned, the system ignores the localized chunk text. It reads the chunk's metadata to locate its parent document and loads the **entire, structurally intact parent section** to preserve context.
4. **LLM-Driven Reconciliation**: A specialized Reconciler LLM evaluates the parent section against existing knowledge graph coordinates to merge variations to a single Canonical ID. This resolves alias variations at the database layer before storage, providing the graph with precise, localized neighborhood coordinates and eliminating entity sprawl.

## Permission-Aware Indexing Model and Sensitivity Inheritance

A major vulnerability in enterprise AI search is data exposure through retrieved context. Unmanaged vector searches can pull sensitive text (such as salary tables or private communications) and pass them to unauthorized users simply because their semantic vectors match the query.
To resolve this, the system must enforce access control checks **before** vector similarity scoring takes place. Applying permissions after retrieval is insecure; it allows unauthorized data to be fetched into memory and exposes security side-channels, such as observing differences in vector search latencies or utilizing unauthorized rerank scores to deduce private text content.

```
User Query + JWT Token
         │
         ├──> Native Token-Based Query (Entra ID) ──> Extract claims (Roles, Groups)
         │                                        ──> Match index security metadata
         │                                        ──> Filter out unauthorized vectors BEFORE ANN search
         │
         └──> Security Filter Query Plan (Cerbos) ──> Evaluate ABAC/RBAC policy
                                                  ──> Generate native SQL/Vector pre-filters
                                                  ──> Execute secure, constrained retrieval
```

### Security Propagation and Sensitivity Inheritance

To prevent security gaps, any downstream summary, metadata field, extracted claim, evaluation dataset, prompt cache, or memory block derived from a parent source **inherits the identical security classification and ACL constraints of that source** unless explicitly downgraded by a certified administrative workflow.
If a parent document is classified as confidential, all derived chunks and summaries inherit the confidential tag. This sensitivity propagation ensures that restricted data cannot be accidentally laundered through summaries, embeddings, vector indexes, or memory writes.

### Secure Ingestion and Retrieval Patterns

The following Python implementation patterns demonstrate how to enforce permission-aware indexing and secure query filtering:

#### 1. Security Metadata and RBAC Pre-Filtering

At ingestion time, every vector chunk is tagged with its tenant, allowed security groups, and classifications. The search engine enforces RBAC prior to approximate nearest neighbor (ANN) matching.

```python
from dataclasses import dataclass
from typing import List, Dict, Any, Optional

@dataclass
class SecureChunk:
    id: str
    text: str
    tenant_id: str
    allowed_roles: List[str]
    department: str
    classification: str
    doc_version: str

class SecureRetrievalEngine:
    def __init__(self, vector_store_client: Any):
        self.client = vector_store_client

    def rbac_prefilter(self, tenant_id: str, user_roles: List[str]) -> Dict[str, Any]:
        """
        Generates database-native pre-filtering conditions.
        Enforces that the tenant matches and the user possesses at least one matching role.
        """
        return {
            "and": [
                {"field": "tenant_id", "equals": tenant_id},
                {"field": "allowed_roles", "in": user_roles}
            ]
        }

    def secure_search(self, query_vector: List[float], tenant_id: str, user_roles: List[str], top_k: int = 10) -> List:
        # Generate the pre-filter block
        filter_conditions = self.rbac_prefilter(tenant_id, user_roles)

        # Execute the ANN vector search with pre-filtering enforced natively
        results = self.client.search(
            vector=query_vector,
            filter=filter_conditions,
            limit=top_k
        )
        return results
```

#### 2. Attribute-Based Access Control (ABAC) Filtering

For fine-grained, dynamic rules (e.g., checking user geography, department match, and clearance level simultaneously), the system utilizes an ABAC filter.

```python
@dataclass
class UserContext:
    identity_id: str
    tenant_id: str
    departments: List[str]
    clearance_level: str  # e.g., 'public', 'internal', 'confidential'

class ABACEnforcer:
    @staticmethod
    def construct_abac_filter(user: UserContext) -> Dict[str, Any]:
        """
        Ensures users can only retrieve chunks matching their department,
        their exact tenant, and at or below their active clearance level.
        """
        clearance_hierarchy = {
            "public": ["public"],
            "internal": ["public", "internal"],
            "confidential": ["public", "internal", "confidential"]
        }

        allowed_clearances = clearance_hierarchy.get(user.clearance_level, ["public"])

        return {
            "and": [
                {"field": "tenant_id", "equals": user.tenant_id},
                {"field": "department", "in": user.departments},
                {"field": "classification", "in": allowed_clearances}
            ]
        }
```

#### 3. Row-Level Security (RLS) for Database-Backed Memory and Agents

For agents executing structured SQL queries via Text2SQL, PostgreSQL Row-Level Security must be enforced on the connection session to prevent query injection from leaking cross-tenant data.

```sql
-- Enable RLS on the core agent memory table
ALTER TABLE agent_memory_store ENABLE ROW LEVEL SECURITY;

-- Establish the tenant isolation policy using session variables
CREATE POLICY tenant_isolation_policy
ON agent_memory_store
FOR ALL
USING (tenant_id = NULLIF(current_setting('app.current_tenant', true), ''));
```

The database adapter execution pattern maps the authenticated user principal to this session variable prior to query processing (paired with a read-only database role and single-statement SQL AST validation so model-generated SQL cannot issue `SET`/`RESET` or stacked statements):

```python
from sqlalchemy import text
from sqlalchemy.orm import Session

def execute_agent_query(db_session: Session, user: UserContext, generated_sql: str) -> List:
    """
    Executes an LLM-generated SQL query safely.
    Enforces Row-Level Security by setting the session variable before execution.
    """
    try:
        # Enforce the active tenant parameter in the PostgreSQL transaction context
        db_session.execute(
            text("SET LOCAL app.current_tenant = :tenant"),
            {"tenant": user.tenant_id}
        )

        # Execute the generated SQL query. RLS is enforced natively at the database engine level.
        result = db_session.execute(text(generated_sql))
        return [dict(row) for row in result.mappings()]
    except Exception as e:
        db_session.rollback()
        raise PermissionError(f"SQL execution failed or blocked by policy engine: {str(e)}")
```

## Versioning, Retention, Redaction, and Archival Policy Map

Enterprise document repositories are dynamic environments. A document's legal authority changes as laws adapt, product lines deprecate, and retention schedules expire.

```
+------------------------------------------------------------------------------------------------+
|                  VERSIONING, RETENTION, REDACTION, AND ARCHIVAL POLICY MAP                     |
+------------------------------------------------------------------------------------------------+
|
|  Goal: manage document authority, retrieval eligibility, retention obligations, redaction
|  paths, supersession links, archival movement, legal holds, and defensible deletion.
|
|  [ New or Updated Corpus Object ]
|        |
|        v
|  +------------------------------------------------------------------------------------------+
|  |                              Lifecycle Classification                                    |
|  |                                                                                          |
|  |  determine version_state, retention_class, sensitivity_class, legal_hold_status,         |
|  |  valid_from/valid_until, owner, steward, supersession links, and retrieval eligibility.  |
|  +---------------------------------------------+--------------------------------------------+
|                                                |
|                                                v
|  +------------------------------------------------------------------------------------------+
|  |                              Document Version States                                     |
|  +----------------------+----------------------+----------------------+---------------------+
|                         |                      |                      |
|                         v                      v                      v
|      +-------------------------+  +-----------------------+  +-----------------------------+
|      | Draft                   |  | Approved              |  | Active                      |
|      |                         |  |                       |  |                             |
|      | excluded from retrieval |  | queued for validation |  | eligible for standard       |
|      | stored for authors only |  | and index loading     |  | retrieval and citation      |
|      +-----------+-------------+  +-----------+-----------+  +-------------+---------------+
|                  |                            |                            |
|                  |                            v                            v
|                  |                +-----------------------+  +-----------------------------+
|                  |                | Deprecated            |  | Superseded                  |
|                  |                |                       |  |                             |
|                  |                | valid_until expired;  |  | replaced by newer version;  |
|                  |                | historical retrieval  |  | active queries reroute to   |
|                  |                | only                  |  | superseded_by target        |
|                  |                +-----------+-----------+  +-------------+---------------+
|                  |                            |                            |
|                  +----------------------------+----------------------------+
|                                               |
|                                               v
|  +------------------------------------------------------------------------------------------+
|  |                              Security and Redaction Branch                               |
|  |                                                                                          |
|  |  Sensitive source?                                                                       |
|  |        |                                                                                 |
|  |        +-- No  -> retain inherited classification and continue lifecycle processing.     |
|  |        |                                                                                 |
|  |        +-- Yes -> create Redacted Derivative if lower-clearance use is allowed.          |
|  |                  Mask PII/secrets, assign derivative ID, preserve parent lineage,        |
|  |                  inherit or narrow ACLs, and mark redaction_status.                      |
|  +---------------------------------------------+--------------------------------------------+
|                                                |
|                                                v
|  +------------------------------------------------------------------------------------------+
|  |                              Retention and Legal Hold Gate                               |
|  |                                                                                          |
|  |  Retention trigger reached?                                                              |
|  |        |                                                                                 |
|  |        +-- No  -> maintain current archival_state and schedule next review.              |
|  |        |                                                                                 |
|  |        +-- Yes -> check legal_hold_status.                                               |
|  |                         |                                                                |
|  |                         +-- Legal hold active -> freeze deletion, lock record, restrict  |
|  |                         |                        mutation, preserve all derivatives.     |
|  |                         |                                                                |
|  |                         +-- No legal hold -> archive or delete according to policy.      |
|  +---------------------------------------------+--------------------------------------------+
|                                                |
|                                                v
|  +------------------------------------------------------------------------------------------+
|  |                              Archival / Disposal Outcomes                                |
|  +----------------------+----------------------+----------------------+---------------------+
|                         |                      |                      |
|                         v                      v                      v
|      +-------------------------+  +-----------------------+  +-----------------------------+
|      | Archived                |  | Legal Hold            |  | Deleted / Disposed          |
|      |                         |  |                       |  |                             |
|      | cold storage, excluded  |  | immutable preservation|  | cryptographic erasure from  |
|      | from standard indexes,  |  | blocks deletion and   |  | storage, vector indexes,    |
|      | available for audit     |  | retention expiry      |  | caches, and derivatives     |
|      +-----------+-------------+  +-----------+-----------+  +-------------+---------------+
|                  |                            |                            |
|                  +----------------------------+----------------------------+
|                                               |
|                                               v
|  +------------------------------------------------------------------------------------------+
|  |                              Index and Lineage Propagation                               |
|  |                                                                                          |
|  |  Update vector index, keyword index, graph records, summaries, extracted claims, citation|
|  |  anchors, prompt caches, audit logs, and downstream context-eligibility filters.         |
|  +------------------------------------------------------------------------------------------+
|
+------------------------------------------------------------------------------------------------+
| Rule: document lifecycle is not cosmetic metadata. It determines whether a knowledge asset can |
| be retrieved, cited, redacted, archived, frozen, superseded, or permanently destroyed.         |
+------------------------------------------------------------------------------------------------+
```

### Versioning and Supersession Rules

The corpus lifecycle engine enforces distinct state transitions to manage the valid lifespan of documents:

* **Draft**: The document is under revision and is completely excluded from active retrieval.
* **Approved**: The document is verified and queued for index loading.
* **Active**: The current standard reference. This document is eligible for standard retrieval.
* **Deprecated**: The document's valid timestamp has expired, but it remains searchable for historical query cases.
* **Superseded**: A newer version ID replaces this document. Active retrieval queries are automatically rerouted to the new file, while the older version remains linked for audit trail purposes.
* **Archived**: The document is moved to low-performance cold storage and excluded from standard search indexes.
* **Legal Hold**: The document is marked with an active legal hold tag, freezing automatic deletion and retention triggers for audit compliance.
* **Redacted Derivative**: A version with PII and sensitive terms masked or replaced, allowing it to be used in lower-clearance contexts.
* **Deleted**: The document is cryptographically erased from all physical storage, memory caches, and vector indexes.

### Records Management Alignment

To support defensible deletion and structural archival, the corpus lifecycle engine must integrate standards derived from the United States Department of Defense records management strategies:

* **DoD Instruction 5015.02 / DoD 8180.01 Compliance**: Systems must prioritize programmatic records management over platform-centric architectures, recognizing that organizational records outlast any single software application's lifecycle.
* **DTM-22-001 Guidelines**: The database must support safe-harbor retention periods, secure metadata-based deletion schedules, and guarantee that data remains completely interoperable across storage layers.

The policy map below defines the retention and redaction rules for enterprise knowledge classes:

| Ingestion Category | Retention Trigger Type | Retention Lifespan | Redaction Requirement | Archival State Destination |
| :---- | :---- | :---- | :---- | :---- |
| **Financial Ledgers** | Event-Based: Fiscal Year Closure. | 7 Years. | Mask individual account IDs and customer PII. | Encrypted database table; excluded from active RAG indexes. |
| **HR Employee Files** | Metadata-Based: Employee Termination. | 10 Years. | Complete redaction of SSNs, home addresses, and private medical histories. | Placed under read-only schema lock; restricted to authorized HR admins. |
| **Legal Contracts** | Time-Based: Expiration of terms. | 20 Years. | Redaction of third-party business names and trade secrets before vector load. | Retained on active index under strict legal-access scopes. |
| **Product Manuals** | Version-Based: Product End-of-Life. | Indefinite. | Low-risk; zero redaction required. | Moved to "Legacy Archive" index; matching queries receive a "Superseded" banner. |
| **Customer Tickets** | Metadata-Based: Resolution Status. | 1 Year. | Automatic extraction and deletion of customer credentials and billing tokens. | Cleared for automatic deletion from index unless marked with a Legal_Hold tag. |

## Conflict Resolution and Epistemic Belief Revision

When retrieval systems ingest conflicting inputs (such as an old API manual and a newer specification, or contradictory policy guidelines), standard RAG blindly merges the text. This forces the model into a **Context-Compliance Regime**, where it outputs incorrect or hallucinated claims because the retrieved context dominates its parametric memory.

```
+------------------------------------------------------------------------------------------------+
|                    CONFLICT RESOLUTION AND EPISTEMIC BELIEF REVISION                           |
+------------------------------------------------------------------------------------------------+
|
|  Goal: prevent retrieval from flattening contradictory sources into a single confident answer.
|  Conflicts must be isolated, scoped, resolved, logged, or surfaced as unresolved.
|
|  [ Retrieval Candidate Set ]
|        |
|        v
|  +------------------------------------------------------------------------------------------+
|  |                              Step 1: Contextual Extraction                               |
|  |                                                                                          |
|  |  Extract a_ctx: the answer asserted strictly by the retrieved context.                   |
|  |  Ignore parametric memory and do not reconcile yet.                                      |
|  +---------------------------------------------+--------------------------------------------+
|                                                |
|                                                v
|  +------------------------------------------------------------------------------------------+
|  |                              Step 2: Parametric Extraction                               |
|  |                                                                                          |
|  |  Extract a_param: the answer produced from model knowledge without retrieved context.    |
|  |  Treat this as a comparison signal, not as authoritative truth.                          |
|  +---------------------------------------------+--------------------------------------------+
|                                                |
|                                                v
|  +------------------------------------------------------------------------------------------+
|  |                              Step 3: Divergence Check                                    |
|  |                                                                                          |
|  |  Compare a_ctx and a_param. Also compare retrieved sources against each other.           |
|  |                                                                                          |
|  |  Check: entity mismatch | date mismatch | jurisdiction mismatch | product/customer scope |
|  |         source authority | version state | supersession links | conflict_status          |
|  +---------------------------------------------+--------------------------------------------+
|                                                |
|                                      [ Divergence Detected? ]
|                                          /                    \
|                                   No    /                      \   Yes
|                                        v                        v
|  +-------------------------------------------+   +--------------------------------------------+
|  | Output grounded answer with normal        |   | Step 4: Premise Isolation                  |
|  | citations and standard confidence.        |   |                                            |
|  |                                           |   | Extract the discrete premises causing      |
|  | Log: no conflict detected.                |   | the conflict and bind each to source,      |
|  +----------------------+--------------------+   | citation span, authority, scope, and time. |
|                         |                        +-------------------+------------------------+
|                         |                                            |
|                         |                                            v
|                         |                        +--------------------------------------------+
|                         |                        | Step 5: Scoped Variation Test              |
|                         |                        |                                            |
|                         |                        | Are the claims both valid under different  |
|                         |                        | temporal, jurisdictional, product, tenant, |
|                         |                        | or customer scopes?                        |
|                         |                        +-------------------+------------------------+
|                         |                                            |
|                         |                              +-------------+-------------+
|                         |                              |                           |
|                         |                            Yes                           No
|                         |                              |                           |
|                         |                              v                           v
|                         |            +-------------------------------+  +--------------------+
|                         |            | Scoped Variation Resolution   |  | True Contradiction |
|                         |            |                               |  | Resolution         |
|                         |            | Preserve both claims, attach  |  |                    |
|                         |            | scope conditions, and answer  |  | Compare authority, |
|                         |            | conditionally.                |  | recency, version,  |
|                         |            |                               |  | provenance, and    |
|                         |            | Example: "For EU accounts..." |  | trust score.       |
|                         |            +---------------+---------------+  +----------+---------+
|                         |                             |                            |
|                         |                             |                            v
|                         |                             |         +----------------------------+
|                         |                             |         | Resolved?                  |
|                         |                             |         +-------------+--------------+
|                         |                             |                      / \
|                         |                             |               Yes   /   \   No
|                         |                             |                    v     v
|                         |                             |    +----------------+  +-------------+
|                         |                             |    | Select winning |  | Quarantine  |
|                         |                             |    | claim; mark    |  | conflicting |
|                         |                             |    | displaced claim|  | claims; do  |
|                         |                             |    | superseded or  |  | not compile |
|                         |                             |    | overridden.    |  | as truth.   |
|                         |                             |    +-------+--------+  +------+------+
|                         |                             |                |                  |
|                         +-----------------------------+----------------+------------------+
|                                                              |
|                                                              v
|  +------------------------------------------------------------------------------------------+
|  |                              Conflict-Aware Output                                       |
|  |                                                                                          |
|  |  If resolved: answer with selected claim, citation, and conflict log.                    |
|  |  If scoped: answer conditionally by region/time/product/customer scope.                  |
|  |  If unresolved: disclose uncertainty, exclude disputed claims from hard conclusions,     |
|  |  and trigger human review or system-of-record lookup.                                    |
|  +---------------------------------------------+--------------------------------------------+
|                                                |
|                                                v
|  +------------------------------------------------------------------------------------------+
|  |                              Audit and Belief Store Update                               |
|  |                                                                                          |
|  |  Store: a_ctx, a_param, premises, source spans, authority comparison, scope decision,    |
|  |  selected claim, quarantined claim IDs, confidence, and follow-up resolver action.       |
|  +------------------------------------------------------------------------------------------+
|
+------------------------------------------------------------------------------------------------+
| Rule: conflict is not noise to hide. It is evidence to structure. The system must distinguish  |
| true contradiction from scoped variation before the answer reaches the user.                   |
+------------------------------------------------------------------------------------------------+
```

### Distinguishing Contradiction from Scoped Variation

A contradiction is not always a quality failure. Two conflicting statements can both be true if their valid operational domains differ. The corpus engine must evaluate three core variables to determine whether a conflict represents a structural error or a scoped variation:

1. **Temporal Domain**: Statement X is valid for Fiscal Year 2025; Statement Y is valid for Fiscal Year 2026.
2. **Jurisdiction / Region**: Statement X applies in California (CA); Statement Y applies in the European Union (EU).
3. **Product / Customer Scope**: Statement X governs Enterprise customers; Statement Y governs Basic tier accounts.

If these scopes overlap entirely, a true contradiction exists, and the system must flag the objects as disputed.

### Context-Driven Decomposition (CDD) Framework

To resolve these epistemic knowledge conflicts, systems must implement the **Context-Driven Decomposition (CDD)** belief-revision framework. CDD structures the inference process into five distinct steps to detect and arbitrate factual divergence:

* **Step 1: Contextual Extraction**: The model extracts the answer strictly as asserted by the retrieved context (`a_ctx`), ignoring its own parametric knowledge.
* **Step 2: Parametric Extraction**: The model generates the answer using only its pre-trained parametric memory (`a_param`).
* **Step 3: Divergence Check**: The system compares `a_ctx` and `a_param` to evaluate if they represent conflicting facts.
* **Step 4: Premise Isolation**: If a divergence is detected, the system extracts the discrete premises from the retrieved context C that drive the contradiction.
* **Step 5: Resolution**: The isolated premises are evaluated against source authority metrics, temporal timestamps, and metadata to output the final resolved answer, accompanied by an explicit conflict log.

### CDD Performance under Adversarial Evaluation

The CDD framework significantly improves RAG accuracy under knowledge stress tests compared to standard retrieval baselines:

| Evaluation Setting | Standard RAG Accuracy | CDD Accuracy | Mistake-Injection Causal Sensitivity |
| :---- | :---- | :---- | :---- |
| **Entity Swap Attacks** | 58.4% | **88.0%** | Corrects malicious entity substitutions. |
| **Logical Contradictions** | 56.0% | **83.2%** | Identifies logical inconsistencies. |
| **Temporal Shifts (Drift)** | 68.8% | **71.3%** | Restores accuracy under historical drifts. |
| **Noisy Distractor Context** | 68.8% | **69.9%** | Ignores irrelevancies and out-of-scope files. |
| **TruthfulQA Misconceptions** | 15.0% | **78.1%** | Blocks model compliance with falsehoods. |

By treating knowledge conflict as an inference-time observable, CDD keeps the trace of factual dispute visible to compliance teams, ensuring that the final answer is auditable.

## Corpus Quality Evaluation and Observability

Managing a continuous ingestion pipeline requires strict observability. Data drift, parser regressions, and metadata omissions will corrupt retrieval indexing if left unmonitored.
The corpus platform must monitor and evaluate its data quality against these fifteen critical metrics:

| Metric Name | Mathematical Definition / Formulation | Target SLA | Failure Mitigation Strategy |
| :---- | :---- | :---- | :---- |
| **1. Provenance Completeness** | (Objects with Valid source_uri) / (Total Ingested Objects) | 100.00% | Reject ingestion of files missing verifiable parent URIs. |
| **2. Metadata Coverage** | (Objects with non-empty Mandatory Keys) / (Total Ingested Objects) | >99.90% | Route files with incomplete tags to human metadata-tagging queues. |
| **3. Exact Duplicate Rate** | (Identical Lexical Hash Matches) / (Total Ingested Documents) | <1.00% | Discard identical files during Stage 8 pipeline execution. |
| **4. Near-Duplicate Rate** | `(MinHash-Verified Jaccard Matches at T >= 0.85) / (Total Ingested Documents)` | <3.00% | Merge similar drafts; retain only the highest-authority version. |
| **5. Entity Resolution Accuracy** | (Correct Entity merges to Canonical ID) / (Total Extracted Entities) | >95.00% | Refine entity profile builder templates; adjust LLM merge logic. |
| **6. Alias Coverage Rate** | (Resolved Entity Aliases) / (Total Entity Synonyms Extracted) | >90.00% | Run background batch entity extraction and alias table updates. |
| **7. Permission Leakage Rate** | (Chunks retrieved without valid Role match) / (Total Evaluated Retrievals) | 0.00% | Enforce security checks before vector scoring is calculated. |
| **8. Redaction Propagation** | (Derived elements correctly redacting term t) / (Total derived elements from parent D) | 100.00% | Cascade parent redactions instantly using parent-child lineage paths. |
| **9. Citation Fidelity** | (Generations verified by Cited Source) / (Total Citations Generated) | >98.00% | Block output if cited context lacks semantic warrant for claims. |
| **10. Parse Error Rate** | (Mangled paragraph / layout outputs) / (Total Parsed Pages) | <2.00% | Upgrade parsing pipelines to structure-aware layout engines. |
| **11. OCR/Table Read Accuracy** | (Correctly extracted cells) / (Total cells in evaluation set) | >95.00% | Route documents with multi-row tables to Docling/TableFormer. |
| **12. Stale-Source Rate** | (Active Objects past valid_until date) / (Total Active Ingested Objects) | <0.50% | Trigger automated deprecation workflows; notify content owner. |
| **13. Conflict Detection Accuracy** | (True Contradictions Identified) / (Total Contradictions in System) | >95.00% | Implement Context-Driven Decomposition (CDD) at query time. |
| **14. Lineage Complete Rate** | (Objects with complete PROV-O trail) / (Total Ingested Objects) | 100.00% | Block ingestion of objects with incomplete activity or agent steps. |
| **15. Retrieval Eligibility** | (Candidate objects matching active scopes) / (Total Candidate set returned by index) | 100.00% | Reject candidates that violate geographic, version, or tenant scopes. |

## Knowledge Hygiene Checklist

Data preparation sets the quality ceiling for all downstream retrieval and generation processes. Ingestion teams must run this operational audit checklist prior to moving any document into active search indexes:

| Hygiene Step | Audit Criteria & Validation Rule | Operational System Trigger | Verification State |
| :---- | :---- | :---- | :---- |
| **Parser Validation** | Inspect 20 representative parsing outputs. Confirm no multi-column text merges horizontally. | Run parser comparison test. | [ ] Pending |
| **OCR/Table Check** | Verify multi-row table cells map to correct parents. | TableFormer structural analysis run. | [ ] Pending |
| **Encoding Cleanup** | Strip non-printable characters; repair broken UTF-8 bytes. | Regex syntax validation script. | [ ] Pending |
| **Boilerplate Removal** | Confirm headers, footers, and side navs are completely removed. | Sentence frequency analysis pass. | [ ] Pending |
| **Metadata Verification** | Enforce non-empty tags for mandatory schema keys. | Schema validator engine pass. | [ ] Pending |
| **Deduplication Pass** | Run exact byte hashing and MinHash duplicate checking. | Jaccard threshold evaluation pass. | [ ] Pending |
| **Alias Resolution** | Confirm entity variants map to stable Canonical IDs. | Reconciler LLM check. | [ ] Pending |
| **Redaction Execution** | Verify PII and credentials are masked or removed. | Automated DLP scanner check. | [ ] Pending |
| **Source Authority** | Verify authority tiers are assigned correctly (`A_s`). | Connector source authority mapping match. | [ ] Pending |
| **Version Verification** | Confirm document is marked active and has not expired. | Temporal validity window verification check. | [ ] Pending |
| **Permission Check** | Confirm SharePoint/NTFS ACLs match database parameters. | Entra ID query test run. | [ ] Pending |
| **Citation Registration** | Verify document carries a valid citation format. | Schema citation tag check. | [ ] Pending |

## Cross-Canon Handoff Map

Corpus engineering defines the governed data substrate beneath retrieval mechanics, freshness policies, context design, and compliance systems. The following table establishes how this report coordinates with other components of the AI systems canon.

| Upstream Report Reference | Downstream Target Report | System-Level Interface Mechanics | Canon Integration Objective |
| :---- | :---- | :---- | :---- |
| **AI-ENG-B — Context Architecture** | AI-ENG-D — Corpus Engineering | Context-side objects inherit the temporal validity, tenant scope, and owner fields defined in the corpus schema. | Connects context-compilation boundaries directly to source data governance. |
| **AI-ENG-C — Inference Economics** | AI-ENG-D — Corpus Engineering | Minimizes chunk bloat, duplicate files, and boilerplate text at the ingestion layer to control context costs. | Protects system margin by removing expensive, redundant context tokens. |
| **AI-ENG-D — Corpus Engineering** | **AI-ENG-E — Retrieval Mechanics** | Delivers normalized, permission-aware, and deduplicated candidate sets to the retrieval engine. | Establishes the secure dataset that query-writing and embedding models search. |
| **AI-ENG-D — Corpus Engineering** | **AI-ENG-F — Knowledge Freshness** | Provides version, supersession, and review triggers to control knowledge-base deprecation and freshness. | Drives the background routines that rebuild stale chunks and clear deprecated vectors. |
| **AI-ENG-D — Corpus Engineering** | **AI-ENG-T — Tenant Isolation** | Maps the explicit tenant and partition boundaries required to prevent multi-tenant data leaks. | Natively isolates user access before vector searches touch physical memory. |
| **AI-ENG-D — Corpus Engineering** | **AI-ENG-U — Supply-Chain Security** | Enforces sensitivity inheritance and redaction on derived assets to prevent data laundering. | Prevents high-classification data from leaking into lower-security models. |
| **AI-ENG-D — Corpus Engineering** | **AI-ENG-Z — Systems Telemetry** | Records execution timings, PROV-O traces, and parser performance to systems telemetry dashboards. | Monitors pipeline latency, extraction failures, and near-duplicate bloat in real time. |
| **AI-ENG-D — Corpus Engineering** | **AI-ENG-AA — Retrieval Evals** | Supplies ground-truth citation links and verified claims for retrieval and grounding evaluations. | Evaluates citation accuracy against direct source document coordinates. |
| **AI-ENG-D — Corpus Engineering** | **AI-ENG-AB — Auditability Trails** | Maintains a complete, immutable lineage record from raw source to generated output. | Satisfies legal compliance audits and forensic query reconstruction. |
| **AI-ENG-D — Corpus Engineering** | **AI-ENG-AD — Data Governance** | Enforces organizational compliance, retention rules, and DoD-grade records management standards. | Aligns the AI platform with corporate risk, legal discovery, and legal compliance policies. |
| **AI-ENG-D — Corpus Engineering** | **AI-ENG-AH — Build/Buy Strategy** | Compares parsing speed, table accuracy, and costs (such as Docling vs. LlamaParse APIs). | Guides resource allocation between local systems and vendor platforms. |

## Durable Principles of Corpus Engineering

* **The Relevance Fallacy**: Semantic relevance is downstream of authority, validity, and permission. A passage can be highly relevant to a query but still be unapproved, out-of-scope, or completely restricted under organizational access control policies.
* **The Lineage Mandate**: No derivative asset (chunk, summary, memory, embedding) may exist without an unbroken, machine-readable PROV-O lineage trail linking it back to its parent source file.
* **Pre-Retrieval Enforcement**: User access rights and group memberships must be evaluated and filtered **before** vector scoring takes place. Post-hoc filtering of retrieved vectors is a security vulnerability.
* **The Sensitivity Inheritance Rule**: Derived items must inherit the identical classification and access restriction parameters of their source material, preventing the accidental laundering of private data.
* **The Parser Quality Ceiling**: No downstream model optimizations can compensate for corrupted, misaligned, or poorly extracted document structures. Invest in layout-aware, cell-accurate parsing models.
* **The Epistemic Isolation Rule**: Contradictions between data sources must not be flattened into a single, merged answer. Systems must use belief-decomposition to isolate, flag, and log factual variations.
* **The System Independence Axiom**: Corporate records and their associated retention rules will outlive the lifespan of any single AI tool or vector database. Design systems for interoperable metadata storage and defensible erasure.

## Primary Anchor Bibliography

- Auer, C., Lysak, M., Nassar, A., Dolfi, M., Livathinos, N., Vagenas, P., Ramis, C. B., Omenetti, M., Lindlbauer, F., Dinkla, K., Weber, V., Morin, L., Meijer, I., Kuropiatnyk, V., & Staar, P. (2024). *Docling Technical Report*. arXiv:2408.09869. https://arxiv.org/abs/2408.09869
- Broder, A. Z. (1997). *On the Resemblance and Containment of Documents*. Proceedings of Compression and Complexity of SEQUENCES 1997, IEEE, 21–29.
- Chen, Y., Qian, P., Wang, S., Zhang, S., Xu, H., Lin, S., & Wei, X. (2026). *Does RAG Know When Retrieval Is Wrong? Diagnosing Context Compliance under Knowledge Conflict*. arXiv:2605.14473. https://arxiv.org/abs/2605.14473
- Databricks. (2026). *Build an Unstructured Data Pipeline for RAG*. Databricks Documentation. https://docs.databricks.com/aws/en/generative-ai/tutorials/ai-cookbook/quality-data-pipeline-rag
- Lebo, T., Sahoo, S., & McGuinness, D. (Eds.). (2013). *PROV-O: The PROV Ontology*. W3C Recommendation. https://www.w3.org/TR/prov-o/
- Leskovec, J., Rajaraman, A., & Ullman, J. D. (2020). *Mining of Massive Datasets* (3rd ed., Chapter 3: Finding Similar Items — MinHash and Locality-Sensitive Hashing). Cambridge University Press.
- Microsoft. (2026). *Document-Level Access Control in Azure AI Search*. Microsoft Learn. https://learn.microsoft.com/en-us/azure/search/search-document-level-access-overview
- PostgreSQL Global Development Group. (2026). *Row Security Policies*. PostgreSQL Documentation. https://www.postgresql.org/docs/current/ddl-rowsecurity.html
- U.S. Department of Defense. (2017). *DoD Instruction 5015.02: DoD Records Management Program* (incorporating Change 1). Executive Services Directorate. https://www.esd.whs.mil/portals/54/documents/dd/issuances/dodi/501502p.pdf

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
