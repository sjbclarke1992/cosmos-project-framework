# Guide: CURRENT_CONTEXT.md

> **Framework file.** Edit it only to make a decided change to the framework itself -- rarely, and
> never casually. Project work, preferences and anything that grows with the project belong in the
> project's own files. To change one of these rules for one project, add a patch instead.

**The file:** `docs/project/work/CURRENT_CONTEXT.md`. **Created:** at start, if missing.
**Read:** at every start (INIT step 6).

## What it is for

What is live right now, so a session starting cold knows where things stand within a minute. It is
read every time, so it is kept short: about a page.

## What goes in

Three sections, always these:

- **Being worked on** -- what is in progress, what the next build is, what is held and why, and
  where each open thread of work is recorded. Point to the other files; do not copy them.
- **The last build** -- one short paragraph on the most recent `ACTION`: what it built, its commit,
  and anything about it that is easy to get wrong. **Replace** this paragraph at each build; the
  one before lives in `HANDOFF_LOG.md`.
- **True right now, and easy to miss** -- facts a new session would otherwise trip over: a part of
  the product that is half-moved, a tool that is down, a file that must not be touched this week.

## What stays out

- How each built part works, and its traps: `FEATURE_NOTES.md`.
- The history of builds: `HANDOFF_LOG.md`.
- Decisions, open points, tasks: their own files. A line here may point to them.

## How to keep it

- Change it in the same reply as the thing it records, not at the end of the session.
- When a line stops being true, change or remove it at once. A stale line here misleads every
  session that follows.
- `HANDOVER` brings it fully up to date (`COMMANDS.md`).

## Starting text

~~~markdown
> Guide: `cosmos-framework/guides/CURRENT_CONTEXT.md` -- read it before changing this file.

# Current context

## Being worked on
Nothing yet.

## The last build
None yet.

## True right now, and easy to miss
Nothing yet.
~~~
