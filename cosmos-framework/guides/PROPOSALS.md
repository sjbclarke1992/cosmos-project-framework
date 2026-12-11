# Guide: PROPOSALS.md

> **Framework file.** Edit it only to make a decided change to the framework itself -- rarely, and
> never casually. Project work, preferences and anything that grows with the project belong in the
> project's own files. To change one of these rules for one project, add a patch instead.

**The file:** `docs/project/work/PROPOSALS.md`, with one detail file per proposal in
`docs/project/work/proposals/`. **Created:** the file at start, if missing; the folder with the first
proposal. **Read:** the summaries, for planning and product work (INIT section 2).

## What it is for

Designs nobody has agreed to build yet. Writing one is planning, not a promise. A proposal can wait
here as long as it is useful, or be dropped.

## How to keep it

- **"propose"** or **"write a proposal"** from the owner means: write the design up here (`ROLES.md`).
- **The summary here** is one short section per proposal: a heading, a paragraph on what it is and
  why, anything flagged on review, and a link to its detail file.
- **When the owner approves a proposal to be built**, the Planner moves it to `QUEUED_PROPOSAL.md`
  and removes its summary here. When it is built, its detail file is deleted: the handoff log
  entry and the archived plan replace it.
- **A dropped proposal** is removed, with a line in `THOUGHT_TREE.md` under "Parked" if it may come
  back.
- When a proposal is built, the TODO items it covered become `REVIEW [ ]`, not deleted.

## The detail file

`proposals/<short-name>.md`:

~~~markdown
# Proposal: Title

One paragraph: what it is, and why.

## A group of work
### A task
What to build, the choices already made, and any shapes that save guesswork -- a data layout, a
sketch, an outline. Enough to build without guessing; not so exact that it must be rewritten when
something nearby changes.

## Another group (or just `## Task` when there are no groups)
### A task
Deferred -- not part of this proposal's build.
~~~

- `##` is a group of work that can be checked on its own; `###` is one buildable task in it.
- Say plainly which parts are deferred.

## Starting text

~~~markdown
> Guide: `cosmos-framework/guides/PROPOSALS.md` -- read it before changing this file.

# Proposals

Designs not yet approved to build. Detail files are in `proposals/`.
~~~
