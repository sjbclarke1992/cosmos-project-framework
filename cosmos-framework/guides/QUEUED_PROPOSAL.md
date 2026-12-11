# Guide: QUEUED_PROPOSAL.md

> **Framework file.** Edit it only to make a decided change to the framework itself -- rarely, and
> never casually. Project work, preferences and anything that grows with the project belong in the
> project's own files. To change one of these rules for one project, add a patch instead.

**The file:** `docs/project/work/QUEUED_PROPOSAL.md`. **Created:** at start, if missing.
**Read:** the summaries, for product work (INIT section 2).

## What it is for

Designs the owner has approved to be built, in the order they will be built. Only the owner's
approval puts anything here.

## How to keep it

- Entries are numbered soonest first: `## 1.` is next.
- **A new entry goes where its urgency puts it**, as the owner says, not always at the bottom.
  Renumber the entries below it.
- Each entry carries the plan, or links to its detail file in `proposals/`, and says when and by
  whom it was approved.
- **When `NEXT_PROPOSAL.md` is clear,** the Planner moves entry `## 1.` into it and renumbers the
  rest up by one (`ROLES.md`).
- **When `NEXT_PROPOSAL.md` is locked by a build in progress,** new approved work is added here
  instead, in its place.
- The Actor never moves entries.

## Starting text

~~~markdown
> Guide: `cosmos-framework/guides/QUEUED_PROPOSAL.md` -- read it before changing this file.

# Queued proposals

Approved to build, soonest first. Nothing queued.
~~~
