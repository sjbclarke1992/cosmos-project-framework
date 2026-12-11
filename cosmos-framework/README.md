# cosmos-framework/

> **Framework file.** Edit it only to make a decided change to the framework itself -- rarely, and
> never casually. Project work, preferences and anything that grows with the project belong in the
> project's own files. To change one of these rules for one project, add a patch instead.

The rules. Every project that uses the framework reads these files, and nobody edits them inside a
project: upgrading to a new version means replacing this folder whole.

Start at `INIT.md`. What is here:

- `INIT.md` -- the start-up sequence every session runs: a shared core, then branches by task.
- `WORKING-RULES.md` -- rules every session follows from its first message.
- `COMMANDS.md` -- every keyword, what it does, and whether it can change the product.
- `ROLES.md` and `PIPELINE.md` -- the two roles, and how work goes from idea to built.
- `COORDINATION.md` -- how several writers share one project without overwriting each other.
- `TESTING.md`, `CLEANUP.md`, `KNOWN-ISSUES.md` -- checking a build, tidying the records, and traps.
- `SETUP.md` -- setting up a new project, in its first session.
- `MIGRATION-GUIDE.md` -- moving an existing project onto the framework without losing anything.
- `guides/` -- one guide per project file, holding that file's starting text.
- `RESEARCH.md` -- research, and handing work to other agents, read only when needed.
- `modules/` -- optional parts: briefs, loops.
- `tools/` -- the start check, the lock check, their tests, and the release fingerprints script.
- `CHANGELOG.md` -- what changed in each version.
- `LICENSE` -- the framework's licence, kept with it in every copy.
