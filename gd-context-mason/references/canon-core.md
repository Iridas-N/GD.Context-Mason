# canon-core

The cross-file contract for the three project-source files (context_organization,
context_project, working_style). This is the single place that states *how the three
files relate*: the language rule, the in-file frontmatter, the file classification, the
filing order, the three exclusion rules, the rule that a file describes the current reality
only, and the header, mount, and naming contract for profile files.

This file is a **ruler**: it is read, never executed. It holds no procedure. Every
authoring capability and the review load it alongside the relevant structure guideline
and apply it. Nothing here is restated in a structure guideline — this is the one source.

## Contents
- 1. Language
- 2. Frontmatter (in the file)
- 3. File classification (library knowledge)
- 4. Filing order (decision procedure)
- 5. Three exclusion rules
- 6. Current reality only
- 7. Profile files (header, mount, and naming)

---

## 1. Language

The skill separates three language concerns:

- **Skill files** (`agents/`, `references/`) are written in **English throughout** — every
  rule, example, structure label, and field name. The one exception is the project
  instruction in `project-storage.md`: a verbatim product, given there in German and
  English. The English labels shown in the
  structure guidelines (for example `## Project Information`, `### Objective`,
  `last_updated`) are the **canonical, language-neutral definition** of the structure. They
  are not the literal text of any output file.
- **Profile files** (`profiles-org/`, `profiles-persona/`, `profiles-working-rules/`) may be
  written in **any single language**, but each file must be **internally consistent** — no
  language mixing within one file. Different profiles may use different languages. The one
  exception is the library header (see 7. Profile files): its keys are canonical English,
  whatever the language of the profile. Its values are codes, except `title` and
  `description`, whose values are text in the profile's own language. A rule about texts
  in another language, with its examples in that language, is not a mix: the Swiss
  spelling elements in an English library state a rule for German texts.
- **Output files** (the produced context files) are written in the **output language** and
  that language is applied **consistently across the whole file**: chapter labels, the
  frontmatter key, and prose. The canonical English labels are translated into the output
  language at authoring time (for example `Project Information` → `Projektinformationen`,
  `last_updated` → `letzte_aktualisierung`). Names, fixed terms the user decided to keep,
  and a rule about texts in another language with its examples are not a mix.

**Language precedence.** The output language is established **first** — once, before any
profile is offered — and every profile follows it; a profile never sets the output
language. A profile whose header `language` matches the output language is offered as it
is, and what is mounted or adopted from it keeps its wording verbatim.

A profile in another language is never mounted or adopted as it is. It can be
**translated** into the output language, and only on the user's choice: an organisation
profile per `agents/create-organization-agent.md` → Translate a profile, a persona per
`agents/persona-agent.md`, elements per `agents/create-style-agent.md`. The translation is
shown and approved before it is written, it goes into the user's file, and the profile
in the store stays unchanged; a translation reaches the skill only through a new package
the user chooses (per `skill-package.md`). A rule that applies to texts in one language keeps applying
to that language after the translation. A file that holds translated content is a file in
the output language like any other; that it was translated is not a finding.

When a prior output file is the basis of the work (for example an
uploaded working_style, or a single-file run inside an existing set), its language is the
basis for the output language, confirmed with the user — unless the request names a
language, which then takes precedence (see `SKILL.md` → Partial runs). A review or repair
of an existing file is the exception: the file's own language is the yardstick, taken
without a question (see `SKILL.md` → Review and repair requests). A refresh is the
other exception: the refresh rule sets the target language without asking for it again,
in the same or another language; a mixed-language warning may still apply (see `SKILL.md` → Refresh).

A file's language is read from its chapter labels. If its frontmatter key is in another
language, the labels decide; the key is a hard finding and is repaired to match the labels.
The frontmatter key and the chapter labels are structure, not content: repairing them is
not a translation and does not raise `last_updated`. Existing content of a user's file
(prose, entries, table rows) is never translated to resolve a language mismatch; a file in
the wrong language is rebuilt (see `SKILL.md` → Refresh).

✅ Correct: output language German → the German personas (for example
`management-consultant-de.md`) are offered as they are, not `management-consultant-en.md`.
✅ Correct: output language French, personas exist in German and English → the skill
offers to translate one of them, or to develop an own one; the user chooses.
❌ Wrong: choosing `management-consultant-en.md` and producing the working_style in English
because of it; mounting the English persona into a German file; or translating a profile
the user has not chosen.

---

## 2. Frontmatter (in the file)

Exactly one field lives in a project-source file:

| Canonical field | Meaning | Value |
|---|---|---|
| `last_updated` | date of the last real content change | ISO date `YYYY-MM-DD` |

In an output file the key appears in the output language (for example
`letzte_aktualisierung` for a German file). Rationale: this field travels as the anchor for
a freshness check (is there a newer version of this file elsewhere?). No other metadata
belongs in the file. Reach, clone behaviour, and project nature are **not** frontmatter —
see below and the structure guidelines.

---

## 3. File classification (library knowledge, not file fields)

Reach and clone behaviour are properties the skill looks up here, by file type. They are
never stamped into the user's file: the context-reading AI does not need them, and they
are derivable from which file it is.

| File | reach | clone behaviour |
|---|---|---|
| context_organization | team | **identical** — a profile is copied unchanged by default (its library header fields stay behind); only on the user's request are single entries adapted in the project's file, with all chapters and their order kept |
| context_project | mixed | **adapt** — re-adapted as a whole |
| working_style | person | **hybrid** — part travels, part re-fitted (see rule below) |

**The hybrid rule for working_style.** On a clone across an organisation boundary:

- Static parts travel unchanged: mounted categories with their elements, a catalogue
  persona, free text.
- A self-built persona is re-fitted only if the user chooses.

What is a mounted category and what is free text is determined by **comparison against the
libraries**, not by any mark inside the file. A mounted category is recognised as
`section-blocks.md` → Recognising a mounted category defines; its items are then compared
with the libraries. A file in the former structure (per `section-blocks.md` → Former
headings) travels as it is.

---

## 4. Filing order (decision procedure)

Where does a new piece of information belong? Test in this fixed order; first match wins:

1. **organization** — an organisation-wide fact, not actively maintained in this project?
2. **project** — project- or person-specific, actively used here?
3. **working_style** — about how the AI behaves or formats its output?

The same order is the cross-file review check. Information in the wrong file — for example
a project-scope paragraph sitting in the Person chapter — is a hard finding.

---

## 5. Three exclusion rules

A project-source file is deliberately lean. Exclude by these rules:

- **Stable vs. dynamic.** Dynamic data does not belong in the file. It goes into the
  designated tool, and the file carries only a link. Reachability counts: a link only a
  human can open is not offloading.
- **Brevity.** Whatever can be omitted without causing an error is omitted.
- **Size / offloading.** Large, topic-independent reference material is offloaded (the
  clean resolution is a separate, always-loaded skill), not pasted into the file.

---

## 6. Current reality only

A context file describes what applies today. Every AI in the project reads it as fact, so
it carries no reference to a gap, to an open finding, or to a future state.

- **No references to gaps or the future.** Phrases such as "to follow", "not available
  yet", or "will be added" do not enter a file. A project's objective is not such a
  reference: it applies today.
- **Mandatory headings and tables always stay,** also when they have no content. Below an
  empty heading there is an empty line and nothing else; an empty table keeps its header
  row and one empty row. No note stands in for the content. An empty section is not a
  finding.
- **What is open is named only in the chat,** once, when the file is finished.
- **Review findings are named only in the chat.** Nothing about a finding is written into
  a file. A finding whose repair the user declines, or that is still open after the third
  repair round, is not offered again in the same run; the next review names it again. The
  same applies to a mix of languages the user has agreed to.
- **No markers.** The skill writes no ⏳, ⚠️, or 🔄 into a file, and no other sign that
  carries a state from one review to the next. It keeps no state of its own.

```
### Templates

| Label | Link |
|---|---|
| | |
```

**Markers in existing files.** Earlier versions of the skill wrote ⏳, ⚠️, and 🔄 with a
note into the files. In an existing file, such a line is a reference to a gap: the review
reports it, and the repair step removes it after the user's approval. Removing it is not a
content change and does not raise the freshness field.

✅ Correct: "The project file is stored. Still empty: Templates."
❌ Wrong: `⏳ Link to follow` in a file; a project file without `### Templates` because the
user has no templates; or `⚠️ Governance belongs under Project Information` in a file.

---

## 7. Profile files (header, mount, and naming)

Every profile file in `profiles-org/`, `profiles-persona/`, and `profiles-working-rules/`
(every file there except a store's `README.md`) carries a **library header** and follows
the **naming contract**. Both are library knowledge: they let the skill find, filter, and
check a profile without reading its content. There are three kinds of profile: an
organisation profile, a persona, and a library of rules and methods (see
`section-blocks.md`).

**Library header.** A YAML frontmatter block at the very top of the profile file. Which
fields are mandatory depends on the kind of profile:

| Field | Meaning | Value | Present in |
|---|---|---|---|
| `language` | language of the profile's content | ISO 639-1 code, for example `de`, `en` | every profile (mandatory) |
| `class` | reach of the profile (see 3. File classification) | `universal` for a persona, `org-specific` for an organisation profile | every persona and organisation profile (mandatory); never a library |
| `title` | the profile's name, shown for selection; for a library the name of its category, plus the owner code for a personal library | text in the profile's language | every library and persona (mandatory) |
| `description` | one or two sentences saying what the library holds, shown for selection | text in the profile's language | every library (mandatory) |
| `private` | the profile is its publisher's own and is removed before the skill is published; on a library it also marks the personal library | `true` — the only valid value | every personal library (mandatory); otherwise optional: only a profile that is private |
| `example` | the organisation profile is an example that shows what a profile looks like; it is never adopted | `true` — the only valid value | optional: only an example organisation profile |

An organisation profile carries neither `title` nor `description`: it is adopted with its whole
body, with its own `# Context: Organization` heading in its body.

✅ Correct: `quality-en.md` carries `language: en`, `title: "Quality"`, and a `description`;
its body begins with the first element. `methods-jdoe-en.md` carries the same fields plus
`private: true`, with `title: "Methods JDOE"`.
❌ Wrong: a library or persona body that opens with an H1 title or with the description
sentence; a persona header with a `description` field; a library header with `class`.

**Optional fields.** `private` and `example` are present only where they apply, and their
only valid value is the YAML boolean `true`. A profile without the field is not private, or
not an example; the missing field is no defect and is not mentioned. Any other value —
`false`, `yes`, `no` — is a defect in the store.

`private` marks what a publication step removes, which is why it concerns the publisher of
the skill and not the users' own profiles. A private profile is offered like any other; the
elements of a personal library are named as personal in the selection. The skill sets
`private: true` only when the user explicitly asks for it; it never suggests the field and
never asks about it. The one exception is the translation of a personal profile, which
stays personal like its original.

`example` does have an effect at runtime: an example profile is never offered for adoption
or translation and never adopted, in whole or in part, and it does not count as an
available profile when the profile languages are named (see
`agents/create-organization-agent.md` → Choose the path). A profile the skill creates for a
user never carries `example`.

✅ Correct: the elements of `language-and-writing-jdoe-de.md` are shown to the user with
the other German elements of Language and Writing, named as personal. A new organisation
profile gets `language` and `class` in its library header, nothing else. "Mark this profile
as private." → the header gets `private: true`.
❌ Wrong: hiding personal elements from the selection; treating an owner code in a filename as
the private flag when the header says otherwise; writing `private: false` into a new profile;
asking "Should this profile be private?"; or offering a profile with `example: true` for
adoption.

The header is **authoritative**. The filename complements it and never overrides it; if
the two disagree, the header wins and the mismatch is a defect in the store.

An organisation profile's frontmatter also holds the output file's freshness field
(`last_updated`, in the profile's language). That field belongs to the output file; the
library fields do not. On adoption the field keeps the profile's date, because the content
has not changed. Once single entries are adapted in the project's file on the user's
request, or the profile is translated, the field there gets the current date; the profile
in the store keeps its own.

**Header never travels.** Library header fields never enter an output file — not when
elements or a persona are mounted into working_style, and not when an organisation profile
is adopted as context_organization. What travels is the profile's content; the output
file's frontmatter holds only the freshness field (see 2. Frontmatter).

**What travels on mount (the meaning of "verbatim").** Content from a profile in the output
language travels verbatim: copied unchanged, never edited on mount. An adopted organisation
file may be adapted afterwards in the project, on the user's request (see 3. File
classification); the profile itself never changes. From a library, the elements the user
chose travel, each whole and unchanged; choosing leaves out elements, it never rewords,
merges, or adds one. The body of a library or persona carries no heading; where the output
file needs one, it is generated at the level the skeleton requires:

| Profile | What travels | Heading in the output file |
|---|---|---|
| Library | the elements the user chose, each verbatim: those of the general library first, then those of a personal library, each group in library order | one per category: `### <category>` under Behaviour or Format, from the `title` of the general library, never with an owner code |
| Persona | its body — role sentence and bullets | none: the body sits directly under `## Persona`; `title` stays behind |
| Organisation profile | its whole body, including its `# Context: Organization` heading | its own, unchanged |

The category name is the only header value that reaches an output file, and only as the
generated heading of a mounted category. `description` never travels.

**A translation is not a mount.** Content translated from a profile in another language
(see 1. Language → Language precedence) is new text in the user's file: it is shown and
approved before it is written, and "verbatim" does not apply to it. The form does apply: a
translated persona has the persona form, translated elements stand under their category
heading, and a translated organisation file follows the skeleton.

✅ Correct: choosing the first four elements of `quality-de.md` writes `### Qualität`
followed by these elements; `language: de` and the description sentence stay behind.
Choosing only SHAPE writes `### Methoden` followed by the SHAPE element, unchanged.
❌ Wrong: a working_style whose text contains `language: de`, a second H1, a description
sentence, or a persona heading such as "Persona: Chief of Staff"; a mounted element that
was reworded; a persona mounted with only some of its bullets; `### Methoden JDOE` as a
heading; or a context_organization whose frontmatter carries `language` next to
`letzte_aktualisierung`.

**Naming contract.** Profile filenames are binding:

| Profile | Store | Filename |
|---|---|---|
| General library | `profiles-working-rules/` | `<category>-<lang>.md` |
| Personal library | `profiles-working-rules/` | `<category>-<owner>-<lang>.md` |
| Persona | `profiles-persona/` | `<persona>-<lang>.md` |
| Organisation profile | `profiles-org/` | `<org-profile>-<lang>.md` |
| Personal persona or organisation profile | its kind's store | the kind's name with `-<owner>` directly before `-<lang>`, e.g. `<org-profile>-<owner>-<lang>.md` |

- `<lang>` is the same code as the header `language`; it is always the last segment.
- `<owner>` is the short code of the person a profile belongs to (for example `jdoe`) —
  their own convention, persona, or organisation — regardless of any name or pseudonym the
  content itself uses; a pseudonym never replaces the code. An organisation profile may carry
  the code when it describes the person's own organisation or area; a profile the skill
  creates for a user gets one only on the user's explicit request. It is the same for every
  profile of that person and sits immediately before `<lang>`, in every kind of profile. In
  the title of a personal library it appears in capitals. Whether a profile is private is
  decided by the header field `private`, never by the filename; a personal library carries
  both.
- `<category>`, `<persona>`, and `<org-profile>` are English, lowercase, and hyphenated.
- Language versions of one profile share the stem and differ only in `<lang>`, so a missing
  counterpart is visible in the store. A translated profile keeps the filename of its
  original; only `<lang>` changes.

✅ Correct: `language-and-writing-de.md`, `language-and-writing-jdoe-en.md`,
`chief-of-staff-de.md`, `acme-consulting-de.md`, `acme-consulting-jdoe-de.md`.
❌ Wrong: `methods.md` (no language), `jdoe-methods-de.md` and `acme-jdoe-consulting-de.md`
(owner in the wrong position), `acme-nightowl-consulting-de.md` (a pseudonym in place of the
owner code), `Chief-of-Staff_DE.md` (case and separator), `block-research-de.md` (a file
per rule instead of a library per category).
