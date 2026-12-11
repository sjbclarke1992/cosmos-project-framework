# cosmos-framework/modules/

> **Framework file.** Edit it only to make a decided change to the framework itself -- rarely, and
> never casually. Project work, preferences and anything that grows with the project belong in the
> project's own files. To change one of these rules for one project, add a patch instead.

Optional parts of the framework, switched on by listing them under "Modules switched on" in a
project's `docs/project/settings/PROJECT.md`. Each folder has a `MODULE.md` saying what the module
adds, and what it adds to start-up (INIT section 1 reads it).

- `briefs/` -- one brief per conversation, so a conversation can carry on from another session or
  machine.
- `loops/` -- `REPEAT-ACTION`: building the approved queue one item after another.
