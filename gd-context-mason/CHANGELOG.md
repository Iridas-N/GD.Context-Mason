# Changelog — GD.Context-Mason

All notable changes to this skill. Format: Keep a Changelog. Versions: Major.Minor.Patch.

## [5.2.3] — 2027-01-02

### Changed
- The notice in the package now names Iridas as the author. The skill works as before.

## [5.2.2] — 2026-12-29

### Fixed
- The text that the skill adds to the project instructions now only says that the three context files are read before any work and followed in every reply. The rules for the coordinator and for tasks it hands over are removed from the text, because they went beyond pointing to the files.

## [5.2.1] — 2026-12-29

### Fixed
- In a project with a coordinator, the skill now adds the text that makes every new thread read the three context files to the project instructions itself, once the user has approved it. Before, it only showed the text and left inserting it to the user. The text is only ever added: existing project instructions stay unchanged. If it cannot be added, the user receives the text with instructions as before.

## [5.2.0] — 2026-12-29

### Added
- An example of an organisation file in German and English, for the fictional company Example Bikes. While an organisation file is developed together, the skill shows the matching chapter of it on request. The example is never taken over into a project.

### Changed
- The examples in the skill's instructions and earlier entries of this changelog now use neutral wording instead of names from private profiles. The skill works as before.

### Removed
- The overview of the categories no longer states which of them come with personal rules.

## [5.1.0] — 2026-12-28

### Added
- Three new rules in the Collaboration category, in German and English: gaps in an assignment are named as open points instead of being filled with own rules; effort and benefit stay in a sensible ratio; when in doubt, the simpler solution is the default.

### Changed
- The Swiss spelling rules no longer have a recommendation rule of their own. They are judged like every other rule: recommended where the organisation file and the project file give a reason, and always available for selection.
- For the organisation file, the skill now offers two ways where a profile exists in the chosen language: adopt it, or develop a new file. Translating a profile is offered where profiles exist only in another language.
- The heading under which a user's own rules stand can again be chosen freely, except for the name of a category. Version 5.0.0 also refused the titles of the former rule blocks, such as "Review" or "Research".
- The check across the three files now also points out a persona that contradicts the project file when the user chose that persona in the same run after the contradiction had been named.

### Removed
- Own content from an earlier run can no longer be put into a new skill file. The offer at the end of a run covers what was newly developed or translated in that run, and revised content on the user's explicit request.
- The comparison of what stands under a heading of the former structure with the rules of the skill. For a working style built with an earlier version, the quality check says once that it has the former structure and reports no finding because of these headings.
- The Swiss spelling rules are no longer treated as a group of their own when a working style is taken over into another organisation: the notice that they do not match the new organisation is gone, and they are taken over like every other chosen rule.

## [5.0.0] — 2026-12-28

### Added
- Information the user gives when starting the skill is now the basis of the work: a section it covers opens with a proposal instead of a question. This holds for all three context files.
- On request ("derive it"), a section or the whole project file is derived from the conversation, earlier chats, project files and sources the user names, as far as they can be accessed. Every proposal names its source, what no source supports is called an assumption in the chat only, and if nothing is found the skill says so and asks. The first open question of the project file says once that deriving is possible. Each section is still shown and approved on its own.
- Where a project file exists, the skill recommends exactly one persona, with a reason taken from that file, and lists it first. A persona that explicitly contradicts the project file is not recommended, the reason is named, and it can still be chosen. If no persona fits, the skill offers to develop one from what is known so far. Without a project file there is no recommendation, and one sentence says why.
- The check across the three files now points out a persona that explicitly contradicts the project file. It quotes both passages and names four ways out with one recommendation: keep both, change the project file, choose another or an own persona, or add an own rule. It is a hint, not a defect: it appears at most once per run, nothing is written into a file, and the text of a persona from the skill is never changed.
- An organisation profile that exists only in another language can now be translated. Fixed terms are decided first in one step; names, handles, links and names of tools stay unchanged; a rule about a language keeps applying to that language; the whole file is approved before it is written. The profile in the skill stays unchanged.
- Personas and rules that exist only in another language can now be translated. Only what the user chooses is translated, with the same meaning, number and order. Phrases that depend on a language are replaced by fitting examples of the target language, and the skill names them. The translation is approved before it is written.
- At the end of a run, the skill offers once to put everything that was newly developed or translated into a new skill file: an organisation profile, a persona, and rules or methods, including the rules the user worded. The user picks from a numbered list. If the user declines, the offer is not repeated in that run. An explicit request, such as asking for a new organisation profile, counts as acceptance.
- Content that was only revised, and own content from an earlier run, goes into a new skill file only on the user's explicit request. A revised version is added under a name of its own and replaces the existing one only if the user says so.
- For every own rule that goes into the new skill file, the skill proposes one of the categories with a reason and a short label; the user decides, and the wording of the rule stays unchanged. A rule goes into the general collection of its category. It becomes personal only on explicit request, which the skill never suggests.
- The new skill file holds the installed skill plus the chosen entries, with version and history unchanged. It is checked before delivery and comes with upload instructions for a single user and for a team. If it cannot be built, the skill says so and names what failed; the project's files stay as written.

### Changed
- Rules and methods are now grouped into six categories: Collaboration, Quality, Methods, Committee Documents, Language and Writing, and Tools. They replace the 19 single rule blocks. The wording of every rule is unchanged.
- Rules are now chosen one category per message: every rule is shown numbered and in full wording, recommended ones first with a reason, and the user names the numbers. A category from which nothing is chosen is left out of the file.
- All chosen rules of a category stand under one heading that carries the category name. One question, with a proposal for every category, settles whether a category belongs to behaviour or to format.
- Personal rules of the skill's publisher are kept apart from the general ones. They are shown with the owner's short code when rules are chosen; the heading in the working style never carries the code.
- The Swiss spelling rules are now part of the Language and Writing category. They are recommended only for organisations in Switzerland and can always be chosen.
- A working style built with an earlier version stays valid. The quality check says once that it has the former structure, and it is rebuilt only on request.
- Lists of personas and of rules are now always shown complete and word for word in one message, with the reason after the description, and in the language of the file even when the conversation is in another language.
- The fixed introductory sentences of the working style and of the project file are now shown before they are stored, together with the step they belong to. Their wording stays fixed.
- The three context files now describe only what applies today. They carry no reference to something missing or planned. Open points and findings of the quality check are named in the conversation only.
- A mandatory heading or table now always stays in a file, also when it is empty: an empty heading is followed by an empty line, an empty table keeps its header row and one empty row.
- A source or a template is now recorded only with a link or a reference such as the name of a skill or a tool.
- Single entries of an existing file can be changed on request; the change is shown and confirmed first, and the check across the three files then runs again.
- A defect whose repair the user declines is no longer offered again in the same run and is no longer noted in the file; the next quality check names it again.
- For the organisation file, the skill now names every way that exists in one question: adopt a profile in the chosen language, translate one from another language, or develop a new file. Developing a new file always leads to a file in the project; whether it also becomes a profile of the skill is settled by the offer at the end of the run.
- The question for the language of the files now names translation as a possibility for the organisation file, personas, and rules.
- A persona or a rule of the user's own can now reach the skill through the new skill file. Before, only a new organisation profile could, and only on explicit request.

### Removed
- The three signs the skill used to write into the files for open placeholders, declined repairs and points to revisit. Where an existing file still carries them, the quality check reports them and they are removed after the user's approval.
- The step that checked every rule of a chosen block against the project and proposed rules for removal. The user's choice of single rules replaces it.
- The advisory of the quality check on rules of the skill that were copied word for word into the user's own text.
- The 38 single rule files, replaced by 18 collections: for each language six general ones and three personal ones.

## [4.0.0] — 2026-12-28

### Added
- A central rule for working with the user: one step per message, at most one question, then wait for the answer. The text of a section is shown and approved before it is written to a file, and no answer is ever assumed. Several steps in one go happen only on the user's explicit request.
- Every guided flow now names what one step is and where it stops: one file including its review in a full setup, one section in the project file, one of persona, choice of blocks, entry check, placement and free text in the working style, and one dimension when a persona is built together.
- The organisation file can now be developed together with the user: first a question for sources such as a company website, a mission statement or a glossary, then one chapter per message with a proposal that names its source, and finally the approval of the whole file. A skipped chapter stays in the file as an open placeholder.
- A new organisation profile can be created on explicit request. It is delivered as a complete skill package together with upload instructions for a single user and for a team. Its filename carries an owner's short code only if the user asks for one.
- An adopted organisation profile can be adapted in the project on request: single entries are added, changed or left out, while the profile in the skill stays unchanged.
- Example profiles are recognised by a mark in their header. They are never adopted into a project and do not count as available profiles when the profile languages are named.
- The three context files now have a known place: the folder `project_context/`. Existing context files are found first and offered for an update where they are, no file is overwritten without consent, and if storing is not possible the file is handed over with instructions.
- In a project with a coordinator, the skill supplies a project instruction in German or English that makes every new thread read the three files and keep to the working style, also for tasks the coordinator hands over. It explains where to insert the instruction.

### Changed
- The steps of the skill are now carried out in the conversation with the user and no longer described as delegated to sub-agents, so that no step that needs the user runs without them.
- The skill's own order of steps never overrides the stop after a step. A rule in a project that asks for smaller steps or more stops is followed, and a task relayed by another agent does not count as the user's request for several steps in one go.
- The Iterative Working block now says when to stop: one step per message, wait for the reply, an approval covers only the step shown, and approved work is carried out completely. It replaces the entries on small steps and on proposal before full text. The block is now recommended where content is developed jointly with the user.
- The Open Points block now states that only the next open point is asked as a question; the others are only named.
- The Management Consultant persona now puts its worked-out proposal forward on the point at hand, instead of running ahead.
- The Skill Delivery block now states that the package is built only once all changes are approved. It is marked as private and carries the owner's short code in its filename and in its title.
- The header mark for private profiles is now optional and only ever reads `true`. It was removed from all profiles that are not private, a missing mark is no longer a defect, and the skill never suggests it or asks about it. The check of the profile stores flags any other value.
- The quality check no longer compares an organisation file with the profile it was adopted from, and accepts a skipped chapter.
- Where no organisation profile exists in the chosen language, the language question now says that the organisation file is developed together with the user.

## [3.3.0] — 2026-12-28

### Added
- Six new rule blocks in German and English: Language Split (the conversation follows the user's language, documentation and code are in English), Derive Before Asking, JIRA and Confluence (identify the right target before writing), Numbered Lists, Open Points, and Skill Delivery (always the complete package).
- The Game Designer persona is now also available in English.
- The Swiss spelling block and the owner's personal writing rules are now also available in English. They state rules for German texts, for projects whose context files are in English but whose texts are in German.
- When recommending rule blocks, the working style step now has guidance on when the Language Split, JIRA and Confluence, and Skill Delivery blocks fit a project.

### Changed
- The English writing rules now say, like the German ones, that technical terms may stay even where they are figurative.

## [3.2.0] — 2026-12-28

### Added
- A Loremaster persona in German and English: keeps an invented world coherent as it grows, separates open gaps from contradictions, discusses before anything is recorded, and leaves the decisions to the worldbuilder.
- A Game Designer persona in German: helps turn an idea into a workable game concept, whether it starts from a game mechanic or from a background story, answers the question asked before anything else, names gaps without filling them, and leaves the decisions to the author.
- When the organisation and project context both exist, the working style step now recommends the rule blocks that fit them, gives a short reason for every block it recommends or leaves out, and lets the user confirm, remove or add blocks. Without both context files, all blocks are shown without a recommendation and the reason is stated once.
- For every chosen block, each rule is checked against the context. Rules that bring nothing to the project are proposed for removal with a short reason, and nothing is dropped without the user's consent.
- A block for another organisation or region, for example Swiss spelling for an organisation outside Switzerland, is mounted only after the user confirms it.

### Changed
- A rule block can now be mounted trimmed: the user may leave out individual rules, while the remaining rules stay word for word and in their original order. Blocks with a single rule or without a list stay whole. The library blocks themselves are unchanged.
- When several files are rebuilt in one go, they are rebuilt in setup order, so the working style draws on the renewed organisation and project files.
- Personal profiles of every kind are now named the same way: the owner's short code directly before the language code, whatever name or pseudonym the content uses. The owner's three organisation profiles were renamed to match, and the store check applies the rule to every kind of profile.
- The quality check accepts a trimmed block. Rules under a block's heading that were reworded, added or reordered are still flagged, and the repair offers to remove them, move them into the user's own free text, or restore the original order.

## [3.1.0] — 2026-11-29

### Added
- A Video Producer persona in German and English: keeps video production running from the idea to publication, puts content decisions forward as proposals, and asks instead of working on assumptions.
- A Corrections block in German and English: obvious typos in the user's input are corrected without asking, consistently wherever the text is used, and named on delivery.
- A Recommendations block in German and English: recommendations follow the style and goals described in the context, not general platform or industry advice.
- A private organisation profile in German.

## [3.0.1] — 2026-11-05

### Changed
- The private organisation profiles in German and English were updated.

## [3.0.0] — 2026-11-02

Brought up to GD.AI-Forge v3.0.0 standards.

### Added
- An English organisation profile, matching the German one in content, so a full setup in English no longer has to capture the organisation by interview.
- A check of the profile stores on request: missing or invalid header fields, a filename that does not match the profile's language, a misplaced owner code, a heading or description left in a block or persona, and profiles without a counterpart in another language.
- Fixed introductory sentences for the working style and the project file are now stated word for word, so they can be written and checked; other languages use a faithful translation.
- When the language is asked at the start, the question names the languages in which ready-made profiles exist, for each kind of profile the run will use, and says what choosing another language means. When the language is not asked, the same consequences are stated once before the work begins and are not repeated later in the run.
- Every rule block and every persona now records its name in its library header, and every rule block also a short description of what it covers; both are shown when the user chooses.
- The quality check now flags a second top-level heading in the working style, a block's library description or a persona's name copied into it, and a rule block mounted only in part or at the wrong heading level. In the project file it flags anything copied over from the organisation file that is only meant to be followed. Block rules copied word for word into free text are pointed out as an advisory.
- A single-file run now settles its language in a fixed order: a language named in the request, then the language of existing files, then a question. A language named while declining a proposal counts as the answer. If the chosen language differs from the existing files, the user is warned that the set would mix languages and can keep the existing language, choose another, or stop. Once all three files exist after such a run, the cross-file check runs as well.
- Any of the three files can be rebuilt whole, in the same or in another language, when the quality check offers it for a mixed set or the user asks for it; the old file serves only as a reminder, nothing is copied or translated, and no false mixed-language warning is given.
- When the organisation file is in another language than the project file, only the name and handle are taken over; role and governance are asked for in the project file's language.

### Changed
- A mounted rule block now appears as a sub-section under its own name, followed by its rules unchanged; a persona appears without a heading of its own. Library text and extra top-level headings no longer reach the produced file.
- Rule blocks are mounted whole only, and for each chosen block the user decides whether it belongs under behaviour or format. Asked for part of a block, the skill offers the whole block or writing the wanted rules as the user's own text.
- The project file now separates what it takes over from the organisation file (the person, the governance base, and a source link for each tool the project uses) from what it only follows while being written (handle rules, terminology, language conventions). The organisation's language section never decides which language a file is written in.
- A single file can now be created without an organisation file; only the full setup requires the organisation file first.
- A review of the whole set reports a language mix first and holds back repairs on the differing files until the user has decided.
- Reviews and repairs of existing files take the language of the file itself, read from its chapter headings; no language question is asked for them. Existing content is never translated to resolve a language mismatch, and a mix of languages the user agreed to is recorded as an open finding instead of being repaired.
- Review markers now have fixed owners and a fixed place next to the line they concern; a repair the user declines is marked at once and not offered again, and the repair loop stops after three rounds per file and reports what is still open.
- The management consultant persona now focuses on whether a conclusion follows from the evidence and which alternatives were weighed, which sets it apart from the other personas.
- The German organisation profile now gives the owner's handle in the stakeholder table, and its language section states writing conventions and the language of its publications, not the language of the context files.
- The documents rule block now asks for the organisation's design system only where the organisation context names one.

### Fixed
- The quality check is now described consistently: it never edits content and only sets markers for findings that stay open.
- The skill now states what it does not do: content work beyond the three files, storing personal style profiles, and changing its own profile stores.
- Terms are used consistently across all files.

## Legacy entries (pre-migration format)

### v1.x — Initial Builds

```
v1.0 = initial version
v1.1 = language rules made explicit — the skill's own files are English throughout with canonical language-neutral labels, each profile file is single-language and internally consistent, and output files follow the user's chosen (ideally the template's) language consistently across the whole file
v1.2 = profile stores filled: personas chief-of-staff and consultant-external added; working-rule blocks for Auftragsdisziplin, Entscheidungsvorbereitung, Methoden, Review, Schreibregeln, Schweizer Rechtschreibung and Unterlagen added; Schweizer Rechtschreibung reclassified as org-specific (regional sub-case) per canon-core; Review block's terminology reference made conditional so the universal block no longer depends on org-specific content
v1.3 = working-rule blocks for Recherche, Vorgehen and E-Mail-Abschiedsformeln added; the capitalisation rule now covers the semicolon as well as the colon
v1.4 = persona product-owner added to the catalogue
v1.5 = profile files renamed to English stems with a language suffix (block-<name>-<lang>.md, <persona>-<lang>.md) so a missing counterpart is visible in the store; personas challenge-partner and consultant-external merged into management-consultant (de/en); English counterparts added for the blocks scope-discipline, decision-preparation, methods, research, review, documents and working-steps
v1.6 = English counterparts added for the personas chief-of-staff and product-owner
v1.7 = block-writing-rules-en brought up to par with the German version: conjunction limit, paragraph length, opening phrases, filler and self-praise, empty intensifiers, borrowed grandeur, mechanical connectors, rule of three and attention-grabbing added; the two German-grammar-only entries deliberately left out
v1.8 = personal writing rules split out into a personal German block (abbreviation spacing, comma before und, capitalisation after colon and semicolon), since they deviate from standard German grammar and must not travel as general rules; rule-of-three entry added to the German block for parity with the English one
v1.9 = abbreviation entry in the personal German writing-rules block scoped: the deviation is the spacing alone, capitalisation follows Duden
v1.10 = abbreviation entry generalised: the no-space rule covers every multi-part abbreviation, the listed forms are examples only
v1.11 = SHAPE resolved in both method blocks: the five stages Surface, Hunt, Adjust, Paint and Engage are now stated with their purpose, so the entry no longer points at an acronym the reader cannot expand
v1.12 = English counterpart added for the e-mail sign-off block, with formulas fitted to English usage rather than translated; both sign-off blocks marked as personal, since the convention is the author's and not a general rule
v1.13 = class line corrected in all 20 blocks: a block is available for selection, it does not travel into every working_style. F2 chooses which blocks fit, per section-blocks.md, and only the chosen block travels verbatim. block-working-steps reframed and renamed to block-iterative-working, since the entries describe iterative work rather than a personal preference
v1.14 = German writing-rules block brought level with the English one: entries for borrowed grandeur and mechanical connectors added, with „nicht zuletzt“ moved out of the empty-intensifiers entry where it was misfiled; both language versions now carry ten matching entries
```

---

### v2.x — Language-led profiles

```
v2.0 = output language settled once at the start and every profile follows it: personas, rule blocks and organisation profiles are offered only in that language; when no persona matches, a new one is built with the user; a rule block missing in that language is reported and left out instead of being mixed in or translated; a single-file run takes the language from the existing files, or asks when there are none or they differ. Every profile now declares its language in a header that never reaches the produced files, and a binding naming scheme covers all profiles, including a marker for blocks that hold one person's own convention; the organisation profile was renamed to match it. The quality check now flags any mounted profile in the wrong language. Outdated examples that named removed profiles corrected
v2.1 = rule blocks are chosen by the user from everything available in the output language, with no automatic preselection. Every profile header now also records the profile's reach and whether it is private; private profiles stay fully usable and are only marked for removal before the skill is published. The reach statement was moved out of the rule blocks' own text, so it can no longer end up in a produced file. When run on its own, the quality check now takes the language of the reviewed file as its yardstick
```
