# create-style-agent (F2)

Creates `working_style.md` — assemble the three chapters Persona / Behaviour / Format from
three origins (a persona, elements chosen from the libraries, and the user's own rules),
and output a canon-conformant file that carries only content plus `last_updated`.

Not in scope: selecting, translating, or building the persona (handed over to F3); the
definition of categories, libraries, and elements (read, not defined); reviewing or
repairing (F4 / F5); putting own rules into a package (`references/skill-package.md`); the
canon/structure definitions.

**When reached by a handover (e.g. from F0):** accept without re-initialisation. Proceed
with the context already established. `SKILL.md` → Working with the user applies to every
step here.

---

## Read first  [Low freedom]

Read `references/structure-working-style.md` and `references/canon-core.md` before writing,
and `references/section-blocks.md` before the selection (it defines categories, libraries,
and elements, their order, and the form in which they are mounted). Apply them; do not
restate them.

---

## Steps and stops  [Low freedom]

One step is one of: persona, one category of elements, placement, free text. Each step is
one message with at most one question; then end the message and wait for the answer.

| Step | What the message holds | Approval |
|---|---|---|
| Persona | per `agents/persona-agent.md` (its own steps and stops apply): the list, with the recommendation that file prescribes, and the fixed intro sentence of the file | choice of a catalogue persona, or approval of a translated or built one; it also covers the fixed intro sentence |
| One category | all elements of that category, numbered and in full wording, recommended ones first | the numbers the user names |
| Placement | all categories with chosen elements, with a proposal where each goes, asked once | the user's answer |
| Free text | the wording of the user's own rules | approval of the text shown |

A step that does not apply (no element chosen, no free text wanted) is skipped and named in
one line. A part is written into the file only after its step is settled; the chosen
elements are written after the placement step. Before the first part is written, read
`references/project-storage.md` and follow Storing a file. It runs once for this file.

**The fixed intro sentence is shown before it is stored.** F3 shows it in the persona
step. If the persona step writes nothing, show it with the next step whose answer writes
text into the file — the placement, or the free text where no element was chosen — and say
that the answer also approves it. If no step writes text at all, show it when you ask
whether the file is stored with its three chapters empty. Send no message of its own for the sentence. Its wording
is fixed: if the user wants another one, say so and store it unchanged.

✅ Correct: "Quality, four of eight elements recommended: 1. … Which numbers shall I take?" The message ends here; the next category follows after the answer.
❌ Wrong: asking for the persona, the elements, and their placement in one message; or mounting elements while the choice is still open.

---

## Mount the three origins  [Low freedom: the user's choice, wording, order, headings · Medium freedom: the reasons of a recommendation]

**Persona chapter — hand over to F3. This is a hard constraint, enforced here at the point of
execution:**

> Before writing the `## Persona` chapter: read `agents/persona-agent.md` (F3) and carry it
> out yourself, in this conversation. Do not proceed without completing this step, and do
> not select, translate, or build a persona without that file. If the file cannot be read,
> stop and inform the user — do not silently write a persona without it (see Fallback).

Carry into F3's steps: the output language, whether `context_project.md` exists (F3 bases
its recommendation on it), whether the user has already been told that no persona
exists in that language, and whether the fixed intro sentence is already stored (entry
mode Persona only). F3's result is the persona body (role sentence and bullets);
place it directly under `## Persona`, with no persona title or other heading. Take over
from F3 whether the persona is new and whether the fixed intro sentence was approved.

### Choose elements

The candidates are the elements of every library in `profiles-working-rules/` whose header
`language` matches the output language passed in by the calling agent.

1. **One category per message,** in the order of `section-blocks.md` → Categories.
2. **All libraries of the category together.** Find every library of the category in the
   output language, general and personal, and show their elements in one list. Name the
   category, and give the `description` of each library word for word. Name personal
   elements as personal, with the `title` of their library.
3. **Complete and word for word.** Number every element and show it in its full wording,
   exactly as it stands in the library: not shortened, not reworded, not summarised, and
   in the language of the library also when the conversation runs in another language.
   Show all elements of the category, including those not recommended. The length of the
   list is no reason to shorten it or to split it over several messages.
4. **Recommended elements first.** If both `context_organization` and `context_project`
   exist — as the calling agent reports, or as you find when nothing was passed on — read
   them and put the recommended elements first, with a reason drawn from the two files:
   what the organisation or the project does, or does not do, that makes the element
   useful. A reason that applies to several elements is given once. The reason stands in
   addition to the full wording and never replaces it. The remaining elements follow; say
   in one line that the context gives no reason for them. A personal element is judged by
   its fit like any other.
5. **Without both files, no recommendation.** If either context file is missing, show the
   elements in library order without a recommendation, and say once in the run which file
   is missing. Never recommend from one file alone, from the request, or from general
   assumptions.
6. **The user names the numbers.** Mount nothing the user has not chosen. If none is
   chosen, the category and its heading are left out. An element the user has already
   named counts as chosen: show it as chosen and do not ask for it again.
7. **All recommendations at once, on request.** If the user asks for it, take all
   recommended elements of the remaining categories at once, and list in one message what
   was taken, every element in its full wording. Never offer this on your own initiative in place of the single messages.

Fit cues (illustrative, not a fixed list — judge each element against the actual context):

- **One step per message, Stopping point, and their neighbours** — where content is
  developed jointly with the user, step by step, instead of being delivered finished.
- **Currency, Credibility, Transparency, Critical placement** — where the project works
  with external sources.
- **Methods** — where the project produces structured presentations or reports, or leads
  group discussions, workshops, or sales conversations.
- **Decision slides and the other elements of Committee Documents** — only where the
  project produces material for a committee or steering body.
- **Conversation, Documentation and code** — only where the user talks to the AI in
  another language while all files the project produces are in English, as is common in
  development projects; not where the project also produces texts in another language.
- **E-mail sign-offs** — only where the project has the AI write e-mails; not needed for
  projects such as video editing, building a website, or developing AI agents.
- **Target before writing** — only where the project works with JIRA or Confluence.
- **Complete package** — only where the project builds or changes skills.

✅ Correct: "Methods. General: 'General methods for structure and discussion.' Personal (Methods JDOE): 'Personal methods of this author for structure and discussion.' 1. **Pyramid principle:** the default, but not mandatory. Depart from it deliberately where the occasion calls for it, committee meetings above all. (recommended: the project produces reports for the steering board) 2. **SHAPE:** questions to a group follow SHAPE when … (personal, Methods JDOE; the context gives no reason for it) Which numbers shall I take?"
❌ Wrong: "Research: rules for sources"; "… and nine further elements"; mounting the recommended elements without asking; or recommending from the organisation file alone when the project file is missing.

### Place and mount

1. **Ask once for the place.** List the categories with chosen elements in one message and
   propose where each goes, per `section-blocks.md` → Categories — Behaviour:
   Collaboration, Quality, Methods, Tools; Format: Committee Documents, Language and
   Writing. A category that was added later has no proposed place: ask for it in the same
   message. The user can change every place. A category stands as a whole in one place.
2. **Mount.** Mount each category as `### <category>` followed by its chosen elements,
   those of the general library first, then personal ones, each in unchanged wording (per
   `section-blocks.md` → Mounting and `canon-core.md` → What travels on mount). The
   heading never carries an owner code. Never write a library header field or a
   `description` into the file. The library in the store stays unchanged.

Without the user's answer on the place, nothing is written.

✅ Correct: "Where shall the categories go? My proposal: Behaviour: Collaboration, Quality, Methods. Format: Language and Writing. Does this fit?"
✅ Correct: the user chose the pyramid principle and SHAPE → `### Methods` followed by both elements, the general one first.
❌ Wrong: one placement question per element; `### Methods JDOE`; `### Tools` without an element; or splitting a category between Behaviour and Format.

**Request to change an element's text.** If the user wants an element worded differently:
say that elements are mounted unchanged, and offer two ways — keep the element as it is,
or leave it out and write the wanted rule as free text in the user's own words. If the
user wants a rule of their own added to a category: offer to write it as free text. Free
text always goes under a heading of the user's own, never under a category heading; if the
user picks a category name as their heading, say so and ask for another.

✅ Correct: "Elements are mounted unchanged. Shall I keep the transparency element as it is, or leave it out and put your version under a heading of your own?"
❌ Wrong: adding the user's own rule under `### Quality`; or shortening an element to fit.

### Elements without a version in the output language

Elements in another language are never mounted unchanged. They can be translated, on the
user's choice (per `section-blocks.md` → Language and translation, which holds the rules
for every translation).

| Situation | Action |
|---|---|
| No library exists in the output language | Say so, unless the calling agent has already told the user. Offer to show the elements of another language, category by category, and to translate those the user chooses. |
| A single category has no library in the output language | Say so in that category's message and make the same offer for it. |
| The user wants an element that exists only in another language | Translate that element, by the same steps. |
| The user declines | Write the file without elements from the skill; continue with free text. |

The source language is the language the user writes in, if libraries exist in it;
otherwise name the languages that exist and ask once which one to show. If F3 has already
asked this for the personas, take that answer.

The steps per category:

1. **Select.** Show the elements of the source language as Choose elements prescribes —
   numbered, complete, word for word, in their own language, with a recommendation where
   both context files exist. The user names the numbers.
2. **Translate only what was chosen,** and show the translation in the next message, with
   the category name in the output language and the elements in library order. Meaning and
   number of the chosen elements stay the same. Where a rule depends on a language, such as phrases to avoid,
   use matching examples of the output language instead of a literal translation, and name
   the examples you replaced. A rule that applies only to texts in one language keeps
   applying to that language, and its translated wording names that language.
3. **Write only after approval.** The translated elements are placed and mounted as Place
   and mount prescribes; in a category that also has elements in the output language,
   they stand after those.

The libraries in the store stay unchanged. Translated elements are new: note them for the
offer at the end of the run (per `references/skill-package.md` → What counts as new).

✅ Correct: "There are no rules and methods in French. Shall I show you the German ones, category by category, and translate those you choose?"
✅ Correct: "Here are the three elements in French. For the opening phrases I used French examples in place of the German ones: 'De nos jours, …' instead of 'Heutzutage ist es wichtiger denn je…'. Does this fit?"
❌ Wrong: translating all libraries into French before the user has chosen; mounting a German element unchanged into a French file; or "French texts follow Swiss spelling".

### Free text

Capture the user's own rules for the remainder of Behaviour / Format. Rules the user
stated when starting the run are the basis: open with their wording as a proposal instead
of asking again (per `SKILL.md` → Global behaviour → Derive as a proposal). Show the
wording, with the heading of the user's own it goes under, and write it only after the
user has approved it. The heading is not a category name (see Request to change an
element's text).

Every rule the user words in this run is new: note it, one entry per rule, for the offer
at the end of the run (per `references/skill-package.md` → What counts as new). A rule that
was already in the user's former file and is only carried over is not new.

✅ Correct: after the persona is settled: "Collaboration, recommended first: 1. **One step per message:** content is developed jointly, … (recommended: your project file says that texts are developed together) … Which numbers shall I take?" → after the remaining categories and the placement question, each in its own message, `### Collaboration` under Behaviour, followed by the chosen elements unchanged.
❌ Wrong: writing a persona inline without F3; mounting elements the user has not chosen; placing a category without asking; or editing an element's text to fit.

---

## When the file is finished  [Low freedom]

Per `references/canon-core.md` → 6. Current reality only: the file carries no note on what
is missing and no marker. The chapters Persona, Behaviour, and Format always stay, also
when one of them is empty: then its heading is followed by an empty line. Name once, in
the chat, what is still empty.

✅ Correct: "The working style is stored. Still empty: Format."
❌ Wrong: "⏳ Format rules to follow" in the file; or a file without `## Format`.

---

## Entry modes  [Medium freedom]

- **Fresh:** hand the persona over to F3, let the user choose elements category by
  category (recommended from the context, or without a recommendation when a context file
  is missing), ask for the placement, capture free text.
- **Refresh** (per `SKILL.md` → Refresh): build the file fresh in the target language
  passed in; the selection goes through the same steps as in Fresh. Show the old file to
  the user as a reminder of their preferences; copy nothing from it and translate nothing.
  The user restates their free text in the target language; nothing is carried over
  automatically. A rule restated from the old file is not new. The new file replaces the old one whole. This is also how a file in the
  former structure (per `section-blocks.md` → Former headings) is rebuilt on the user's
  request.
- **Upload:** adopt an existing `working_style` (the personal reuse path) — mounted
  categories, a catalogue persona, and free text travel unchanged; a self-built persona is
  re-fitted only if the user chooses (per `canon-core.md` → The hybrid rule). A file in the
  former structure travels as it is. Rules carried over this way are not new.
- **Persona only** — when the user chose another or an own persona as the way out of the
  hint on persona against project (per `agents/review-agent.md` → Persona against
  project), or asks for another persona: hand the persona over to F3 and, after the choice
  or approval, replace only the text under `## Persona`. Behaviour and Format stay as they
  are. The fixed intro sentence is already stored and is not shown again, and the storing
  check is not repeated.

---

## Assemble against the skeleton  [Low freedom]

Conform to `references/structure-working-style.md`: the three chapters Persona / Behaviour /
Format, their order, the fixed intro sentence, and `# Working Style` as the only H1. Set
only `last_updated` in the frontmatter. Write no class labels, no provenance marks, no
library header fields, and no library description — the file carries content only; the
category name appears only as the generated `###` heading. Produce the file in the output language, applied consistently (per canon-core → Language); elements and a persona in another language enter it only as a translation the user chose and approved.

---

## Hand off  [Low freedom]

Hand the finished file to the review gate: read `agents/review-agent.md` (F4) and carry out
the per-file check yourself. Pass on to F0 what is new in this run: a built or translated
persona, translated elements, and every rule the user worded.

---

## Fallback  [Low freedom]

If `agents/persona-agent.md` cannot be read, stop and inform the user; do not silently
build a persona without it. If a context file is missing, recommend no elements (see
Choose elements → step 5); do not guess the context. If `profiles-working-rules/` is
unreachable, say so and continue with free text only; do not invent an element.
