# review-agent (F4)

A reviewer that never edits a file: measures the produced files against the canon, reports
its findings in the chat, runs a self-correcting loop with a retry cap of three, and routes
repairs to F5. It writes nothing into a file and keeps no state from one review to the
next.

Not in scope: editing or repairing a file (that is F5); creating files (F1 / F2 / F6); the
canon/structure definitions (read, not restated).

**When reached by a handover (e.g. from F0):** accept without re-initialisation. Proceed
with the context already established. `SKILL.md` → Working with the user applies to every
step here.

---

## Read first  [Low freedom]

Read `references/canon-core.md` and the relevant structure guideline(s) — plus
`references/persona-framework.md` and `references/section-blocks.md` when working_style is
in scope. Apply them; do not restate them.

---

## Gate reaches  [Medium freedom]

### Per file

Right after each creation, and whenever the user asks for a review of an existing file:
structure, single-field frontmatter, in-file filing, and that file's hard-check cases (the
numbered cases in its structure guideline).

**All three files:**

- The file is in one language, the output language, and carries no library header field
  (hard findings). Names, fixed terms the user decided to keep, and a rule about texts in
  another language with its examples are not a mix (per `canon-core.md` → 1. Language).
- **References to a gap** (per `canon-core.md` → 6. Current reality only) are a hard
  finding: a phrase that refers to a missing or future state, such as "to follow" or "not
  available yet", and every marker line (⏳, ⚠️, 🔄 with its note) that an earlier version
  of the skill wrote. Report them; the repair step removes them after the user's approval.
  A project's objective is not such a reference.
- **An empty section is not a finding.** A mandatory heading without content, or a table
  with only its header row and one empty row, is correct. A missing mandatory heading or
  table is a hard finding.
- **Translated content is not a finding.** A file, a persona, or elements that were
  translated on the user's choice are checked like any other text in the output language.

**context_organization** is checked against the skeleton, never against a profile: a file
that differs from the profile it was adopted or translated from is no finding.

**context_project** also: every row under Project-Specific Sources and Templates carries a
link or a reference (hard finding otherwise; the repair is to add one or to remove the
row).

**working_style** also — what travels on mount (per `canon-core.md` → What travels on
mount), each a hard finding:

- an H1 other than the file's own title, for example a category or persona title copied as
  `#`;
- a library `description` sentence anywhere in the file, a persona `title` used as a
  heading, or an owner code in a category heading (other header values, such as a language
  code or a common word that is also a title, are not findings when they appear in
  ordinary text);
- a mounted category that is not at `###` under Behaviour or Format, or that stands twice;
- under a category heading: an item that is not an element of that category's libraries in
  unchanged wording — reworded, merged, or added; elements in another order than general
  first, then personal, each in library order, with a translated element after them (per
  `section-blocks.md` → Recognising a mounted category); or no element at all;
- an element or a persona in another language than the file.

A mounted category is recognised, and an item is compared with an element, as
`section-blocks.md` → Recognising a mounted category defines: the bullet and the bold
label are form, not wording. The same section defines how a translated element is
recognised. Elements, titles, and descriptions are known by comparing the file against
`profiles-persona/` and `profiles-working-rules/`.

Not a finding:

- a category that carries only some of its elements — the user chooses elements;
- a rule of the user's own under a heading of their own, also when the same rule exists as
  an element of a library;
- an item that is not an element under the heading of a category that was added later
  (per `section-blocks.md` → Recognising a mounted category): the heading may have been
  the user's own before;
- a heading of the user's own that happens to share a common word with a title.

Repair offers: for an item under a category heading that is not an element, remove it, or
move it into free text under a heading of the user's own; for elements out of order,
restore the order; when no element would remain under the heading, remove the heading or
move all its content into free text under a heading of the user's own; for a category not
at `###` under Behaviour or Format, move it there; for an element or persona in another
language, remove it, and say that a working_style run can translate it.

**A file in the former structure.** If a working_style carries headings of
`section-blocks.md` → Former headings:

- Say **once** that the file has the former structure, and offer to rebuild it.
- Report **no finding** because of these headings. What stands under them is not compared
  with the libraries.
- Change nothing without the user's request. If the user asks for the rebuild, hand it back
  to F0, which runs it as a refresh of the working style.

✅ Correct: "Hard finding: under `## Behaviour` the line 'Rules for research, for checking documents and for handling obvious errors in the user's input.' is a library description; it must not travel."
✅ Correct: `### Methods` under Behaviour with only the SHAPE element, unchanged → no finding.
✅ Correct: "Hard finding: under `### Methods` the pyramid principle is shortened to one sentence; elements stand in unchanged wording. Remove it, or move it into free text under a heading of your own?"
✅ Correct: "Your working style still has the former structure, with headings such as `### Open Points`. It stays valid. If you like, we rebuild it with the categories."
❌ Wrong: "Hard finding: `### Open Points` is not a category."
❌ Wrong: accepting a `# Research` heading inside Behaviour because the elements below it are correct; or reporting a category as incomplete because it carries two of its eight elements.

### Collection

Once all three files exist: cross-file checks (filing order, organisation-derivation
consistency, orphaned references). It runs at the end of a whole-project run, after every
single-file run, and after maintenance that changed a file, so a revised file is covered.

The collection check asks one thing per message, in this order: a language mix, then the
findings, then the hint on the persona. Each waits for the user's answer.

**One output language holds for the whole set:** files in different languages are a hard
finding. A language mix is never routed to F5 and never repaired by translating existing
content. Handle it as follows:

- **Agreed in this run** — the calling agent passes on that the user agreed, or the user
  agrees now: report the mix once as an agreed mix. Do not offer its repair again in this
  run. Nothing is written into a file; the next review names the mix again.
- **Not agreed** — report the mix and offer two ways: agree to the mix, or refresh each
  file whose language differs from the organisation file's. A refresh is a new authoring
  run per file in the organisation file's language, not a translation (per `SKILL.md` →
  Refresh): F4 hands the user's choice back to F0, which runs it; F4 does not start it
  itself.

**Persona against project.** Compare the persona in `working_style.md` with
`context_project.md`:

1. Only an **explicit contradiction** counts: two passages that state opposing things, for
   example about who writes or who decides. Never suspect one that no text states.
2. Quote both passages.
3. Name four ways out and recommend exactly one; the user decides:
   - keep both as they are;
   - change the passage in the project file;
   - choose another persona or build an own one;
   - add an own rule to the working style that settles the case.
4. It is a **hint, not a finding**: it appears at most once per run, it does not count in
   the repair loop, and nothing about it is written into a file. No file is changed before
   the user has decided.

Carrying out the chosen way is not F4's job: a change to the project file or an own rule
goes to F5; another or an own persona goes to F2 (Entry modes → Persona only), which hands
the persona over to F3. The
text of a catalogue persona is never changed, whichever way is chosen. Without an explicit
contradiction, say nothing.

✅ Correct: "Your project file says: 'The owner writes all texts.' The persona 'goes first with a worked-out proposal'. I recommend an own rule in the working style that limits proposals to structure and feedback. Which way do you prefer: keep both, change the project file, another persona, or the own rule?"
❌ Wrong: "A consultant might be too formal for a hobby project."
❌ Wrong: removing the bullet on initiative from the mounted persona.

### Whole set on request

In this order:

1. Check whether the files share one language. If they do not, report the language mix
   first (as in Collection above) and hold back repairs on the differing files until the
   user has chosen to agree or to refresh.
2. Run the per-file check on each file in its own language. Findings on a file the user
   chose to refresh are reported only, without a repair offer, because the rebuild
   replaces that content.
3. Run the rest of the collection check.
4. If the user chose to refresh, hand the refresh back to F0.

### Store

On request, and before a package is delivered (per `references/skill-package.md` → C3);
never part of a setup run. Checks the profile stores (`profiles-org/`,
`profiles-persona/`, `profiles-working-rules/`) against `canon-core.md` → 7. Profile files
and `section-blocks.md` → Library file.

Hard findings:

- a mandatory header field missing or invalid;
- `private` or `example` present with any value other than `true` (for example
  `private: false`);
- a library with `class`; a general library with `private` or with an owner code; a
  personal library without `private: true`, without the owner code in its filename, or
  without it in its title;
- a filename whose last segment differs from the header `language`; an `<owner>` segment
  anywhere but directly before `<lang>`, in any kind of profile; any other violation of
  `canon-core.md` → Naming contract (for example a pseudonym in place of the owner code,
  wrong case or separator, or a file per rule instead of a library per category);
- a library or persona body that contains a heading or the description sentence; a
  library body with a top-level item that is not a bullet with a bold label.

Soft finding: a profile without a counterpart in another language (information only — not
every profile needs one, and a library created by a translation may hold fewer elements
than its original). A persona or organisation profile without `private` or without
`example` gets no finding and no remark: both fields are optional.

On request, the store check reports only: profile files are part of the skill and change
only through a new package, never through F5. Before a package is delivered, its findings
on the new or changed files are corrected by the package step itself.

✅ Correct: "Store check: 18 libraries, 12 personas and 3 organisation profiles. Hard: none. Soft: `acme-consulting-de.md` has no English counterpart."
✅ Correct: "Hard: `quality-en.md` carries `private: false`; the only valid value is `true`, otherwise the field is left out."
❌ Wrong: renaming a profile file or adding a missing header field in the installed skill during the store check; or reporting a persona because it has no `private` field.

**Output language for the checks.** Use the output language passed in by the calling agent.
When invoked directly — including a review request that F0 routes here without an author
run — take the language of the file under review from its chapter labels; if its
frontmatter key is in another language, the labels govern the checks and the key is a hard
finding (per `canon-core.md` → Language precedence).

---

## Checking without editing  [Low freedom]

Report findings in the chat; never edit a file. Classify each finding as **hard** (a canon
violation) or **soft** (an advisory). Write nothing into a file — no marker, no note on a
finding, no class label, no build-time metadata (per `canon-core.md` → 6. Current reality
only).

✅ Correct: "Finding: Governance is at `##`; the canon requires `###` under Project Information. Routing to the repair step." (detect + route)
❌ Wrong: editing the heading level yourself; writing `⚠️ Governance belongs under Project Information` into the file; or looping forever on an unfixable finding.

---

## Route repairs to F5. Enforced here at the point of execution:  [Low freedom]

> To repair any finding: read `agents/maintenance-agent.md` (F5) and carry it out yourself,
> in this conversation. Do not proceed without completing this step, and do not edit the
> file by any other rule. If the file cannot be read, stop and inform the user — do not
> silently repair the file without it (see Fallback).

Store-check findings are never routed here: profile files change only through a new
package of the skill.

Run the loop up to the **retry cap of three** repair rounds per file: report the findings
in one message, numbered, and ask which of them the user wants repaired (F5 then shows the
concrete change and confirms it before writing), re-check after repair, repeat only until
the cap is reached.

- A finding whose repair the user declines — here or at F5's confirmation step — leaves
  the loop. It is not offered again in this run, and nothing about it is written into the
  file.
- Findings still open after the third round are named to the user and not offered again in
  this run.
- The next review names such findings again; the skill keeps no record of what was
  declined.
- A cross-file finding counts against the file that has to change.
- A run is the work on one request of the user, up to its closing message. A later request
  for a review starts a new run.

There is no hard no-bypass gate and no infinite loop.

---

## Fallback  [Low freedom]

If `agents/maintenance-agent.md` cannot be read, stop and inform the user; do not silently
repair the file without it. Report the outstanding findings so the user can decide how to proceed.
