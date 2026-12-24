#!/usr/bin/env python3
"""Verify OKF v0.3 metadata (37 canonical reports + 3 companion guides), LF line endings,
and manifest/citation parity for Stunspot's Guide to AI Systems.
"""

from __future__ import annotations

import json
import re
import sys
from pathlib import Path
from typing import Any

try:
    import yaml  # type: ignore
except ImportError:
    yaml = None

REPO_ROOT = Path(__file__).resolve().parent.parent
DOCS_DIR = REPO_ROOT / "docs"
COMPANION_FILES = (
    "agents-skills-augments-tools-and-capabilities.md",
    "worked-example-promptcraft.md",
    "worked-example-refund-agent.md",
)
TEXT_EXTS = {".md", ".json", ".yml", ".yaml", ".cff", ".py", ".ps1", ".css", ".html", ".txt"}
TEXT_NAMES = {".editorconfig", ".gitattributes", ".gitignore"}


class DuplicateKeyError(ValueError):
    pass


if yaml is not None:

    class _StrictLoader(yaml.SafeLoader):
        def construct_mapping(self, node: Any, deep: bool = False) -> dict[Any, Any]:
            seen: set[Any] = set()
            for key_node, _ in node.value:
                key = self.construct_object(key_node, deep=deep)
                if key in seen:
                    raise DuplicateKeyError(f"duplicate YAML key {key!r}")
                seen.add(key)
            return super().construct_mapping(node, deep=deep)

    _StrictLoader.yaml_implicit_resolvers = {
        ch: [(tag, rx) for tag, rx in resolvers if tag != "tag:yaml.org,2002:timestamp"]
        for ch, resolvers in yaml.SafeLoader.yaml_implicit_resolvers.items()
    }


def parse_fm(path: Path) -> dict[str, Any]:
    lines = path.read_text(encoding="utf-8").replace("\r\n", "\n").split("\n")
    if not lines or lines[0] != "---":
        return {}
    for i in range(1, len(lines)):
        if lines[i] == "---":
            block = "\n".join(lines[1:i])
            if yaml is not None:
                try:
                    data = yaml.load(block, Loader=_StrictLoader)
                except yaml.YAMLError as exc:
                    raise ValueError(f"invalid YAML in {path.name}: {str(exc).splitlines()[0]}") from exc
                return data if isinstance(data, dict) else {}
            meta: dict[str, Any] = {}
            for line in lines[1:i]:
                if line.strip() and not line.startswith((" ", "\t", "-", "#")) and ":" in line:
                    k, v = line.split(":", 1)
                    k = k.strip()
                    if k in meta:
                        raise DuplicateKeyError(f"duplicate YAML key {k!r}")
                    v = v.strip()
                    if len(v) >= 2 and ((v[0] == '"' and v[-1] == '"') or (v[0] == "'" and v[-1] == "'")):
                        meta[k] = v[1:-1]
                    elif v == "true":
                        meta[k] = True
                    elif v == "false":
                        meta[k] = False
                    elif re.fullmatch(r"[+-]?(?:\d+\.\d*|\.\d+)", v):
                        meta[k] = float(v)
                    else:
                        meta[k] = v
            return meta
    raise ValueError(f"unclosed frontmatter in {path}")


def main() -> int:
    errors: list[str] = []
    for p in sorted(REPO_ROOT.rglob("*")):
        if ".git" in p.parts or not p.is_file():
            continue
        if p.suffix.lower() in TEXT_EXTS or p.name in TEXT_NAMES:
            if b"\r\n" in p.read_bytes():
                errors.append(f"CRLF detected: {p.relative_to(REPO_ROOT).as_posix()}")

    mf = json.loads((REPO_ROOT / "manifest.json").read_text(encoding="utf-8"))
    ver = mf["canon"]["version"]
    release_date = mf["canon"]["date_released"]
    allowed_types = set(mf["okf"]["concept_types"])

    try:
        idx_meta = parse_fm(DOCS_DIR / "index.md")
    except (ValueError, DuplicateKeyError) as exc:
        errors.append(str(exc))
        idx_meta = {}
    if idx_meta.get("okf_version") != "0.3" or not isinstance(idx_meta.get("okf_version"), str):
        errors.append(f"docs/index.md okf_version must be quoted string '0.3', found {idx_meta.get('okf_version')!r}")
    if idx_meta.get("x-cd-canon-version") != ver:
        errors.append("docs/index.md x-cd-canon-version mismatch")
    if not (DOCS_DIR / "log.md").is_file() or (DOCS_DIR / "log.md").read_text(encoding="utf-8").startswith("---\n"):
        errors.append("docs/log.md missing or contains frontmatter")

    type_counts: dict[str, int] = {t: 0 for t in allowed_types}

    reports = sorted(DOCS_DIR.glob("volume-*/ai-eng-*.md"))
    if len(reports) != mf["okf"]["canonical_report_count"]:
        errors.append(f"Expected {mf['okf']['canonical_report_count']} reports, found {len(reports)}")
    for r in reports:
        try:
            m = parse_fm(r)
        except (ValueError, DuplicateKeyError) as exc:
            errors.append(str(exc))
            continue
        t = m.get("type")
        if t not in allowed_types:
            errors.append(f"{r.relative_to(REPO_ROOT).as_posix()} invalid type {t!r}")
        else:
            type_counts[t] += 1
        if m.get("x-cd-canon-version") != ver:
            errors.append(f"{r.relative_to(REPO_ROOT).as_posix()} version mismatch")

    validated_companions = 0
    for c_name in COMPANION_FILES:
        cp = DOCS_DIR / c_name
        if not cp.is_file():
            errors.append(f"Missing companion guide: docs/{c_name}")
            continue
        try:
            cm = parse_fm(cp)
        except (ValueError, DuplicateKeyError) as exc:
            errors.append(str(exc))
            continue
        if not cm:
            errors.append(f"docs/{c_name} missing OKF frontmatter")
            continue
        ct = cm.get("type")
        if ct not in allowed_types:
            errors.append(f"docs/{c_name} invalid type {ct!r}")
        else:
            type_counts[ct] += 1
        if cm.get("x-cd-canon-version") != ver:
            errors.append(f"docs/{c_name} version mismatch")
        if cm.get("x-cd-companion") is not True:
            errors.append(f"docs/{c_name} missing x-cd-companion: true")
        validated_companions += 1

    total_concepts = len(reports) + validated_companions
    if total_concepts != mf["okf"]["concept_count"]:
        errors.append(f"Total OKF concepts {total_concepts} != manifest.json {mf['okf']['concept_count']}")
    if type_counts.get("Reference", 0) != mf["okf"]["reference_count"]:
        errors.append(f"Reference count {type_counts.get('Reference', 0)} != manifest.json {mf['okf']['reference_count']}")
    if type_counts.get("Playbook", 0) != mf["okf"]["playbook_count"]:
        errors.append(f"Playbook count {type_counts.get('Playbook', 0)} != manifest.json {mf['okf']['playbook_count']}")

    root_cff_bytes = (REPO_ROOT / "CITATION.cff").read_bytes()
    docs_cff_bytes = (DOCS_DIR / "CITATION.cff").read_bytes()
    if root_cff_bytes != docs_cff_bytes:
        errors.append("CITATION.cff and docs/CITATION.cff differ")
    cff_txt = root_cff_bytes.decode("utf-8")
    if f'version: "{ver}"' not in cff_txt:
        errors.append(f"CITATION.cff missing version: {ver!r}")
    if f'date-released: "{release_date}"' not in cff_txt:
        errors.append(f"CITATION.cff missing date-released: {release_date!r}")

    if errors:
        print(f"OKF VERIFICATION FAILED ({len(errors)} error(s)):")
        for e in errors:
            print(f"  - {e}")
        return 1
    print(
        f"OKF VERIFICATION PASSED: {len(reports)} canonical reports + {validated_companions} companions "
        f"({type_counts.get('Reference', 0)} Reference / {type_counts.get('Playbook', 0)} Playbook), "
        f"okf_version=0.3, v{ver} ({release_date}), 0 CRLF."
    )
    return 0


if __name__ == "__main__":
    sys.exit(main())
