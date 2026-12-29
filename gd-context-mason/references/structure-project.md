# structure-project

The canonical chapter skeleton of `context_project.md` — chapters, order, heading levels,
intro sentences, and the two zones — so every project file is built and checked the same
way.

Ruler: read, never executed. References `canon-core.md` for the language rule, frontmatter,
filing order, the current-reality rule, and classification — does not restate them. All labels below are the
**canonical English names**; in an output file they appear in the output language, applied
consistently (see `canon-core.md` → Language). Two drift patterns seen in practice are
turned into hard-check cases (1 and 2).

## Contents
- Canonical skeleton
- Two zones
- Empty sections, sources, and templates
- Travels vs. new
- Hard-check cases

---

## Canonical skeleton

```
---
last_updated: YYYY-MM-DD
---

# Context: Project
[fixed intro sentence]

## Person
[fixed intro sentence]
| Name | Role | Handle |
### Responsibilities

## Project Information
### Project Type
### Scope
### Objective
### Governance

## Resources
[fixed intro sentence]
### Project-Specific Sources
| Label | Link |
### Templates
| Label | Link |
```

**Fixed intro sentences (canonical):**

| Under | Sentence |
|---|---|
| `# Context: Project` | *This file holds my role in this project and the facts of the project; the organisation context applies in addition.* |
| `## Person` | *This chapter names me and my standing responsibilities.* |
| `## Resources` | *The sources and templates this project works with; dynamic data stays in the linked tools.* |

In an output file they appear in the output language: word for word in English, as a
faithful translation in any other language (see hard-check 6). Their wording is fixed and
is not changed on request. The author shows each sentence to the user before it is stored
(see `agents/create-project-agent.md` → One section per message).

`## Project Information` has **no** intro sentence — this is canonical and deliberate; it
goes straight to `### Project Type`. The subsection order frames, then bounds, then aims:
**Project Type** (the project's nature — development project, social-media project, …) →
**Scope** → **Objective** → **Governance**.

Governance is `###` under Project Information — never `##` at top level.

---

## Two zones

**Fixed skeleton (hard-checkable):** the chapter set and order (Person → Project
Information → Resources); the heading levels exactly as above (Governance = `###`); the
three fixed intro sentences (Context: Project, Person, Resources — present, and
matching the canonical sentences above); the two tables with
their columns; the presence of the Project Information subsections; the single-field
frontmatter.

**Free interior (not checkable):** the prose of Project Type, Scope, Objective, Governance,
and Responsibilities; the resource rows themselves.

---

## Empty sections, sources, and templates

Every heading and table of the skeleton is mandatory and always stays in the file, also
when it has no content (per `canon-core.md` → 6. Current reality only): an empty section is
its heading followed by an empty line; an empty table keeps its header row and one empty
row. No note stands in for the content, and an empty section is not a finding.

```
### Templates

| Label | Link |
|---|---|
| | |
```

**A source or template needs a link or a reference.** A row under Project-Specific Sources
or Templates is recorded only with a link, or with a reference by which the source can be
found, for example the name of a skill, a tool, or a project file. An entry without either
is not recorded; the author says so in the chat.

✅ Correct: `| Style checker | skill style-checker |`; `| Backlog | https://example.org/backlog |`.
❌ Wrong: `| Backlog | link to follow |`; or a project file without `### Templates`.

---

## Travels vs. new

For cloning and for F1's derive-vs-ask decision:

- **Travels unchanged:** the Person table row, `### Responsibilities` (standing
  responsibilities), the fixed intro sentences, the base structure of Governance, the
  Templates table.
- **New per project:** Project Type, Scope, Objective, project-specific Governance
  additions, Project-Specific Sources rows.

---

## Hard-check cases

1. Governance is `###` under Project Information — not `##` at top level.
2. No project-specific scope content sits in `### Responsibilities` — Responsibilities
   carries standing responsibilities only; project scope belongs under `### Scope`.
3. The Project Information subsections are present and ordered Project Type → Scope →
   Objective → Governance.
4. The file is language-consistent throughout (per `canon-core.md` → Language).
5. Only what the derivation contract adopts is written in from the organisation file (per
   `structure-organization.md` → Derivation contract): no Language or Tools chapter; no
   copy of the organisation's Language rules, Handle Rules, terminology tables, or Tools
   table. A row under Project-Specific Sources for a tool the project uses, with its
   project link, is adopted and permitted.
6. The three fixed intro sentences are present in their places and match the canonical
   sentences: word for word in English; in another language a translation that states the
   same and adds or leaves out nothing.
7. Every heading and table of the skeleton is present, also when empty. An empty section
   or table is not a violation.
8. Every row under Project-Specific Sources and Templates carries a link or a reference.
9. The file carries no reference to a gap or to a future state, and no marker (per
   `canon-core.md` → 6. Current reality only). The objective is not such a reference.
