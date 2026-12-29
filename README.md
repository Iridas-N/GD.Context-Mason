# GD.Context-Mason

Claude skill that gives your projects a solid context, so you don't have to explain yourself in every chat.

> **Status:** The first public release is in preparation. The downloads work as soon as it is published.

## Download

- [English](https://github.com/Iridas-N/GD.Context-Mason/releases/latest/download/gd-context-mason-en.skill)
- [Deutsch](https://github.com/Iridas-N/GD.Context-Mason/releases/latest/download/gd-context-mason-de.skill)

Both packages contain the same skill. They differ in the language of the personas and rules, so install only one of them.

## How it works

Without context, every chat starts from zero: who you are, what the project is about, how you like to work. GD.Context-Mason puts these answers into three files, one for each question.

| File | Answers | So you no longer have to explain |
|---|---|---|
| `context_organization.md` | Where do I work? | your organisation, its terms, contacts, language and tools |
| `context_project.md` | What is this about? | your role, the goal, the scope, the rules and the sources of the project |
| `working_style.md` | How do we work together? | how Claude should think, behave and write |

The files are stored in your Claude project, so new chats can start from them.

**Why three files and not one?** Because they change at different times. The organisation file fits every project in the same organisation, and the working style goes with you. Only the project file is new each time.

You don't write the files yourself. The skill asks one question at a time, makes proposals and shows you every section before it is saved. At the end it checks that the three files fit together.

## Installation

1. Download the package in your language. The language only decides which ready-made personas, rules and examples you get. Your files can be in any language.
2. In Claude, turn on code execution and file creation under Settings > Capabilities.
3. Open Plugins in the sidebar, click "Add", then "Upload plugin", and choose the downloaded file.

**On a team account:** we recommend that an admin installs the skill under Organization settings > Plugins & skills and makes it available there. Everyone in the team can then use it. If the admin allows it, you can also install it yourself as described above, but then only your own account has it.

Menus can change. The help pages for [single users](https://support.claude.com/en/articles/12512180-use-skills-in-claude) and [teams](https://support.claude.com/en/articles/13119606-provision-and-manage-skills-for-your-organization) are up to date.

**Updating:** download the new package and upload it the same way.

## Documentation

- [Architecture](ARCHITECTURE.md): how the skill is built and what each file is for

## Feedback

Report a bug or suggest an improvement through the [issue forms](https://github.com/Iridas-N/GD.Context-Mason/issues/new/choose). You can write in English or German.

## Licence

GD.Context-Mason is licensed under the [Apache License 2.0](LICENSE). You may use, change and share it, also commercially, as long as you keep the author's [notice](NOTICE).

Copyright 2026 Steffen Eisenmann
