# profiles-org

Store for finished `context_organization.md` files — one per organisation, each a 1:1
product. The organisation author (F6) offers the ways that exist, and the user chooses:
adopt a real profile in the output language (its body is copied from here unchanged, the
library header fields stay behind), translate a real profile where none exists in the
output language, or develop the file together. A translation goes into the project's file; the profile in
this store stays unchanged.

A finished org file follows the skeleton in `references/structure-organization.md`, is
named `<org-profile>-<lang>.md` (or `<org-profile>-<owner>-<lang>.md` for a person's own
organisation profile), and carries a library header with `language` and `class` (per
`references/canon-core.md` → 7. Profile files).

Two optional header fields exist; each is present only where it applies, with `true` as
its only value:

- `example: true` marks an example profile. It shows what a profile looks like and is never
  adopted into a project, in whole or in part.
- `private: true` marks a profile that its publisher removes before the skill is
  published. A profile without the field is not private.

**New profiles.** An organisation file that was developed together or translated can
become a profile of this store: at the end of the run the skill offers a new package (per
`references/skill-package.md`), and an explicit request for a new profile counts as
acceptance. The package is a complete skill package that holds the installed skill plus
the new profile; the installed skill itself is not changed. A new profile carries neither
`example` nor `private`, unless the user explicitly asks for a private profile. A
translated profile keeps the filename of its original with the new language code, and it
is private if its original is.
