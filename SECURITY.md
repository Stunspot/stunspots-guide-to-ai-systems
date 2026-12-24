# Security Policy

This repository contains Markdown knowledge materials for **Stunspot’s Guide to AI Systems**, not runtime application software (the only scripts are repository verification helpers under `scripts/check-docs.ps1` and `scripts/verify_okf.py`).

## Confidential First Contact

Email [contact@collaborative-dynamics.com](mailto:contact@collaborative-dynamics.com) with the subject **`[AI Systems Guide security] Private report request`**.

The first message should contain only enough non-sensitive information to establish a private reporting channel: the affected repository area, a broad impact category, and a safe way to reply. Do **not** send credentials, personal data, private paths, exploit payloads, or other sensitive evidence until the maintainer confirms the channel and handling plan.

Never put sensitive details in a public GitHub issue, pull request, discussion, or Discord message. If the email route bounces or cannot be used, open a [minimal public issue](https://github.com/Stunspot/stunspots-guide-to-ai-systems/issues/new/choose) stating only that you need a private security-reporting channel; include no vulnerability or sensitive-content details.

Use this path if you find:

- Exposed secrets, credentials, private paths, or private contact information.
- Malicious links or suspicious external references.
- Prompt-injection-style text that appears intentionally hostile to AI/RAG ingestion.
- Poisoned corpus content, unsafe instructions, or misleading source artifacts.
- Licensing, attribution, or provenance concerns that should not be handled in a public thread.

For ordinary typos, broken links, public-safe citation notes, or clarity improvements, use the [issue chooser](https://github.com/Stunspot/stunspots-guide-to-ai-systems/issues/new/choose) instead.

## Scope

In scope:

- Repository files.
- Published Markdown corpus materials.
- GitHub Pages navigation files.
- Manifest, citation, and metadata files.

Out of scope:

- Vulnerabilities in GitHub itself.
- Vulnerabilities in third-party model providers or RAG tools.
- General AI vendor support issues.
- Runtime bugs in software not contained in this repository.

## Handling Expectations

After a private channel is confirmed, provide the affected file or URL, the minimum excerpt needed to reproduce the concern, likely impact, and whether public disclosure could create additional harm. Redact secrets and personal data whenever hashes or bounded descriptions are sufficient.

Handling is maintainer-operated and best effort; no response-time or remediation-time service level is promised. The maintainer will aim to acknowledge a viable report, establish whether it is in scope, coordinate a correction or containment path, and agree on disclosure timing before sensitive details are made public.
