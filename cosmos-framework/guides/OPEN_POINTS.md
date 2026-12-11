# Guide: OPEN_POINTS.md

> **Framework file.** Edit it only to make a decided change to the framework itself -- rarely, and
> never casually. Project work, preferences and anything that grows with the project belong in the
> project's own files. To change one of these rules for one project, add a patch instead.

**The file:** `docs/project/work/OPEN_POINTS.md`, with closed points in
`docs/project/work/OPEN_POINTS_ARCHIVE.md`. **Created:** the file at start, if missing; the archive
when the first point closes. **Read:** at every start (INIT step 8).

## What it is for

Everything waiting on the owner, one numbered line each, so the owner can answer one point while
work goes on with another, and a build can be one point ("`ACTION 7.c`") rather than everything at
once. One file for every session, because a point can cross sessions and a number must mean the
same point everywhere.

How points appear in replies -- listed at the end of every reply, in words as well as by number --
is a working rule, in `WORKING-RULES.md`. This guide is about the file.

## What a point is

- **Something waiting on the owner:** a question they may answer, a task only they can do, or a
  build waiting for their go-ahead.
- **Not a question of fact.** If the answer can be found, finding it is work, in `TODO.md`, and the
  result is reported (`WORKING-RULES.md`, section 3). A point asks for a choice only the owner can make.
- **Not work that waits only on whoever builds.** That goes in `TODO.md`. It comes back as a point
  when it has a question in it, or is ready to build.
- **The owner's own tasks are sub-points of one point**, so they stay together. Questions stay points
  of their own.

## The rules

- **A point's number is its own.** The next point takes the number on the `Next number` line, which
  then moves on by one, wrapping from 999 to 1 and skipping any number still open. Never renumber,
  never reuse an open number.
- **Choices within a point are sub-points:** 7.a, 7.b. The parts of a build are sub-points of its
  point, and the plan in `NEXT_PROPOSAL.md` uses the same labels.
- **One line a point:** the number, then in brackets the session that owns it and the date it opened,
  then what it is in plain words, and what it waits on. Detail belongs in the file the line points to,
  never here:

  ~~~markdown
  - **12** (Claude Code - pricing page, 2026-03-04) Which payment provider to use. Waits on the owner.
  ~~~

  The session is named as in `COORDINATION.md` (`<tool> - <session name>`). A session carrying on
  another's conversation keeps that session's name.
- **Clean as you go.** Change a point's line in the same reply that changes the point. **A point that
  closes moves to the archive in that reply**, with how it closed (a decision number, a build, a
  TODO item). A point that reopens comes back under its own number. **A point that is ready to
  build is not frozen:** if the owner changes it before the build, its line says what changed.
- **Each session changes only the lines it owns**, under a lock like any other write
  (`COORDINATION.md`). Taking a new number is a write, so two sessions cannot take the same one.
- **After a compaction, or in a new session, take numbers from this file, never from memory.**

## Starting text

~~~markdown
> Guide: `cosmos-framework/guides/OPEN_POINTS.md` -- read it before changing this file.

# Open points

Next number: 1
~~~

The archive, when first needed, starts:

~~~markdown
> Guide: `cosmos-framework/guides/OPEN_POINTS.md` -- read it before changing this file.

# Open points archive
~~~
