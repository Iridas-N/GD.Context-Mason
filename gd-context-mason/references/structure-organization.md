# structure-organization

The canonical chapter skeleton of `context_organization.md`, plus the **derivation
contract** that tells the project author (F1) what it may derive from this file.

Ruler: read, never executed. References `canon-core.md` for the language rule, frontmatter,
filing order, the current-reality rule, and classification — does not restate them. All labels below are the
**canonical English names**; in an output file they appear in the output language, applied
consistently (see `canon-core.md` → Language).

## Contents
- Canonical skeleton
- Two zones
- Empty chapter
- Derivation contract (to F1)
- Hard-check cases

---

## Canonical skeleton

```
---
last_updated: YYYY-MM-DD
---

# Context: Organization
[one or more free leading paragraphs describing the organisation]

## Terminology
### Domain Terms
[optional #### sub-groups]
| Term | Use | Avoid |
### Technical Terms
| Term | Use | Avoid |
### Organisational Terms
| Term | Use | Avoid |
### Handle Rules

## Stakeholders
### [one sub-section per body/committee]
| Role | Name | Handle |   (a Company column may be added where relevant)

## Language

## Tools
| Tool | Use |

## Source Links
| Label | URL |
```

The file has a **variable org zone on top** (the leading description) and a **fixed
skeleton below** (Terminology → Stakeholders → Language → Tools → Source Links).

---

## Two zones

**Fixed skeleton (hard-checkable):** the chapter set and order (Terminology →
Stakeholders → Language → Tools → Source Links); the `# Context: Organization` heading;
the table columns of Terminology (Term | Use | Avoid), Stakeholders (Role | Name | Handle),
Tools (Tool | Use), and Source Links (Label | URL); the single-field frontmatter.

**Free interior (not checkable):** the leading org description(s); which committees exist
under Stakeholders; the actual terms, rows, and links; the content of Language.

---

## Empty chapter

All chapters and sub-chapters of the skeleton are mandatory and always stay in the file,
in order — also when there is nothing to write into one, for example because the user
skips it while the file is developed together. Per `canon-core.md` → 6. Current reality
only, an empty chapter consists of:

- its heading, followed by an empty line;
- where the skeleton gives it a table, the header row and one empty row.

It carries no note and no sign that something is missing.

```
## Tools

| Tool | Use |
|---|---|
| | |
```

An empty chapter is not a finding: the chapters, their order, and the table columns are
all there. What is still empty is named in the chat when the file is finished.

---

## Derivation contract (to F1)

This is the promise the organisation file makes to the project author. F1 uses this file
in two distinct ways. Organisation-wide facts stay in the organisation file (per
`canon-core.md` → 4. Filing order); only what the project file has a place for is written
into it.

**Adopted** — written into context_project, always as a proposal to confirm, never a
silent assertion:

| F1 adopts | From this file | Into context_project |
|---|---|---|
| Person (Name / Role / Handle) | the Stakeholders tables | the Person table |
| Governance base (which roles decide) | the Stakeholders committees | `### Governance` |
| Tools the project uses | the Tools table | one row each under Project-Specific Sources (Label \| Link), with the project's own link; the Tools table itself is not copied |

**Applied** — followed while writing context_project, never copied into it:

| F1 applies | From this file | How |
|---|---|---|
| Handle rules | the Handle Rules under Terminology | to form or check a handle |
| Terminology in force | the Terminology chapter | to choose the terms used in the project file |
| Language conventions | the Language chapter | spelling and the treatment of technical terms in the project file — only conventions written for the output language; conventions for another language are not applied |

**Organisation file in another language.** When the organisation file's language differs
from the output language, only language-neutral values are adopted: Name and Handle.
Role, the governance base, and tool labels are text in the organisation's language; F1
asks the user for them in the output language instead of copying or translating them.
Terminology and language conventions written for another language are not applied.

The Language chapter holds language conventions; it may also say in which language the
organisation publishes. It never sets the language of any output file: the output language is established at the start of the run (per
`canon-core.md` → Language precedence).

✅ Correct: the Language chapter prescribes Swiss spelling → the German project file is
written with "ss"; it gets no Language chapter of its own.
❌ Wrong: copying the Tools table into context_project; or writing the project file in
English because the Language chapter is written in English.

F1 asks the user only for what is neither adopted nor applied (per
`agents/create-project-agent.md` → Three-origin logic, "Asked"). The contract is what keeps
the project interview short.

---

## Hard-check cases

1. The fixed chapters are present and in order (Terminology → Stakeholders → Language →
   Tools → Source Links). An empty chapter (see Empty chapter) counts as present.
2. The mandatory table columns are present as specified above.
3. The frontmatter is the single freshness field — no other fields, including no library
   header field of an adopted organisation profile.
4. The file is language-consistent throughout (per `canon-core.md` → Language).
5. The file is in the output language. A profile is adopted unchanged only if its header
   language matches; a profile in another language enters the file only as a translation
   the user chose and approved (per `canon-core.md` → Language precedence). A translated
   file is checked like any other and is not a finding for being translated.
6. The file carries no reference to a gap or to a future state, and no marker (per
   `canon-core.md` → 6. Current reality only).
