# Guide: HANDOFF_LOG.md

> **Framework file.** Edit it only to make a decided change to the framework itself -- rarely, and
> never casually. Project work, preferences and anything that grows with the project belong in the
> project's own files. To change one of these rules for one project, add a patch instead.

**The file:** `docs/project/work/HANDOFF_LOG.md`, with older entries in
`docs/project/work/HANDOFF_LOG_ARCHIVE.md`. **Created:** the file at start, if missing; the archive at
the first `CLEANUP` that needs it. **Read:** when the history of builds matters.

## What it is for

What was built, and when: one entry per build, so anyone can see what changed, find the commit, and
know how it was checked.

## The entry

Add to the bottom; never edit an old entry except to correct a fact.

~~~markdown
## YYYY-MM-DD HH:MM -- Short title (commit abc1234)

**Built:** what changed, in plain words, and where.
**Checked:** how it was checked -- tests, a review, a look at the result -- and what was not checked.
**Narrower than planned:** anything left out of the plan, and where it went. Omit if nothing.
~~~

The date and time come from a clock reading (`WORKING-RULES.md`).

## How to keep it

- The Actor writes the entry straight after committing (`PIPELINE.md`).
- `HANDOVER` and other work that changes the project without a build may add an entry too, when it
  is worth finding later.
- `CLEANUP` moves an entry to the archive once its work has been checked (its TODO items are
  `REVIEW [x]`) and nothing still open refers to it -- never by age.

## Starting text

~~~markdown
> Guide: `cosmos-framework/guides/HANDOFF_LOG.md` -- read it before changing this file.

# Handoff log

One entry per build, newest last.
~~~
