# Module: loops

> **Framework file.** Edit it only to make a decided change to the framework itself -- rarely, and
> never casually. Project work, preferences and anything that grows with the project belong in the
> project's own files. To change one of these rules for one project, add a patch instead.

**What it adds:** `REPEAT-ACTION`, which builds the approved queue one item after another without
stopping between items, and `REPEAT-ACTION REVIEW`, which adds a review between items.

**Switched on** by listing `loops` under "Modules switched on" in `docs/project/settings/PROJECT.md`.
If it is off and the owner says `REPEAT-ACTION`, say so, and build nothing.

## What it adds to start-up

Nothing beyond knowing the keyword (`COMMANDS.md`).

## `REPEAT-ACTION`

Saying it, in capitals, is the owner's approval for every build the loop makes from the approved
queue. Each build still follows `PIPELINE.md` in full: the lock, the written plan, the conventions
check, the tests, the commit, the handoff entry, current context, the TODO items, and releasing the
lock.

The loop:

1. **Build** `NEXT_PROPOSAL.md`, exactly as written.
2. **With `REVIEW`:** run `REVIEW` (`COMMANDS.md`) on what was just built. Problems in the records are
   fixed at once; problems in the product go to `TODO.md`, for a later build.
3. **Move the next item:** the top entry of `QUEUED_PROPOSAL.md` into `NEXT_PROPOSAL.md`, removing
   only that entry. The loop does this in the Planner's place.
4. Go back to 1.

**It never takes anything from `PROPOSALS.md`:** only the queue is approved to build.

**Do not stop to ask "shall I carry on?"** That defeats the loop. Report progress as you go, and stop
only for one of the reasons below.

**A real fault found in an item** -- something that breaks, not a matter of style -- is fixed within
that item, and written up with it. Older style problems go to `TODO.md`, as always.

## When it stops

Finish or undo the item in hand, release the lock, and report, when:

- `NEXT_PROPOSAL.md` and `QUEUED_PROPOSAL.md` are both empty;
- a real question needs the owner's answer;
- something blocks it: a step that cannot be undone, a broken state, a choice it cannot make alone;
- a usage limit or the end of the session's context is near, or the work turns out far bigger than
  planned;
- the owner says stop, or sends anything new. A new message always ends the loop.

**It never pushes.** Publishing is always the owner's call.
