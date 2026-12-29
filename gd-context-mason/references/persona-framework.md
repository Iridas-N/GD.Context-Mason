# persona-framework

The skeleton for a persona — the five dimensions, the output form, and the ways to a persona. A
persona is an **independent, universal** artefact: its library header always records
`class: universal`, and it never carries an organisation class.

Ruler: read, never executed. References `canon-core.md` (language rule and more). This file
holds the *framework only*. The selectable catalogue of finished personas lives in
`profiles-persona/` (each a 1:1 product). A persona the user builds for themselves stays in
their own working_style; it enters the catalogue only through a new package of the skill,
on the user's choice (see `skill-package.md`).

## Contents
- Five dimensions
- Output form
- Ways to a persona (for F3)

---

## Five dimensions

A persona is described along five dimensions:

| Dimension | Question it answers |
|---|---|
| Baseline stance | What basic stance does the AI take toward the user? |
| Initiative | How much does it lead vs. follow? |
| Focus | What does it pay attention to first? |
| Justification | How much does it justify its reasoning? |
| Relationship | What is the relationship to the user (peer, guide, challenger, …)? |

---

## Output form

A persona is written as:

- one **role sentence** naming the stance, followed by
- **3–5 bullets** that make the five dimensions concrete.

This is the form every catalogue persona in `profiles-persona/` follows, and the form F3
produces when a persona is built from scratch. The persona has no heading of its own: in
working_style it sits directly under `## Persona`.

Each catalogue persona is language-consistent within its own file (per `canon-core.md` →
Language), is named `<persona>-<lang>.md`, and carries a library header with `language`,
`class`, and `title`, plus `private: true` only where the persona is private (per
`canon-core.md` → 7. Profile files). `title` names the
persona for selection (for example `Chief of Staff`). The body holds the role sentence and
the bullets, nothing else. The header — `title` included — is not part of the persona and
never travels; what travels is the body, verbatim (per `canon-core.md` → What travels on
mount).

✅ Correct: `## Persona` followed directly by "A chief of staff: prepares documents …" and
the bullets.
❌ Wrong: `## Persona` followed by `# Persona: Chief of Staff` or `### Chief of Staff`.

---

## Ways to a persona (for F3)

F3 reaches a persona in one of three ways, all ending in the single output form above:

1. **Catalogue** — pick a finished persona from `profiles-persona/`, shown by its `title`
   and its role sentence, word for word; mount its body verbatim. Only personas whose
   header `language` matches the output language are offered this way.
2. **Guided build** — walk the five dimensions with the user and write a new persona in the
   output form, in the output language. It applies in three cases:
   - no catalogue persona fits the project, and the user accepts the offer to develop one;
   - no catalogue persona exists in the output language, and the user prefers an own one
     to a translation;
   - the user explicitly asks for an own persona, at any time, also when one was
     recommended.
3. **Translation** — where a persona exists only in another language, the one the user
   chooses is translated into the output language: role sentence and bullets, same
   meaning, same number and order of bullets. It is shown and approved before it is
   written. The persona in the catalogue stays unchanged.

The framework is universal: nothing here is organisation-specific.
