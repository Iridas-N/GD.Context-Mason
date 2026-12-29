# GD.Context-Mason

Claude skill that gives your projects a solid context, so you don't have to explain yourself in every chat.

## Download

- [English](https://github.com/Iridas-N/GD.Context-Mason/releases/latest/download/gd-context-mason-en.skill)
- [Deutsch](https://github.com/Iridas-N/GD.Context-Mason/releases/latest/download/gd-context-mason-de.skill)

Both packages contain the same skill. They differ in the language of the personas and rules, so install only one of them.

## How it works

Without context, every chat starts from zero: Who you are, what the project is about, how you like to work. GD.Context-Mason puts these answers into three files, one for each question.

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

**On a team account:** We recommend that an admin installs the skill under Organization settings > Plugins & skills and makes it available there. Everyone in the team can then use it. If the admin allows it, you can also install it yourself as described above, but then only your own account has it.

Menus can change. The help pages for [single users](https://support.claude.com/en/articles/12512180-use-skills-in-claude) and [teams](https://support.claude.com/en/articles/13119606-provision-and-manage-skills-for-your-organization) are up to date.

**Updating:** Download the new package and upload it the same way. On a team account, an admin does this in the organization settings, so that everyone has the same version.

## First steps

Open a chat in the Claude project you want to set up and write, for example:

> Create the context files for this project with GD.Context-Mason. It is about introducing a new booking system in our company.

The more you say at the start, the less the skill has to ask. It then takes you through these steps:

1. **Language:** You choose the language of the files.
2. **Organisation:** You describe your organisation, see below.
3. **Project:** The skill takes over what it already knows and asks only for the rest.
4. **Working style:** You choose a persona for Claude and the rules that suit you.
5. **Check:** The skill checks that the three files fit together.

You can stop after any file and continue later. You can also ask for a single file, or have existing files checked or updated.

### Your organisation: Describe it once

There are two ways to get your organisation file:

- **Let Claude fill it in and update the skill (recommended).** You name sources such as your company's website, and the skill works out the file with you, chapter by chapter. At the end it offers a new skill package that contains your organisation. Install it like the first one. From then on, every new project can simply take the file over.
- **Fill it in yourself.** Write `context_organization.md` on your own and add it to your project. The [example](gd-context-mason/profiles-org/example-bikes-en.md) shows what it looks like. The skill can check it for you.

**In a team:** Anyone can create the organisation file, for example the admin, a manager or a colleague. An admin then has to update the skill in the organization settings with the new package. Only then is the same organisation file available to everyone.

### Projects with a coordinator

In these projects, the skill shows you a short text at the end and, once you approve it, has it added to your project instructions. What already stands there stays unchanged. Every new thread then reads the three files.

## Personas and rules

The skill comes with ready-made building blocks for your working style. You choose what suits you, and each text goes into your file word for word.

**A persona** describes the role Claude takes towards you:

| Persona | What it does |
|---|---|
| Chief of Staff | Prepares documents so that decision-makers can discuss and decide |
| Game Designer | Helps turn an idea into a workable game concept |
| Loremaster | Keeps an invented world coherent as it grows |
| Management Consultant | Tests claims and puts worked-out proposals on the table |
| Product Owner | Turns expectations into ordered requirements from the customer's view |
| Video Producer | Keeps video production running from the idea to publication |

**Rules** come in six categories: Collaboration, Quality, Methods, Committee Documents, Language and Writing, and Tools.

**Your own personas and rules:** If nothing fits, the skill develops them with you. As with your organisation, you can put them into a new skill package at the end and use them in every project. In a team, an admin has to update the skill with this package here too, so that everyone can use them.

Do you have a persona or a rule that would help others too? Suggest it through the [issue forms](https://github.com/Iridas-N/GD.Context-Mason/issues/new/choose).

## Documentation

- [Architecture](ARCHITECTURE.md): How the skill is built and what each file is for

## Feedback

Report a bug or suggest an improvement through the [issue forms](https://github.com/Iridas-N/GD.Context-Mason/issues/new/choose). You can write in English or German.

## Licence

GD.Context-Mason is licensed under the [Apache License 2.0](LICENSE). You may use, change and share it, also commercially, as long as you keep the author's [notice](NOTICE).

The context files you create with the skill are yours. You may use and share them without the notice, even if they contain personas or rules from the skill.

Copyright 2026 Steffen Eisenmann
