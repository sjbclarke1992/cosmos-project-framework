# Guide: NEXT_PROPOSAL.md

> **Framework file.** Edit it only to make a decided change to the framework itself -- rarely, and
> never casually. Project work, preferences and anything that grows with the project belong in the
> project's own files. To change one of these rules for one project, add a patch instead.

**The file:** `docs/project/work/NEXT_PROPOSAL.md`, with past plans in
`docs/project/work/NEXT_PROPOSAL_ARCHIVE.md`. **Created:** the file at start, if missing; the archive
at the first build. **Read:** for product work (INIT section 2).

## What it is for

The plan for the next build: exactly what one `ACTION` will build, written down before anything is
changed, so a build interrupted half-way can be picked up again, and so the owner can see every choice
made along the way.

## What it holds

- **The plan**, in the proposal format (its guide: `PROPOSALS.md`), labelled with the point numbers
  from `OPEN_POINTS.md` so "`ACTION 7.c`" can build just that part.
- **"Choices made"** -- every choice the plan did not settle, added by the Actor as it is made, so the
  owner can see and reverse it.
- **"Held and asked"** -- anything the Actor would add or interpret on its own, and anything still
  open. Held items are not built.

## How to keep it

- Everything in it is built together, so only work that belongs in one build goes in.
- The Actor's steps are in `PIPELINE.md`: archive the last build's plan and "Choices made", write
  this one, build, then clear the plan and leave "No current build" with this build's "Choices made"
  for the owner to see.
- While a build holds it locked, the Planner does not write here; new work goes to the queue.
- The archive keeps each past plan with its "Choices made", newest last.

## Starting text

~~~markdown
> Guide: `cosmos-framework/guides/NEXT_PROPOSAL.md` -- read it before changing this file.

# Next proposal

No current build.
~~~
