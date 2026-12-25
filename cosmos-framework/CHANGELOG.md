# Changelog

> **Framework file.** Edit it only to make a decided change to the framework itself -- rarely, and
> never casually. Project work, preferences and anything that grows with the project belong in the
> project's own files. To change one of these rules for one project, add a patch instead.

What changed in each version of the framework, newest first. After an upgrade, read the entries
since your last version: each says what changed, and whether any project file should be looked at.
Project files are never changed by an upgrade (`INIT.md`, section 1).

---

## 1.1.0 -- lettered points, and a complete ZIP

- **A reply's own points are lettered, not numbered.** Point c of a reply is
  **R2026-03-04T14:10:05Z.c**, so "c: yes" answers a point of the latest reply and "24: yes" always
  answers an open point. The setup questions are lettered too (`WORKING-RULES.md`, section 3;
  `INIT.md`, section 3; `SETUP.md`; `guides/DECISIONS.md`).
- **Replies call an open point by its number alone,** and in words: "**24**, which payment provider to
  use". The project's files keep writing "open point 24" (`WORKING-RULES.md`, section 3; `INIT.md`,
  section 3).
- **Fixed: the 1.0.0 ZIP left out six framework files** -- `README.md`, `LICENSE` and
  `.gitattributes` in `cosmos-framework/`, and the `README.md` in each of `guides/`, `modules/` and
  `tools/` -- so the start check reported them missing. Replacing `cosmos-framework/` whole, as every
  upgrade does, puts them back.
- **Project files to look at:** none has to change. Ids already written with a number, such as
  "R2026-03-04T14:10:05Z.3", stay as they are. If the project has patches to `WORKING-RULES.md` or
  `INIT.md` for these rules, retire them (`guides/PATCHES.md`).

## 1.0.0 -- first version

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
- **Reply ids.** Every reply to the owner opens with an id: `R` and the date and time it was
  written, in UTC, as in **R2026-03-04T14:10:05Z**. Point 3 of it is **R2026-03-04T14:10:05Z.3**, so
  the owner can answer any reply, or any part of one, by name, even with several sessions running
  (`WORKING-RULES.md`, section 3). A reply calls an open point "open point 24", never a bare number.

