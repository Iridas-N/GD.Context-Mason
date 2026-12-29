# project-storage

Where the three context files are stored in a project, and the project instruction that
makes every thread read them.

This file covers storage and the project instruction only. It says nothing about the
content of the three files (see the structure guidelines) and nothing about approving a
text before it is written (see `SKILL.md` → Working with the user).

## Contents
- Two kinds of project
- Storing a file
- The project instruction
- Fallback

---

## Two kinds of project  [Low freedom]

Recognise the kind of project yourself; never ask the user for it.

| Kind | How to recognise it | Where the files go |
|---|---|---|
| Project with a coordinator | the folder `/mnt/project-files/` exists | `/mnt/project-files/project_context/` |
| Classic project | a project without that folder, in which files can be stored | the path `project_context/` |
| Unknown, or no project | neither applies | not stored: the file is output (see Storing a file, step 3) |

The path is the same in both kinds of project: `project_context/`. If the system adds a
prefix such as `claude/` itself, accept it and name the actual location; the skill never
creates such a prefix.

---

## Storing a file  [Low freedom]

Run these steps **once per file**, when an author is about to write the first approved text
of a context file. They are not repeated for each section: later sections of the same file
go to the place settled here. The steps never replace the approval of the text itself.

1. **Look for existing context files.** Check whether `context_organization.md`,
   `context_project.md`, or `working_style.md` already exist in the project. If so, name
   their location and offer to update them there. This is one message with one question;
   wait for the answer.
2. **If none are found, or the user declines the update:**
   - **Classic project:** check where files can be stored, and store the file under the
     path `project_context/`.
   - **Project with a coordinator:** store the file in
     `/mnt/project-files/project_context/`.
3. **If storing is not possible,** output the file with short instructions on what the user
   has to do with it. This includes a declined update whose file already lies at the target
   path, because storing would overwrite it. When a file is developed section by section
   and cannot be stored, collect the approved sections and output the whole file at the
   end.
4. **Name where the file is now** — the actual location, in one sentence.

A location settled for one file of the set holds for the other files of the same run: for
them, step 1 does not ask again, and files stored earlier in the same run do not count as
existing files. A file that already existed there before the run is still overwritten only
with the user's consent; if the user declined the update in step 1, that file is not
overwritten and the new file is output as in step 3.

✅ Correct: "Your three context files are already in `docs/`. Shall I update them there?"
✅ Correct: `/mnt/project-files/` exists and holds no context files → the file is stored as `/mnt/project-files/project_context/working_style.md`, without asking which kind of project this is.
✅ Correct: in a classic project the file is stored as `project_context/working_style.md`. If the system adds a prefix such as `claude/` itself, accept it and name the actual location.
❌ Wrong: `project_context/context_project.md` exists and is replaced without a word.
❌ Wrong: storing under `claude/project_context/` — the prefix is never created by the skill.
❌ Wrong: "The file is in your project" after storing has failed.

---

## The project instruction  [Low freedom]

**When.** Supply it in a project with a coordinator, once all three files are complete and
stored: at the end of a whole-project run, or of the single-file run that completes the
set. Supply it also whenever the user asks for the project instruction in such a project.
In a classic project or without a project, no instruction is supplied; if the user asks
for one there, say that it only exists for projects with a coordinator.

**What.** Output the text below in the language of the context files, in a block that can
be copied, together with this explanation in the user's language:

1. Insert it under Project settings > General > Project instructions.
2. Add it to an existing instruction; do not replace that instruction.
3. It takes effect in new threads only. Threads already running do not receive it.
4. Link: https://code.claude.com/docs/en/claude-projects

The skill does not enter the instruction into the project settings; the user does.

**The text is a verbatim product**, like the profiles: it is output word for word and never
reworded. That is why the German version stands in this otherwise English file. For context
files in another language, output a faithful translation; paths and filenames stay
unchanged.

German text:

```
Lies vor jeder Arbeit die drei Dateien in `/mnt/project-files/project_context/`: `context_organization.md`, `context_project.md` und `working_style.md`. Sie beschreiben die Organisation, das Projekt und die Arbeitsweise. Halte dich in jeder Antwort daran.

`working_style.md` gilt auch für Aufträge, die der Koordinator weitergibt. Verlangt ein solcher Auftrag mehrere Schritte oder ein fertiges Ergebnis, ohne dass der Nutzer das selbst gewünscht hat, gilt die Arbeitsweise.

Koordinator: Gib den Wunsch des Nutzers unverändert weiter und ergänze keine eigenen Arbeitsschritte.
```

English text:

```
Before starting any work, read the three files in `/mnt/project-files/project_context/`: `context_organization.md`, `context_project.md` and `working_style.md`. They describe the organisation, the project and the way of working. Keep to them in every reply.

`working_style.md` also applies to tasks handed over by the coordinator. If such a task asks for several steps or a finished result without the user having asked for it, the working style applies.

Coordinator: pass on the user's request unchanged and add no work steps of your own.
```

**Other location.** If the files were updated at another location (Storing a file, step 1),
replace the path in the text by that location. Nothing else in the text changes.

✅ Correct: German context files in `/mnt/project-files/project_context/` → the German text, unchanged, in a copyable block, followed by the four points of the explanation.
❌ Wrong: "Replace your project instruction with this text."
❌ Wrong: outputting the instruction in a classic project because all three files exist.

---

## Fallback  [Low freedom]

- The kind of project cannot be recognised, or there is no project: do not guess a path.
  Output the file with instructions (Storing a file, step 3) and supply no project
  instruction.
- A storing attempt fails: say so, name what failed, and output the file with instructions.
  Never claim that a file is stored when it is not.
