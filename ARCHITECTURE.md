# Technical Architecture GD.Context-Mason

## Overview

GD.Context-Mason guides a user through creating, maintaining and reviewing the three files that give an AI its working context: `context_organization.md`, `context_project.md` and `working_style.md`. This document describes how the skill is built and what each file is for. It is based on version v5.2.2.

The skill separates three kinds of files:

- **Procedure** (`SKILL.md`, `agents/`): what the skill does, step by step.
- **Rules** (`references/`): what a correct result looks like. These files are read, never executed.
- **Finished content** (`profiles-*`): texts that are copied into the user's files without changes. On the user's choice they are translated into another language.

## File Structure

```
gd-context-mason/
├── SKILL.md                          Orchestration, routing and global rules
├── CHANGELOG.md                      Version history
├── agents/
│   ├── create-organization-agent.md  Creates context_organization.md
│   ├── create-project-agent.md       Creates context_project.md
│   ├── create-style-agent.md         Creates working_style.md
│   ├── persona-agent.md              Selects or builds the persona
│   ├── review-agent.md               Checks the files
│   └── maintenance-agent.md          Repairs and maintains the files
├── references/
│   ├── canon-core.md                 Rules shared by all files
│   ├── structure-organization.md     Structure of context_organization.md
│   ├── structure-project.md          Structure of context_project.md
│   ├── structure-working-style.md    Structure of working_style.md
│   ├── persona-framework.md          Structure of a persona
│   ├── section-blocks.md             Libraries, categories and elements of rules
│   ├── project-storage.md            Storing the files and the project instruction
│   └── skill-package.md              Offer and build of a new skill package
├── profiles-org/                     Organisation profiles (extendable)
│   ├── README.md                     Purpose and rules of this folder
│   └── <org-profile>-<lang>.md
├── profiles-persona/                 Personas (extendable)
│   └── <persona>-<lang>.md
└── profiles-working-rules/           Libraries of rules (extendable)
    ├── <category>-<lang>.md           General library of a category
    └── <category>-<owner>-<lang>.md   Personal library of a category
```

## Files and Their Purpose

### Root

| File | Purpose | Read when |
| --- | --- | --- |
| `SKILL.md` | Holds the rule for working with the user, the order of the whole setup, the output language rule, the routing to the agent files and the fallback. It holds no rules for writing, checking or repairing a project file itself. | On every invocation |
| `CHANGELOG.md` | Records what changed in each version. | Never at runtime |

### Agent files

| File | Purpose | Read when |
| --- | --- | --- |
| `create-organization-agent.md` | Creates the organisation file. It adopts a finished profile and adapts it on request, translates a profile that exists only in another language, or develops the file together with the user, chapter by chapter. | First step of a setup, or when only this file is requested |
| `create-project-agent.md` | Creates the project file. It derives what the organisation file and the information the user has already shared say, and asks only for the rest, one section per message. On request it derives a section from the conversation and from sources the user names. | Second step of a setup, or when only this file is requested |
| `create-style-agent.md` | Creates the working style file from a persona, from rules the user chooses category by category, and from the user's own text. | Third step of a setup, or when only this file is requested |
| `persona-agent.md` | Offers the finished personas, recommends one where a project file exists, or builds a new one with the user, one dimension per message. | Read for the persona chapter of the working style |
| `review-agent.md` | Checks each file and the complete set, and names what it finds in the conversation. It never changes content and writes nothing into a file. | After each file is created, or on request |
| `maintenance-agent.md` | Repairs findings, keeps existing files up to date and changes single entries on request. | After a review with findings, or on request |

### Reference files

| File | Purpose | Read by |
| --- | --- | --- |
| `canon-core.md` | Rules for all files: language and translation, frontmatter, what belongs where, the rule that a file describes the current reality only, and the header and names of profile files. | All authors, review and maintenance |
| `structure-organization.md` | Chapters of the organisation file, and what the project file may derive from it. | Organisation and project author, review, maintenance |
| `structure-project.md` | Chapters of the project file. | Project author, review, maintenance |
| `structure-working-style.md` | Chapters of the working style file and how its content is put together. | Style author, review, maintenance |
| `persona-framework.md` | The five dimensions and the form of a persona. | Persona agent, review |
| `section-blocks.md` | How a library of rules is written, which categories exist, and how chosen elements are added to a file. | Style author, review, maintenance |
| `project-storage.md` | Where the three files are stored, how existing files are found and offered for an update, the text of the project instruction in German and English, and how it is added to the project. | All authors, and `SKILL.md` at the end of a setup |
| `skill-package.md` | What counts as new in a run, the offer of a new skill package at the end of a run, how chosen entries are filed, and how the package is built and delivered. | `SKILL.md` at the end of a run, and the agent files that note new entries |

## Extendable Files

The three `profiles-*` folders are collections. The skill offers their files to the user for selection, so a new file is available without changes to the skill's instructions. The single files are therefore not listed here.

### Common rules

Every profile file starts with a header between two `---` lines. The header is used for selection and checks and is never copied into the user's file.

| Field | Content | Required in |
| --- | --- | --- |
| `language` | Language code, for example `de` or `en` | All profiles |
| `class` | `universal` for a persona, `org-specific` for an organisation profile | Personas and organisation profiles; never a library |
| `private` | `true` if the profile is its publisher's own and is removed before publication. `true` is the only valid value; a profile without the field is not private. | Personal libraries; otherwise optional, private profiles only |
| `example` | `true` if an organisation profile is an example that shows what a profile looks like. An example is never adopted. `true` is the only valid value. | Optional, example organisation profiles only |
| `title` | Name shown for selection; for a library the name of its category, which becomes the heading in the user's file | Personas and libraries |
| `description` | One or two sentences on what the library holds | Libraries |

- Each file is written in one language. Another language version is a separate file with the same name and a different language code.
- File names are in English, in lowercase and with hyphens. The language code is always last.
- A personal profile carries a short owner code directly before the language code, for example `<category>-<owner>-<lang>.md`. An organisation profile carries an owner code only on explicit request.

### Libraries of rules

A library holds the rules and methods of one category in one language for `working_style.md`. A single rule or method is an element. A library is general or personal; a personal one holds one person's own conventions.

- **File name:** `<category>-<lang>.md` for a general library, `<category>-<owner>-<lang>.md` for a personal one
- **Categories:** Collaboration, Quality, Methods, Committee Documents, Language and Writing, and Tools. Further categories can be added.
- **Content:** only the elements, without a heading and without the description. Each element is one bullet that opens with a bold label.
- **Use:** the user chooses single elements, one category per message. All chosen elements of a category stand under one heading with the name of the category, under Behaviour or Format. A category from which nothing is chosen is left out. The wording of an element is not changed.

```
---
language: en
title: "Committee Documents"
description: "Rules for documents that go to a committee or prepare its decisions."
---

- **Speaker notes:** none, when the documents go to the committee in advance.
```

### Personas

A persona describes the role the AI takes towards the user.

- **File name:** `<persona>-<lang>.md`
- **Content:** one sentence that names the role, then three to five bullets that cover five dimensions: baseline stance, initiative, focus, justification and relationship. No heading.
- **Class:** always `universal`
- **Use:** a persona is copied as a whole. Where a project file exists, the skill recommends one persona and gives the reason. If none fits, the user builds one with the skill.

### Organisation profiles

An organisation profile is a finished `context_organization.md`.

- **File name:** `<org-profile>-<lang>.md`
- **Content:** the complete file with the heading `# Context: Organization` in the language of the profile and the chapters Terminology, Stakeholders, Language, Tools and Source Links. The header also holds the date of the last update.
- **Use:** the profile is copied as a whole. On request, single entries are then adapted in the project's file; the profile in the skill stays unchanged. A profile that exists only in another language can be translated for the project. If no profile fits, the file is developed together with the user. An example profile is never adopted; its matching chapter is shown on request while the file is developed.

### Adding own content

At the end of a run, the skill offers once to put what was newly developed or translated in that run into a new skill package: an organisation profile, a persona, and rules or methods. The user chooses the entries. The package holds the installed skill plus the chosen entries and comes with upload instructions; version and history stay unchanged. The skill never changes the installed skill itself.

## How It Works Together

1. `SKILL.md` settles the output language.
2. The organisation file is created first, because the project file derives from it.
3. The project file follows.
4. The working style file comes last. Its author hands the persona over to `persona-agent.md`.
5. `review-agent.md` checks each file directly after it is created, and the complete set at the end.
6. The review passes findings to `maintenance-agent.md`, which repairs them and returns the file for a new check. After three rounds per file the loop ends.
7. In a project with a coordinator, the skill shows the project instruction from `project-storage.md` and has it added to the project after the user's approval.
8. If something was newly developed or translated in the run, the closing message ends with the offer of a new skill package from `skill-package.md`.

Every handover stays in the conversation with the user: the named agent file is read and its steps are carried out there. One file including its review is one step, and the next file starts only after the user's go-ahead. A user can also create, refresh, review or repair a single file. Only the agent file concerned is then read.

## Fixed Rules

These rules apply to every change to the skill:

- The skill works through one step per message, asks at most one question and then waits. Nothing is written to a file before the user has seen and approved the text. No flow or step order of the skill overrides this stop.
- No subagent is started for a step that involves the user.
- `SKILL.md` only coordinates. The rules for writing, checking and repairing a project file live in the agent files.
- If an agent file is not available, the skill stops and tells the user. No other part takes over silently.
- The review never changes content, and repairs run only through `maintenance-agent.md`.
- Content from the `profiles-*` folders is never reworded or reordered when it is copied. It is translated only on the user's choice, and the translation is shown and approved before it is written. An adopted organisation file may be adapted afterwards in the project, on the user's request.
- A project file uses one language throughout. Profiles in this language are copied unchanged; profiles in another language are offered only for translation.
- The three context files describe the current reality only. Nothing is written into them about missing or planned content, and what a review finds is named in the conversation only.
- A rule is defined in one reference file only. Other files refer to it.
- No existing context file is overwritten without the user's consent.
- Existing project instructions are never replaced or changed. The skill only adds to them.
- The skill never changes the installed skill. New profiles reach it only through a package that the user uploads.
- Profiles with `private: true` are removed before publication. The skill sets this field only on explicit request.
