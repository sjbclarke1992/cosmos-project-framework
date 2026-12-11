# Changelog

> **Framework file.** Edit it only to make a decided change to the framework itself -- rarely, and
> never casually. Project work, preferences and anything that grows with the project belong in the
> project's own files. To change one of these rules for one project, add a patch instead.

What changed in each version of the framework, newest first. After an upgrade, read the entries
since your last version: each says what changed, and whether any project file should be looked at.
Project files are never changed by an upgrade (`INIT.md`, section 1).

---

## Unreleased

- **Reply ids.** Every reply to the owner opens with an id: `R` and the date and time it was
  written, in UTC, as in **R2026-03-04T14:10:05Z**. Point 3 of it is **R2026-03-04T14:10:05Z.3**, so
  the owner can answer any reply, or any part of one, by name, even with several sessions running
  (`WORKING-RULES.md`, section 3). A reply calls an open point "open point 24", never a bare number.
  No project file needs changing.

## 0.1.0 -- first version

- The start-up sequence (`INIT.md`), working rules, keywords, roles, the pipeline from idea to
  built, coordination between writers, testing, cleanup and known issues.
- Setup for a new project (`SETUP.md`), and a guide for moving an existing project onto the
  framework (`MIGRATION-GUIDE.md`).
- A guide for every project file, holding the text each file starts with; patches for changing a
  framework rule in one project.
- Research and delegation (`RESEARCH.md`), read only when a session researches or hands work out.
- Modules: briefs, loops.
- Tools, in bash and PowerShell: the start check, the lock check and its tests, and release
  fingerprints.
