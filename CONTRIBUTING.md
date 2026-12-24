# Contributing

Thanks for improving **Stunspot’s Guide to AI Systems**. Corrections, source-quality notes, typo fixes, broken-link reports, accessibility repairs, and bounded clarity improvements are welcome.

## Choose the Right Route

- Use the [issue chooser](https://github.com/Stunspot/stunspots-guide-to-ai-systems/issues/new/choose) for a correction, source or citation concern, broken path, or small clarity problem.
- A small, self-contained repair may go directly to a pull request.
- Open an issue before a substantial rewrite, report move, knowledge-pack restructure, license change, or other change that would alter the canon’s architecture or public contract.
- Follow [SECURITY.md](./SECURITY.md) instead of a public issue when the report contains secrets, private data, exploit details, or other sensitive material.

Large unsolicited rewrites or structural changes may not be accepted. This is a curated canon, not a communal document landfill with a motivational poster over it.

## Source and Packaging Boundaries

The reports in `docs/volume-*/ai-eng-*.md` are canonical. Files under `knowledge-packs/` are derived packaging copies. A change to report content must identify every affected pack or explicitly state why pack regeneration is out of scope.

Do not move reports, change report identifiers, or alter knowledge-pack grouping without maintainer agreement. Keep the root `CITATION.cff` and the Pages mirror at `docs/CITATION.cff` identical.

## Make a Reviewable Change

Include:

1. the affected file and passage or user task;
2. the proposed correction;
3. evidence or applicability limits for factual and source-quality changes; and
4. the validation result and any check that was not run.

Do not describe static structure checks as factual review, live platform behavior, accessibility conformance, or measured model improvement. No paid model run is required for a documentation, path, packaging, citation, or support-material repair. If a change makes a behavioral claim, describe the actual method, model, inputs, comparison, and retained evidence.

## Validate a Change

From the repository root, run:

```powershell
./scripts/check-docs.ps1
python -B scripts/verify_okf.py
```

The gate checks local Markdown targets, the canonical report count, fenced JSON syntax and completeness, exact canonical report bodies in each expected knowledge pack, the expected license text, citation-mirror consistency, shared published-brand-image custody, and packaging debris. It does not fact-check the canon or prove model quality.

Before submitting, inspect `git diff --check` and the rendered Markdown affected by your change. For public-site changes, also check keyboard focus, narrow-screen reflow, link destinations, and meaningful image alternatives.

## Contribution License

Contributions do not change the repository license. Unless otherwise agreed in writing, submitted contributions are provided under the same license as the repository: Creative Commons Attribution 4.0 International.

Use of current-main repository material is governed by [LICENSE.md](./LICENSE.md) and explained in [NOTICE.md](./NOTICE.md). Versioned archives may carry different terms.

## Maintainer Discretion

This is a curated canon maintained by Sam “stunspot” Walker / Collaborative Dynamics. Suggestions are welcome, but final editorial judgment remains with the maintainer.
