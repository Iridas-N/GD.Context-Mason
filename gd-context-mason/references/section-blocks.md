# section-blocks

The ruler for the reusable rules and methods of `working_style.md`: what a category, a
library, and an element are, how elements are mounted, and how a mounted category is
recognised. The finished libraries are products in `profiles-working-rules/`.

Ruler: read, never executed. References `canon-core.md` and `structure-working-style.md` —
does not restate them. All labels below are canonical English; a library is written in one
language, consistent within its file (per `canon-core.md` → Language).

## Contents
- Terms
- Library file
- Categories
- Mounting
- Recognising a mounted category
- Former headings
- Language and translation
- Adding an element or a category
- Hard-check cases

---

## Terms

| Term | Meaning |
|---|---|
| **Category** | a heading in the working style, for example "Methods" |
| **Library** | a file in `profiles-working-rules/` with the elements of one category in one language; it is general or personal |
| **Element** | a single rule or method; the user chooses elements, never whole libraries |

There are two kinds of library and no others: a **general** library, and a **personal**
library that holds one person's own conventions. A category has at most one general
library per language and may have personal ones.

✅ Correct: Swiss spelling is three elements of the general library of Language and Writing.
❌ Wrong: a "regional" library for Swiss spelling, or an "organisation" library.

---

## Library file

One library = one file, named and headed per `canon-core.md` → 7. Profile files:

- general: `<category>-<lang>.md`, header `language`, `title`, `description`;
- personal: `<category>-<owner>-<lang>.md`, the same header plus `private: true`.

`title` is the name of the category in the library's language; a personal library adds the
owner code in capitals ("Methods JDOE"). `description` says in one or two sentences what
the library holds. A library carries no `class`.

The body holds the elements only: no heading, no description sentence. An **element** is
one top-level bullet item (`- `) that opens with a bold label, together with its indented
continuation lines. Continuation lines may be paragraphs or a numbered list; they belong to
the element and are never split off.

✅ Correct: `methods-en.md` holds the element `- **Pyramid principle:** …`;
`methods-jdoe-en.md` holds `- **SHAPE:** …` with its continuation lines.
❌ Wrong: keeping only the Surface and Engage sentences of the SHAPE element; or a library
whose body opens with `# Methods`.

**Which libraries form a category.** The filename decides: all libraries that share the
`<category>` segment and the language belong to one category. The heading of the category
is the `title` of its general library; where only a personal library exists, it is that
library's `title` without the owner code.

---

## Categories

The skill ships six categories. Their order is the order of the selection, and each has a
place that is proposed when the user is asked where the categories go:

| # | Category | `<category>` | Proposed place |
|---|---|---|---|
| 1 | Collaboration | `collaboration` | Behaviour |
| 2 | Quality | `quality` | Behaviour |
| 3 | Methods | `methods` | Behaviour |
| 4 | Committee Documents | `committee-documents` | Format |
| 5 | Language and Writing | `language-and-writing` | Format |
| 6 | Tools | `tools` | Behaviour |

A category found in the store that is not in this table was added later (see Adding an
element or a category). Such categories follow the six, in alphabetical order of their
`<category>` segment, and have no proposed place.

---

## Mounting

Done by F2 (`agents/create-style-agent.md`), which holds the steps. The form is fixed:

- A category is mounted as `### <category>` under Behaviour or Format, followed by the
  elements the user chose. It stands as a whole in one place.
- The heading is the category name in the output language. It never carries an owner code,
  also when personal elements stand below it.
- Elements of the general library come first, then those of a personal library, each group
  in the order of its library.
- Every element is mounted **verbatim** (per `canon-core.md` → What travels on mount):
  nothing is reworded, merged, or added under the heading.
- A category without a chosen element is not mounted: no heading, no empty section.
- The library header never travels, and the library in the store is never changed.

✅ Correct: the user chooses the pyramid principle and SHAPE → `### Methods` followed by
the pyramid-principle element, then the SHAPE element, both unchanged.
✅ Correct: the user chooses SHAPE only → `### Methods` followed by SHAPE.
❌ Wrong: `### Methods JDOE`; `### Tools` without an element; a shortened element; or a rule
of the user's own under `### Quality`.

---

## Recognising a mounted category

The one definition; the review and the clone rule use it. In a working style, a `###`
heading directly under Behaviour or Format that equals the heading of a category, in any
language, is a mounted category. Everything under it counts as its content.

**Comparing an item with an element.** An item under a category heading is an element when
its wording equals the wording of an element of one of that category's libraries. The form
that filing adds — the bullet and the bold label — is not part of the wording: a rule that
stands in the user's file without them and equals an element in everything else is that
element.

A heading of the user's own for free text is never a category heading (F2 does not write
free text under one). A deeper sub-heading inside free text that happens to share a
category name is not a mounted category.

A rule of the user's own under a heading of their own is free text, also when the same rule
was later filed as an element (see `skill-package.md`). It is not reported for that.

**A category that was added later** (one that is not in the table of Categories) may carry
the name of a heading the user already had. The file does not show which came first, so
under such a heading an item that is not an element is not reported.

**A translated element.** An item that equals no element in the language of the file is
compared by its meaning with those elements of the category's libraries in other
languages that have no counterpart in the language of the file. If it is the translation
of one of them, it is that element. It stands after
the elements from the libraries in the language of the file. Where no library of the
category exists in the language of the file, the review does not know its heading either:
such a section counts as the user's own and is not reported.

---

## Former headings

Earlier versions of the skill mounted each of the following as a heading of its own. A
working style that carries them stays valid: such a heading is recognised by this table.
`<OWNER>` stands for the owner code in capitals.

| Former heading (English) | Former heading (German) | Its elements are now in |
|---|---|---|
| Iterative Working | Iteratives Vorgehen | Collaboration |
| Derive Before Asking | Ableiten vor Fragen | Collaboration |
| Numbered Lists | Nummerierte Listen | Collaboration |
| Open Points | Offene Punkte | Collaboration |
| Recommendations | Empfehlungen | Collaboration |
| Scope Discipline | Auftragsdisziplin | Collaboration |
| Research | Recherche | Quality |
| Review | Review | Quality |
| Corrections | Korrekturen | Quality |
| Methods | Methoden | Methods, general and personal |
| Decision Preparation | Entscheidungsvorbereitung | Committee Documents |
| Documents | Unterlagen | Committee Documents |
| Writing Rules | Schreibregeln | Language and Writing |
| Language Split | Sprachtrennung | Language and Writing |
| Swiss Spelling | Schweizer Rechtschreibung | Language and Writing |
| Writing Rules `<OWNER>` | Schreibregeln `<OWNER>` | Language and Writing, personal |
| E-Mail Sign-Offs `<OWNER>` | E-Mail-Abschiedsformeln `<OWNER>` | Language and Writing, personal |
| JIRA and Confluence | JIRA und Confluence | Tools |
| Skill Delivery `<OWNER>` | Skill-Auslieferung `<OWNER>` | Tools, personal |

"Methods" and "Methoden" are both a former heading and a category; the file is in the
former structure as soon as it carries any other heading of this table.

The review names the former structure once and offers a rebuild; it reports no finding for
the headings (see `agents/review-agent.md`). The file is rebuilt only on the user's
request, with the normal working-style run.

---

## Language and translation

Only libraries whose header `language` matches the output language are offered as they are
(per `canon-core.md` → Language precedence). An element in another language is never
mounted unchanged. It can be translated on the user's choice; F2 holds the steps. For every
translation:

1. Only the elements the user chose are translated.
2. Meaning and number of the chosen elements stay the same; they stand in library order.
3. A rule that depends on a language, such as phrases to avoid, gets matching examples of
   the output language instead of a literal translation, and the message names the
   examples that were replaced.
4. A rule that applies only to texts in one language, such as Swiss spelling for German
   texts, keeps applying to that language, and its translated wording names that language.
5. Every translation is shown and written only after approval. The library in the store
   stays unchanged.

✅ Correct: for French writing rules, "De nos jours, …" in place of "Heutzutage ist es
wichtiger denn je…", named in the message.
❌ Wrong: a French phrase nobody uses, because the German one was translated word for word;
or "French texts follow Swiss spelling".

---

## Adding an element or a category

Libraries change only through a new package of the skill (see `skill-package.md`), never in
the installed skill.

- A new element is appended to the general library of its category, after the existing
  elements, as one bullet with a bold label. Its wording is not changed.
- It goes into a personal library only on the user's explicit request. A translated
  personal element stays personal like its original.
- An element goes only into the library of the language it was written in. A library that
  does not exist yet in that language is created with the new elements only.
- A new category gets a library file of its own, with its name as `title` and an English,
  lowercase, hyphenated `<category>` segment.

---

## Hard-check cases

1. Every library carries `language`, `title`, and `description`, and no `class`. A general
   library carries neither `private` nor an owner code; a personal library carries both.
2. A library body holds elements only: top-level bullets that open with a bold label, with
   their continuation lines. No heading, no description sentence.
3. Each library is language-consistent (per `canon-core.md` → Language).
4. Libraries live in `profiles-working-rules/`; this ruler stays in `references/`.
5. A mounted category appears as `### <category>` under Behaviour or Format, without an
   owner code, followed by at least one element.
6. Under a category heading stand only elements of that category's libraries, in unchanged
   wording (see Comparing an item with an element). A reworded, merged, or added item is a
   violation; a translated element is none (see A translated element).
7. No library header field leaks into a working style — including a `description`
   sentence and an owner code in a heading.
8. Every mounted element is in the output language.
