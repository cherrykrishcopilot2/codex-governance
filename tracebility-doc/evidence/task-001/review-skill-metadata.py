"""Check the restricted YAML forms actually used by the two updated skills.

This is not a general YAML parser or a claim that quick_validate.py passed.
The bundled validator could not import PyYAML. No dependency is installed.
"""

import json
import re
import sys
from datetime import datetime, timezone
from pathlib import Path

EVIDENCE = Path(__file__).resolve().parent
SKILLS = Path("C:/Users/CharanSaiM/.codex/skills")
results = []


def plain_scalar(value):
    # YAML plain scalars cannot start with these indicators. A colon-space
    # pair starts a mapping value; a space-hash pair starts a comment.
    assert value and value[0] not in "-?:,[]{}#&*!|>'\"%@`", value
    assert not re.search(r":\s|\s#|[\x00-\x1f]", value), value
    assert value.lower() not in {"true", "false", "null", "~"}, value
    return value


for name in ("task-tracebility-doc", "asd-ste100-numbered-mermaid"):
    path = SKILLS / name / "SKILL.md"
    text = path.read_text(encoding="utf-8")
    try:
        match = re.match(r"\A---\n(.*?)\n---\n", text, re.S)
        assert match, "Missing or malformed frontmatter fence"
        fields = {}
        for line in match.group(1).splitlines():
            key, separator, value = line.partition(": ")
            assert separator and key not in fields, "Invalid or duplicate field"
            fields[key] = plain_scalar(value)
        assert set(fields) == {"name", "description"}, fields.keys()
        assert fields["name"] == name, "Folder and skill name differ"
        assert re.fullmatch(r"[a-z0-9]+(?:-[a-z0-9]+)*", name)
        assert len(name) <= 64
        assert len(fields["description"]) <= 1024
        assert "<" not in fields["description"] and ">" not in fields["description"]
        assert not re.search(r"(?m)^\s*\[TODO:.*\]\s*$", text)
        results.append({"path": str(path), "passed": True,
                        "scope": "Two-string plain YAML mapping, names, description, scaffold check"})
    except AssertionError as error:
        results.append({"path": str(path), "passed": False, "error": str(error)})

ui_path = SKILLS / "asd-ste100-numbered-mermaid" / "agents" / "openai.yaml"
try:
    # The current UI file uses only section mappings, JSON-compatible quoted
    # strings and one boolean. Reject other forms rather than claiming to parse them.
    sections = {}
    section = None
    for line in ui_path.read_text(encoding="utf-8").splitlines():
        if not line.strip():
            continue
        if re.fullmatch(r"[a-z_]+:", line):
            section = line[:-1]
            assert section not in sections
            sections[section] = {}
            continue
        match = re.fullmatch(r"  ([a-z_]+): (.+)", line)
        assert match and section, "Unsupported UI YAML form"
        key, scalar = match.groups()
        assert key not in sections[section], "Duplicate UI key"
        sections[section][key] = json.loads(scalar)
    assert set(sections) == {"interface", "policy"}
    interface = sections["interface"]
    assert all(isinstance(value, str) for value in interface.values())
    assert 25 <= len(interface["short_description"]) <= 64
    assert "$asd-ste100-numbered-mermaid" in interface["default_prompt"]
    assert sections["policy"]["allow_implicit_invocation"] is True
    results.append({"path": str(ui_path), "passed": True,
                    "scope": "Restricted UI YAML mappings/scalars and preserved invocation policy"})
except (AssertionError, json.JSONDecodeError) as error:
    results.append({"path": str(ui_path), "passed": False, "error": str(error)})

report = {
    "recordedUtc": datetime.now(timezone.utc).isoformat(),
    "status": "PASS" if all(result["passed"] for result in results) else "FAIL",
    "method": "Python standard library; restricted syntax checks for these exact metadata forms",
    "bundledValidator": {
        "status": "BLOCKED",
        "command": "quick_validate.py for each updated skill using bundled Python",
        "observedExitCodes": [1, 1],
        "observedError": "ModuleNotFoundError: No module named 'yaml'",
        "dependencyInstalled": False,
    },
    "checks": results,
    "limits": ["Not a general YAML parser", "Not a fresh-session behavioral evaluation"],
}
destination = EVIDENCE / "skill-metadata-review.json"
assert not destination.exists(), "Do not overwrite an earlier validation report"
destination.write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")
print(json.dumps({"status": report["status"], "checks": len(results),
                  "bundledValidator": "BLOCKED: missing PyYAML", "report": str(destination)}))
sys.exit(0 if report["status"] == "PASS" else 1)
