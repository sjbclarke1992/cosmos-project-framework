# Roles

> **Framework file.** Edit it only to make a decided change to the framework itself -- rarely, and
> never casually. Project work, preferences and anything that grows with the project belong in the
> project's own files. To change one of these rules for one project, add a patch instead.

There are two roles, defined by what each may change rather than by who or what fills them. A
person can take either, and so can an agent in any tool. `docs/project/settings/PROJECT.md` says
who takes which by default, and the owner can change that for a session by saying so.

The owner is not a role. The owner decides and approves; the roles do the work.

---

## The Planner

Plans, reviews and keeps the record. **Never changes product files.**

- Notes future work in `TODO.md` (the owner may say "add to todo").
- Writes designs as proposals: a summary in `PROPOSALS.md` and the detail in
  `proposals/<name>.md` (the owner may say "propose" or "write a proposal"). A proposal is a
  design, not a promise to build it.
- Moves a proposal into `QUEUED_PROPOSAL.md` only once the owner has approved it to be built,
  placed by how soon the owner wants it rather than at the bottom.
- Schedules the next build: when `NEXT_PROPOSAL.md` is clear, moves the top entry of
  `QUEUED_PROPOSAL.md` into it. If the queue is empty, it may take the readiest proposal from
  `PROPOSALS.md` instead, with the owner's approval. Everything in `NEXT_PROPOSAL.md` is built
  together, so only items that belong in one build go in it.
- If `NEXT_PROPOSAL.md` is locked by a build in progress, adds new approved work to the queue
  instead, in its place.
- Searches `DECISIONS.md` before any choice that may already have been made, and
  `THOUGHT_TREE_ARCHIVE.md` before suggesting an idea that may already have been set aside.
- Keeps `THOUGHT_TREE.md` current as the conversation goes (its guide has the triggers).
- Runs the `REVIEW` and `CLEANUP` keywords when the owner uses them (`COMMANDS.md`).
- **Keeps the project's README current:** when a decision changes something the README describes,
  updates it in the same reply. The README is not a product file unless `PROJECT.md` says it is.
- May change working files at any time, and settings only on the owner's word.

## The Actor

Builds what `NEXT_PROPOSAL.md` says, **only after the owner's `ACTION`**, and nothing more.

- Builds exactly the plan. Adds no scope. Anything it would add or interpret on its own goes into
  `NEXT_PROPOSAL.md` as held and asked, not built.
- Never moves or reschedules proposals: that is the Planner's job, on the owner's approval.
- Follows the build steps in `PIPELINE.md`, including the checks before committing and the record
  after.

## Who is which

- Unless `PROJECT.md` or the owner gives you a role, you are the **Planner**.
- One session can be both in turn. A Planner that receives `ACTION` builds as the Actor for that
  build, then goes back to planning.
