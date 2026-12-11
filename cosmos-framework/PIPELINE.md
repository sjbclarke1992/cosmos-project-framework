# Pipeline: from idea to built

> **Framework file.** Edit it only to make a decided change to the framework itself -- rarely, and
> never casually. Project work, preferences and anything that grows with the project belong in the
> project's own files. To change one of these rules for one project, add a patch instead.

How work moves from a passing thought to something built and checked, and the one gate on the way.
The format of each file named here is in its guide, in `guides/`.

---

## The stages

| Stage | Where it lives | What it means | Moved on by |
|---|---|---|---|
| Noted | `TODO.md` | Someone noticed it; nothing designed yet | The Planner |
| Designed | `PROPOSALS.md` and `proposals/` | A design exists; nobody has agreed to build it | The Planner, on the owner's approval |
| Approved | `QUEUED_PROPOSAL.md` | The owner has agreed it will be built, in this order | The Planner |
| Next | `NEXT_PROPOSAL.md` | The next build; everything in it is built together | The Actor, on `ACTION` |
| Built | `HANDOFF_LOG.md`; its `TODO.md` items marked `REVIEW [ ]` | Built, not yet checked | Whoever runs `REVIEW` |
| Checked | `TODO.md` items marked `REVIEW [x]` | Checked against the product | `CLEANUP` archives it |

Not everything designed gets built. A proposal can wait in `PROPOSALS.md` for as long as it is
useful, or be dropped. Only the owner's approval moves anything into the queue.

---

## The gate: `ACTION`

- **Product files change only after the owner types `ACTION`**, exactly, in capitals. "action" or
  "Action" does not count.
- **`ACTION` followed by point numbers** -- `ACTION 7.c`, `ACTION 3, 4` -- builds only those points
  of the plan. A bare `ACTION` builds everything in `NEXT_PROPOSAL.md`.
- **When `ACTION` arrives in a message that also answers or decides things**, finish the planning
  first, in the same turn: record the decisions, write them into the plan, then build.
- **An `ACTION` builds only what the owner has decided or approved**, in that message or before.
  Anything the Actor would add or interpret on its own, and anything still open, goes into the plan
  as held and asked, and is not built. An item the owner has questioned may be narrowed or held
  back, never widened.

---

## Building: the Actor's steps

**Before changing any product file:**

1. **Take the lock** (`COORDINATION.md`), and list `NEXT_PROPOSAL.md` among the locked files, so a
   Planner knows to queue new work instead of writing into the plan.
2. **Archive the last build's record.** Move the previous build's plan and its "Choices made" list
   from `NEXT_PROPOSAL.md` to `NEXT_PROPOSAL_ARCHIVE.md`. The owner has seen them by now.
3. **Write the plan into `NEXT_PROPOSAL.md`**, however small the build and however settled it
   feels. Without a written plan, a build interrupted half-way cannot be picked up again.

**While building:**

- Build exactly the plan.
- **Before making something new, look at an existing piece of the same kind** -- a page, a
  component, a chapter, a design -- and follow how it is done, beyond what `CONVENTIONS.md` spells
  out. Shared parts and style rules keep the pieces alike; how each piece is put together still
  drifts unless someone looks.
- Keep the lock alive as `COORDINATION.md` says. If the build has to stop for the owner's answer,
  mark the lock as waiting, or release it.
- Every choice the plan did not settle goes under "Choices made" in `NEXT_PROPOSAL.md` as you make
  it, so the owner can see and reverse it.

**Before committing:**

- **Check every changed product file against `docs/project/settings/CONVENTIONS.md`.** Passing tests
  is not the same thing. Fix anything the build introduced. Problems that were already there,
  outside the lines you changed, go into `TODO.md` rather than being fixed quietly. Say which
  happened in your last message: "Conventions check: passed", or "Conventions check: introduced
  problems fixed; earlier ones listed in TODO.md".
- **Test as `TESTING.md` says.**

**After building, in this order:**

1. **Commit**, having checked that nobody else is writing (`COORDINATION.md`). **Check for new
   files first:** `git status --short` lists files git is not tracking yet (`??`). Add every new
   file the build made, by path; a new file left out is unsaved, and nobody notices until it is
   lost. Untracked files that are not yours are left alone and mentioned, except new files under
   `docs/project/` when nobody else is writing (`COORDINATION.md`). Never push: publishing --
   pushing, deploying, sending -- is always the owner's call.
2. **Add an entry to `HANDOFF_LOG.md`**: what was built, the commit, and how it was checked.
3. **Bring `CURRENT_CONTEXT.md` up to date.** Replace its paragraph on the build before this one,
   which now lives in the handoff log. How the new work behaves, and the traps in it, go in
   `FEATURE_NOTES.md`.
4. **Clear the plan** in `NEXT_PROPOSAL.md`, leaving "No current build" and this build's "Choices
   made" for the owner to see. Anything still under "Held and asked" moves to `TODO.md`, or stays an
   open point if it waits on the owner, so it is not lost with the plan.
5. **Mark the finished `TODO.md` items `REVIEW [ ]`**, each saying what was built and how it was
   checked, rather than deleting them.
6. **Release the lock.**

## Builds in groups

When a plan has several groups that should each be checkable on their own, it can say to finish each
group as a build of its own: the conventions check, a commit, a handoff entry, and current context
brought up to date. The lock stays held between groups and is released after the last. Before
starting each group, check whether you have been asked to stop.

---

## Resuming an interrupted build

- **After a compaction in the same conversation:** run `INIT.md` again first, always. Then carry on
  building only if all three hold: the owner said `ACTION` earlier in this same conversation; its
  scope is written in `NEXT_PROPOSAL.md`; and the lock is still yours, with no other writer since.
  Say in your next message that a compaction happened, that INIT was run again, and what you are
  carrying on with.
- **Otherwise** -- a new conversation, one picked up from another session, or any of the three
  failing -- a leftover lock, or a summary saying a build was underway, is something to check, not
  permission to continue. Say what you found, plan instead, and wait for a fresh `ACTION`.
