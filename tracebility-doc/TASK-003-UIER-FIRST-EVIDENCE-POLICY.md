# TASK: 003 - Adopt UIER-first evidence handling

## Understanding

Date/timezone: 17 October 2026, Asia/Calcutta. Predecessor: [Task002](TASK-002-INSTALL-MANDATORY-MODEL-SELECTION-GATE.md).

The user approved a minimal global policy update. Each approved engineering task keeps one concise UIER record as its primary narrative. External attachments stay at their original location by default. Required original evidence remains independently retained and linked. Scope: the existing global `AGENTS.md` and traceability `SKILL.md` may change; the pilot `arc-runner-image-poc` worktree `AGENTS.md` is read-only. Preserve Phase 0, configuration, security gates, historical records and evidence. No commit, push, deployment, tool installation or application-repository write is authorized.

## Implementation

- Added one external-attachments section to `C:/Users/CharanSaiM/.codex/AGENTS.md`. It bars automatic copies into Git, requires approval before adding attachments or large evidence, preserves history, and directs required originals to their existing durable location or an approved external evidence store. It requires accurate UIER provenance without invented IDs or hashes.
- Updated the existing `C:/Users/CharanSaiM/.codex/skills/task-tracebility-doc/SKILL.md`. It now gives the read, retention and citation procedure, uses the exact Understanding, Implementation, Execution and Results headings, and no longer directs extensive logs and scanner output into the task evidence area by default.
- Read only the pilot worktree `AGENTS.md`. Its opening rule says to store all work artifacts, including evidence, inside the repository. That wording can conflict with the new default for externally supplied attachments. The global section clarifies that a repository artifact-location rule does not authorize automatic copying. The pilot file still needs a separate approved edit to remove the local ambiguity.
- Added this UIER record and updated the existing task index. No duplicate instruction file or pilot task record was created.

## Execution

Observed: listed the four relevant file sizes before reading contents. Read the global file, traceability skill, pilot `AGENTS.md`, governance index and Task002. The first read-only `git --no-optional-locks -C <pilot worktree> rev-parse --show-toplevel` failed with sandbox `Permission denied`; the approved escalated retry returned the named pilot worktree. No source code or other repository was inspected.

Applied two scoped patches to the global file and existing skill. Verified with `Get-Content -Raw` and `Get-FileHash -Algorithm SHA256`. The global file, after removing the new evidence section, exactly matches its pre-edit text. Its Phase 0 text is unchanged. The skill diff contains only the new evidence procedure and targeted UIER wording. The skill has all four UIER headings and no longer requires extensive output in the task evidence area.

| File | Before SHA-256 | After SHA-256 | Result |
|---|---|---|---|
| Global `AGENTS.md` | `11C91A69C695E7C182DC8A2814C77F185B76220883AD7CCD1C86181EC5AFB328` | `31F0CA2A65B26A6049BE5359108B6C4A5E3DA458885243BE91B966100187EB06` | Intended policy addition |
| Traceability `SKILL.md` | `12FFBB22E8344925D8D3714C87C7A76D9CFD2321252833241ABA20BAF24EA934` | `1DA1394D58F0F61EB640E29E7EEE8BF4F8BEE93077B3B9B0A6999E4478A95CC2` | Intended procedure changes |
| Global `config.toml` | `D22449BFAF6B88CB6033A366CCA98FC0431E0F83468836C07A787A47CD08FA03` | Same | Unchanged |
| Pilot `AGENTS.md` | `33267FAB9AD4ECC404519FFC23A253F9198A1D8C8659446EA0C4FD7CCC5CBD66` | Same | Unchanged |

No engineering tests, fresh-session behavior test, model change, commit or push occurred. Historical files were not targeted by any write. The static checks establish file content, not future agent behavior or external-store retention compliance.

## Results

Status: Complete for the authorized global update. UIER remains mandatory for approved engineering tasks. The global policy now prevents automatic Git copies of user attachments, keeps original evidence available through stable references where possible, and preserves the Phase 0 gate. No commit or workflow run ID exists for this task.

Remaining risk: the pilot's unchanged local artifact-location rule can still be read too broadly. Future repository work should align that file only with separate change approval. No approved external evidence store was designated in this task; do not invent a durable link or claim audit compliance for a source without one.

Next task: Not assigned.
