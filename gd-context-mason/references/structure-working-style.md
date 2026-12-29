# structure-working-style

The canonical chapter skeleton of `working_style.md` — the person-scoped hybrid file along
the Persona / Behaviour / Format triad — and its composition model.

Ruler: read, never executed. References `canon-core.md`, `persona-framework.md`, and
`section-blocks.md` — does not restate them. All labels below are the **canonical English
names**; in an output file they appear in the output language, applied consistently (see
`canon-core.md` → Language). Decision: the three chapters are fixed; the sub-sections are
free.

## Contents
- Canonical skeleton
- Composition model
- Two zones
- Clone behaviour
- Hard-check cases

---

## Canonical skeleton

```
---
last_updated: YYYY-MM-DD
---

# Working Style
[fixed intro sentence]

## Persona          ← persona body supplied by F3, no heading of its own
## Behaviour        [free sub-sections; may host mounted categories as ### <category>]
## Format           [free sub-sections; may host mounted categories as ### <category>]
```

Three chapters, fixed: Persona → Behaviour → Format, each at `##`. `# Working Style` is
the file's only H1.

**Fixed intro sentence (canonical):** *This file defines how the AI works with me: its
persona, its behaviour, and the format of its output.* In an output file it appears in the
output language: word for word in English, as a faithful translation in any other
language (see hard-check 8). Its wording is fixed and is not changed on request. It is
shown to the user before it is stored (see `agents/create-style-agent.md` → Steps and
stops).

Sub-section names shown here are illustrative; the interior of Behaviour and Format is
free.

---

## Composition model (three origins in the interior)

- **Persona chapter** — supplied by F3 (from `persona-framework.md` + `profiles-persona/`):
  the persona body (role sentence and bullets) directly under `## Persona`, without a
  persona title. A catalogue persona travels 1:1 on clone; a self-built persona is re-fitted
  only by user choice.
- **Mounted categories** (in Behaviour / Format) — the elements the user chose from the
  libraries in `profiles-working-rules/` (per `section-blocks.md`). Each category stands
  once, as `### <category>` followed by its chosen elements: those of the general library
  first, then those of a personal library, each verbatim (per `canon-core.md` → What
  travels on mount). The heading never carries an owner code. A category without a chosen
  element is not in the file. The user decides whether a category goes under Behaviour or
  Format. Elements translated on the user's choice stand in the same form.
- **Free text** — the user's own rules, under headings of their own; travels as the
  person's own. A rule of the user's own never stands under a category heading.

The finished file reads as plain content: no class labels, no provenance stamps. Origin is
a build-time concern, resolved by the library, never surfaced to the reader.

---

## Two zones

**Fixed skeleton (hard-checkable):** the three chapters Persona / Behaviour / Format and
their order; the single H1; the fixed intro sentence (present, and matching the canonical
sentence above); the single-field frontmatter; the
form of mounted profiles (persona body without a heading, categories at `###` with their
elements in unchanged wording).

**Free interior (not checkable):** all sub-sections and their content.

---

## Clone behaviour (per canon-core's hybrid rule)

On a clone across an organisation boundary: static parts (mounted categories with their
elements, a catalogue persona, free text) travel unchanged; a self-built persona is
re-fitted only if the user chooses. What is a mounted category is identified by comparing
the file against the libraries. No in-file marks are needed or used.

**Files in the former structure.** A working style whose headings are those of
`section-blocks.md` → Former headings stays valid and is not changed without the user's
request.

---

## Hard-check cases

1. The three chapters are present, correctly ordered, and at `##`.
2. The frontmatter is the single freshness field — no scope/reuse fields.
3. No build-time metadata (class labels, provenance marks, library header fields) is
   present in the file — including a library's `description` sentence, an owner code in a
   category heading, and a persona's `title` as a heading. The one permitted header value
   is the category name as the generated `###` heading (see 7).
4. The file is language-consistent throughout (per `canon-core.md` → Language).
5. The persona and every mounted element are in the output language. Content translated
   on the user's choice is not a violation.
6. `# Working Style` is the only H1; no H1 sits inside a chapter.
7. Every mounted category sits at `###` under Behaviour or Format, stands once, and
   carries at least one element. Under its heading stand only elements of that category's
   libraries, in unchanged wording (per `section-blocks.md` → Recognising a mounted
   category). A reworded, merged, or added item under a category heading is a violation.
   Headings of the former structure (per `section-blocks.md` → Former headings) are not a
   violation.
8. The fixed intro sentence is present below `# Working Style` and matches the canonical
   sentence: word for word in English; in another language a translation that states the
   same and adds or leaves out nothing.
9. The file carries no reference to a gap or to a future state, and no marker (per
   `canon-core.md` → 6. Current reality only).
