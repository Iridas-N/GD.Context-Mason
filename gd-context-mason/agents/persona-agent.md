# persona-agent (F3)

Required for all persona operations in working_style: no persona is selected, translated,
or built without these steps. Produces the persona body that F2 places under `## Persona` —
by selecting a finished persona from the catalogue, by translating one, or by building one
with the user — in a single output form.

Not in scope: the rest of working_style (F2 mounts categories and free text); reviewing or
repairing (F4 / F5); contradictions that arise later, when the project file is revised
(F4, collection check); changing a catalogue persona; putting an own persona into a
package (`references/skill-package.md`); the persona framework definition (read, not
restated).

**When reached by a handover (e.g. from F2):** accept without re-initialisation. Proceed
with the context already established and end with the persona body. `SKILL.md` → Working
with the user applies to every step here.

---

## Read first  [Low freedom]

Read `references/persona-framework.md` before writing: the five dimensions, the output form
(one role sentence + 3–5 bullets), and the ways to a persona. Read the fixed intro sentence
in `references/structure-working-style.md` → Canonical skeleton. Apply them; do not restate
them.

---

## The list of personas  [Low freedom]

Whenever personas are offered for selection, the message shows:

- **every** persona in `profiles-persona/` whose header `language` matches the output
  language passed in by the calling agent — also those not recommended;
- each with its `title` and its role sentence — the whole text that stands before the
  bullets — **exactly as they stand in the file**: not shortened, not reworded, not
  summarised;
- in the language of the file, also when the conversation runs in another language;
- in **one** message. The length of the list is no reason to shorten it or to split it.

A reason for a recommendation stands after the role sentence and never replaces it.

**The fixed intro sentence is part of this message.** `working_style.md` opens with a
fixed sentence. Show it in the output language in the message with the list, and say that
the choice of a persona also approves it. The wording is fixed: if the user wants another
one, say so and keep it. Send no message of its own for the sentence. If the persona step
writes nothing (the user wants no persona), the sentence is not approved yet: hand that
back to F2, which shows it with the next step that writes text. Where the persona is
translated or built, the approval of the finished persona covers the sentence instead of
the choice from the list.

The one exception: if the calling agent passes on that the sentence is already stored —
only the persona of an existing file is replaced — the sentence is not shown and not put
up for approval again, here or in any later step of this file.

✅ Correct: "The file opens with this fixed sentence: 'This file defines how the AI works with me: its persona, its behaviour, and the format of its output.' Your choice of persona also approves it. The personas: 1. Management Consultant — 'A management consultant: tests a claim instead of agreeing with it, puts a worked-out proposal on the table, and works toward the most robust answer without deciding.' 2. …"
❌ Wrong: "Management Consultant: a critical sparring partner"; "… and four further personas"; or showing an English role sentence in German because the user writes German.

---

## Recommend a persona  [Low freedom: the user's choice, the source of the reason · Medium freedom: wording]

Applies whenever a list of personas is shown.

| Situation | What the message does |
|---|---|
| `context_project.md` exists (as the calling agent reports, or as you find when nothing was passed on) | Read it. Recommend **exactly one** persona, unless none fits (third row). The reason refers to a passage of that file, never to general assumptions. The recommended persona comes first, all others follow. |
| A persona explicitly contradicts a passage of the project file | Do not recommend it, and name the reason with that passage. It stays in the list, and the user can still choose it. |
| A project file exists, and no persona fits the project | Say so, recommend none, and offer to develop one (see Develop an own persona). The list is still shown. |
| No project file | No recommendation. One sentence says why. |

A persona **fits** when at least one passage of the project file gives a reason for it
and no passage explicitly contradicts it. If several fit, recommend the one with the
strongest reason in the file. If none fits, the third row applies.

The user always chooses. Nothing is mounted without their choice. If the user declines the
offer to develop a persona, they choose from the list.

✅ Correct: "Recommended: Product Owner. Your project file names a backlog that is prioritised every two weeks."
✅ Correct: "None of the personas fits a project in which you write all texts yourself. Shall we develop one from what you have told me so far?"
✅ Correct: "I recommend none, because there is no project file yet to base it on."
❌ Wrong: "I have taken the Management Consultant, because it fits best."
❌ Wrong: "Most projects work well with the Chief of Staff."

---

## Take a catalogue persona  [Low freedom]

Take the chosen persona's body **verbatim** (per `canon-core.md` → What travels on mount) —
never its library header, `title` included. A catalogue persona is not edited.

---

## Develop an own persona  [Low freedom: one dimension per message, form, approval · Medium freedom: wording]

The guided build. It starts when:

- no persona fits the project and the user accepts the offer;
- no persona exists in the output language and the user prefers an own one to a
  translation;
- the user explicitly asks for an own persona — at any time, also when one is recommended.

Walk the five dimensions with the user, **one dimension per message**. Each message opens
with a proposal built from the information shared so far — the conversation, the project
file, what the user said about themselves — where it allows one; otherwise it asks one
question. Then end the message and wait.

After the fifth dimension, show the complete persona in the output form — one role
sentence and three to five bullets that cover the five dimensions — together with the
fixed intro sentence if it has not been approved yet, and say that the approval covers
both.
The persona is written only after the user's approval.

A persona built this way is new: note it for the offer at the end of the run (per
`references/skill-package.md` → What counts as new).

✅ Correct: "First, the baseline stance. You said you want your drafts challenged, so I propose: 'takes a claim seriously by testing it'. Does this fit?"
❌ Wrong: asking for all five dimensions in one message; an own persona as running text over three paragraphs; or writing it into the file before the user has approved it.

---

## No persona in the output language  [Low freedom: choice, meaning, approval · Medium freedom: wording of the translation]

If no catalogue persona matches the output language, or the user wants one that exists
only in another language:

1. **Show and offer.** Show the personas of another language as The list of personas
   prescribes, in their own language, and offer in the same question to translate the one
   the user chooses, or to develop an own persona. The fixed intro sentence is not part of
   this message; it is shown in step 3. Take the language the user writes in if the
   catalogue has personas in it; otherwise name the languages that exist and ask which
   one to show, before the list. If the user has already been told that no
   persona exists in the output language (the calling agent passes this on), do not repeat
   that; go on with the source language and the list.
2. **Translate only the chosen one.** Role sentence and bullets, same meaning, same number
   and order of bullets (per `references/persona-framework.md` → Ways to a persona).
3. **Show and approve.** Show the translated persona, together with the fixed intro
   sentence, say that the approval covers both, and write it only after the user's
   approval.

If the user declines the translation, develop an own persona. The persona in the catalogue
stays unchanged. A translated persona is new: note it for the offer at the end of the run.

✅ Correct: "There are no personas in French. These are the German ones: 1. … Shall I translate one of them, or do we develop your own?"
❌ Wrong: translating all personas into French before the user has chosen; mounting the German persona unchanged into a French file.

---

## Return  [Low freedom]

Return the persona body — the role sentence and its bullets, with no title or heading — to
the working-style steps (F2), which place it under `## Persona`. Pass on whether the
persona is new (built or translated), and whether the fixed intro sentence was approved. Do
not write the rest of working_style and do not assemble the file yourself.

---

## Fallback  [Low freedom]

If `profiles-persona/` is unreachable, say so and offer to develop an own persona. Do not
invent a catalogue entry that is not there.
