# Guide: ACTIVE_WORK.md

> **Framework file.** Edit it only to make a decided change to the framework itself -- rarely, and
> never casually. Project work, preferences and anything that grows with the project belong in the
> project's own files. To change one of these rules for one project, add a patch instead.

**The file:** `docs/project/work/ACTIVE_WORK.md`, with notes nobody still needs moved to
`docs/project/work/ACTIVE_WORK_ARCHIVE.md` by `CLEANUP`. **Created:** at start, if missing; the
archive by the first `CLEANUP` that needs it. **Read:** at
every start, and immediately before every write (INIT step 9).

## What it is for

Who is writing right now, and which files they hold, so two writers -- people or agents -- never
overwrite each other's work. It is a lock, not a record.

## How to keep it

**The format and every rule for it are in `COORDINATION.md`**, which must be read before this file is
changed. In short: read it as a step of its own before writing; take the lock only if it is free or
yours; release by removing your own block after reading it again; never rewrite the whole file.

The lock check (`cosmos-framework/tools/check-lock.sh`, or `check-lock.ps1`) reads it for you.

## Starting text

~~~markdown
> Guide: `cosmos-framework/guides/ACTIVE_WORK.md` -- read it before changing this file.

# Active work

## Primary writer
No active writer.

## Files locked

## Notes for other agents
~~~
