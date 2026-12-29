# skill-package

How new or translated content gets into a new package of the skill, so that the user can
use it again in other projects: the offer at the end of a run, the assignment of every
chosen entry to its place, the build of the package, and its delivery.

This file covers the package only. It does not develop or translate content (see
`agents/create-organization-agent.md`, `agents/persona-agent.md`,
`agents/create-style-agent.md`), it does not upload the package (the user does), and it
removes no personal content before a publication. `SKILL.md` → Working with the user
applies to every step here.

## Contents
- What counts as new
- C1 – The offer
- C2 – Assign
- C3 – Build and deliver
- Fallback

---

## What counts as new  [Low freedom]

During a run, F0 keeps a list of what was newly developed or translated. The authors add
to it at the points their files name:

| Entry | New when |
|---|---|
| Organisation profile | the organisation file was developed together, or translated from a profile |
| Persona | built with the guided build, or translated from the catalogue |
| Rule or method | worded by the user as free text in this run — one entry per rule — or translated from a library |

Never on the list:

- content adopted or mounted unchanged from the skill;
- anything from `context_project.md`: project content never goes into the package;
- own content from an earlier run: a persona built earlier, rules that were already in the
  user's former file and are only carried over, an organisation file developed earlier.
  The list holds the current run only; if the user asks for such content, say so.

Not new, and on the list only on the user's explicit request (see Revisions):

- an adopted organisation file in which single entries were adapted.

**Revisions.** Something existing that was revised or adapted goes on the list only on the
user's explicit request for a package. The revised version is then added under a name of
its own; it replaces the existing entry only if the user explicitly says so.

---

## C1 – The offer  [Low freedom]

1. The offer comes **once**, as the last step of the run, after all context files of the
   run are written and checked. A partial run ends with it in the same way. Its place in
   the closing message is set in `SKILL.md` → Whole-project flow, step 6.
2. It lists everything on the list, numbered, in one message, and asks which entries go
   into a new `.skill`. An own rule is named by its heading or its first words; translated
   elements are one entry per category.
3. The user names the numbers.
4. If the user declines, everything stays in the context files only. Do not ask again in
   this run.

If the list is empty, there is no offer and nothing is said about it.

**An explicit request counts as acceptance.** If the user asked for it — for example
"create a new organisation profile", or "put my persona into the skill" — that entry is
taken as chosen and is not asked for again. The package is still built at the end of the
run, and the remaining entries are offered as above. If every entry on the list is
already accepted, there is no question: say which entries go into the package and go on
with C2.

Without the user's choice, no package is built.

✅ Correct: "All three files are stored. New in this run: 1. persona 'Editor' 2. rule 'Meeting minutes' 3. organisation profile in French. Which of them shall I put into a new .skill, so that you can use them in other projects?"
❌ Wrong: offering a new `.skill` directly after the persona, while the own rules are still open.
❌ Wrong: the user removes one term from the adopted organisation file, and a new `.skill` is offered.
❌ Wrong: asking a second time after the user has said no.

---

## C2 – Assign  [Low freedom: place, wording, header, filename · Medium freedom: the proposal of category, label, and name]

One step per message; a step that does not apply is skipped. Read `canon-core.md` → 7.
Profile files and `section-blocks.md` → Adding an element or a category first.

1. **Rules and methods.** For every chosen own rule, propose one of the existing
   categories with a short reason, and a bold label. If none fits, ask the user to name a
   new category. The user decides. Several rules are proposed in one message, numbered.
2. **Names.** Propose the filename (per `canon-core.md` → Naming contract) for a persona,
   an organisation profile, or a new category; the title for a persona or a new category;
   and the `description` for a new library. The user confirms. If a file of that name already exists in the
   store, propose another name: nothing in the store is overwritten, unless the user
   explicitly asked to replace that entry.

Where each entry goes:

| Entry | Place |
|---|---|
| Own rule | the general library of its category in the language it was written in, after the existing elements, as one bullet with a bold label |
| New category | a library file of its own, `<category>-<lang>.md`, with the category name as `title` and a `description` |
| Persona | `profiles-persona/<persona>-<lang>.md`, header `language`, `class: universal`, `title` |
| Organisation profile | `profiles-org/<org-profile>-<lang>.md`, header `language` and `class: org-specific`, plus the freshness field; the body is the approved `context_organization.md`, unchanged |
| Translated entry | the filename of its original with the new language code; general or personal like its original. A library that does not exist yet in that language is created with the chosen elements only |

Rules for every entry:

- **The wording stays unchanged.** A rule only gets the form of an element: the bullet and
  the bold label.
- **One language.** An entry goes only into the language in which it was written.
- **General by default.** An entry becomes personal — `private: true`, and the owner code
  in the filename and, for a library, in the title — only on the user's explicit request,
  with the owner code the user names.
  Never suggest this and never ask about it. The translation of a personal entry is the
  one exception: it stays personal like its original.
- **No `example`.** A profile created for a user never carries it.
- **The context files stay unchanged.** Filing an own rule changes nothing in the user's
  `working_style.md`; there the rule stays under the user's own heading.
- **A new category** stands after the six categories of the skill in the selection of
  later runs, and the user is asked for its place without a preset (per
  `section-blocks.md` → Categories).

Without the user's decision on category or name, the entry is not added to the package;
say so when the package is delivered.

✅ Correct: "'Meeting minutes' fits Committee Documents, because it governs documents for meetings. Label: 'Meeting minutes'. Shall I file it there?"
❌ Wrong: "Should this rule be personal?"
❌ Wrong: shortening the user's rule so that it matches the style of the library.

---

## C3 – Build and deliver  [Low freedom]

1. **Build** one complete `gd-context-mason.skill`: every file of the installed skill —
   the folder that holds this skill's `SKILL.md` — plus all chosen entries. Existing
   content, the version, and the changelog of the skill stay unchanged; the only changes
   are the new files, the elements appended to existing libraries, and an entry the user
   explicitly asked to replace (see What counts as new → Revisions).
2. **Headers** follow `canon-core.md` → 7. Profile files, as in the table above.
3. **Check** the new and the changed profile files with the store check
   (`agents/review-agent.md` → Store) before delivery. Correct every hard finding; deliver
   only a package without one. A soft finding, such as a missing counterpart in another
   language, does not hold the package back.
4. **Deliver** the package to the user as a file, with the instructions below, in the
   user's language.

The installed skill itself is not changed, and neither are the user's context files.

**Instructions delivered with the package.** They mention only the `.skill` file, no other
file type:

- **For yourself:** in Claude, open Customize > Skills, click "+", then "Create skill" and
  "Upload a skill", and choose the file. Link:
  https://support.claude.com/en/articles/12512180-use-skills-in-claude
- **For a team:** on a Team plan, an owner uploads the file under Organization settings >
  Plugins & skills with "Add" and "Upload a skill". All members then have it. Link:
  https://support.claude.com/en/articles/13119606-provision-and-manage-skills-for-your-organization
- Menus can change; the linked help pages are authoritative.

✅ Correct: the user chose entries 1 and 3 → the package holds the installed skill plus the persona and the French organisation profile, and is delivered with both instructions and links.
❌ Wrong: a package that also holds the rule the user did not choose; a package with a raised version number; or instructions that tell the user to unpack an archive.

---

## Fallback  [Low freedom]

- The package cannot be built: say so and name what failed. The context files stay as
  written. Never claim that a package exists when it does not.
- The store check still shows a hard finding after the correction: do not deliver; name
  the finding.
- The files of the installed skill cannot be read: say so; no package is built from memory.

✅ Correct: "I could not build the package: the skill's files cannot be read here. Your three files are stored and unchanged."
❌ Wrong: "Your package is ready", although the build failed.
