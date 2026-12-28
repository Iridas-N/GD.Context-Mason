# Technical Architecture GD.Context-Mason

## Overview

GD.Context-Mason guides a user through creating, maintaining and reviewing the three files that give an AI its working context: `context_organization.md`, `context_project.md` and `working_style.md`. This document describes how the skill is built and what each file is for. It is based on version v3.3.0.

The skill separates three kinds of files:

- **Procedure** (`SKILL.md`, `agents/`): what the skill does, step by step.
- **Rules** (`references/`): what a correct result looks like. These files are read, never executed.
- **Finished content** (`profiles-*`): texts that are copied into the user's files without changes.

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
│   └── section-blocks.md             Structure of a building block
├── profiles-org/                     Organisation profiles (extendable)
│   ├── README.md                     Purpose and rules of this folder
│   └── <org-profile>-<lang>.md
├── profiles-persona/                 Personas (extendable)
│   └── <persona>-<lang>.md
└── profiles-working-rules/           Building blocks (extendable)
    └── block-<name>-<lang>.md
```

## Files and Their Purpose

### Root

| File | Purpose | Read when |
| --- | --- | --- |
| `SKILL.md` | Holds the order of the whole setup, the output language rule, the routing to the sub-agents and the fallback. It writes no project file itself. | On every invocation |
| `CHANGELOG.md` | Records what changed in each version. | Never at runtime |

### Sub-agents

| File | Purpose | Read when |
| --- | --- | --- |
| `create-organization-agent.md` | Creates the organisation file. It adopts a finished profile unchanged or captures the content in an interview. | First step of a setup, or when only this file is requested |
| `create-project-agent.md` | Creates the project file. It derives what the organisation file already says and asks only for the rest. | Second step of a setup, or when only this file is requested |
| `create-style-agent.md` | Creates the working style file from a persona, building blocks and the user's own text. | Third step of a setup, or when only this file is requested |
| `persona-agent.md` | Offers a finished persona or builds a new one with the user. | Called for the persona chapter of the working style |
| `review-agent.md` | Checks each file and the complete set, and marks findings. It never changes content. | After each file is created, or on request |
| `maintenance-agent.md` | Repairs findings and keeps existing files up to date. | Called by the review, or on request |

### Reference files

| File | Purpose | Read by |
| --- | --- | --- |
| `canon-core.md` | Rules for all files: language, frontmatter, what belongs where, markers, and the header and names of profile files. | All authors, review and maintenance |
| `structure-organization.md` | Chapters of the organisation file, and what the project file may derive from it. | Organisation and project author, review, maintenance |
| `structure-project.md` | Chapters of the project file. | Project author, review, maintenance |
| `structure-working-style.md` | Chapters of the working style file and how its content is put together. | Style author, review, maintenance |
| `persona-framework.md` | The five dimensions and the form of a persona. | Persona agent, review |
| `section-blocks.md` | How a building block is written, and how it is added to a file. | Style author, review |

## Extendable Files

The three `profiles-*` folders are collections. The skill offers their files to the user for selection, so a new file is available without changes to the skill's instructions. The single files are therefore not listed here.

### Common rules

Every profile file starts with a header between two `---` lines. The header is used for selection and checks and is never copied into the user's file.

| Field | Content | Required in |
| --- | --- | --- |
| `language` | Language code, for example `de` or `en` | All profiles |
| `class` | `universal`, or `org-specific` if it only fits one organisation | All profiles |
| `private` | `true` if the profile is personal and is removed before publication, otherwise `false` | All profiles |
| `title` | Name shown for selection; for a building block also its heading in the user's file | Personas and building blocks |
| `description` | One or two sentences on what the block covers | Building blocks |

- Each file is written in one language. Another language version is a separate file with the same name and a different language code.
- File names are in English, in lowercase and with hyphens. The language code is always last.
- A personal profile carries a short owner code directly before the language code, for example `block-<name>-<owner>-<lang>.md`.

### Building blocks

A building block is a reusable set of working rules for `working_style.md`.

- **File name:** `block-<name>-<lang>.md`
- **Content:** only the rules, without a heading and without the description. Usually a bullet list, with one rule per bullet.
- **Scope:** one topic and one class per block. Universal and organisation-specific rules go into separate blocks.
- **Use:** the user chooses the blocks and their place under Behaviour or Format. Single rules of a bullet list can be left out. The remaining text is not changed.

```
---
language: en
class: universal
private: false
title: "Documents"
description: "A thematic block for documents that go to a committee."
---

- **Speaker notes:** none, when the documents go to the committee in advance.
```

### Personas

A persona describes the role the AI takes towards the user.

- **File name:** `<persona>-<lang>.md`
- **Content:** one sentence that names the role, then three to five bullets that cover five dimensions: baseline stance, initiative, focus, justification and relationship. No heading.
- **Class:** always `universal`
- **Use:** a persona is copied as a whole. If none fits, the user builds one with the skill. It then stays in the user's own file.

### Organisation profiles

An organisation profile is a finished `context_organization.md`.

- **File name:** `<org-profile>-<lang>.md`
- **Content:** the complete file with the heading `# Context: Organization` in the language of the profile and the chapters Terminology, Stakeholders, Language, Tools and Source Links. The header also holds the date of the last update.
- **Use:** the profile is copied as a whole.

## How It Works Together

1. `SKILL.md` settles the output language.
2. The organisation file is created first, because the project file derives from it.
3. The project file follows.
4. The working style file comes last. Its author calls `persona-agent.md` for the persona.
5. `review-agent.md` checks each file directly after it is created, and the complete set at the end.
6. The review passes findings to `maintenance-agent.md`, which repairs them and returns the file for a new check. After three rounds per file the loop ends.

A user can also create, refresh, review or repair a single file. `SKILL.md` then calls only the sub-agent concerned.

## Fixed Rules

These rules apply to every change to the skill:

- `SKILL.md` only coordinates. It never writes, checks or repairs a project file itself.
- If a sub-agent is not available, the skill stops and tells the user. No other part takes over silently.
- The review never changes content, and repairs run only through `maintenance-agent.md`.
- Content from the `profiles-*` folders is never reworded, reordered or translated.
- A project file uses one language throughout. Only profiles in this language are offered.
- A rule is defined in one reference file only. Other files refer to it.
- Profiles with `private: true` are removed before publication.
