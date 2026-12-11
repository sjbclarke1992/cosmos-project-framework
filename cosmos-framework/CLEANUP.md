# Cleanup

> **Framework file.** Edit it only to make a decided change to the framework itself -- rarely, and
> never casually. Project work, preferences and anything that grows with the project belong in the
> project's own files. To change one of these rules for one project, add a patch instead.

How the working files are tidied, so the files every session reads at start stay short. Run only on
the owner's `CLEANUP` (`COMMANDS.md`). The start check says when one may be due; nothing is cleaned
without the keyword.

---

## What stays, and what goes

- **History earns its place while it explains something still live.** Once a thing is settled and the
  conversation around it has gone quiet, or it has been replaced, it leaves the files read at start,
  after its permanent record -- `DECISIONS.md`, `HANDOFF_LOG.md`, an archive file, git -- holds
  whatever still matters.
- **Decide by relevance, never by a count** of lines or entries.
- **When unsure, keep it** and raise it in the report.

## The rules

- The keyword is the owner's word: **do the cleanup, then report** what was moved or removed, file by
  file, with the commit, so any of it can be undone.
- **Never during a build.** Take the lock like any writer (`COORDINATION.md`).
- **Run the start check before and after**, and report both.
- **Commit with a subject starting `CLEANUP:`**, which is how the start check finds the last cleanup.
  No other commit subject starts that way.
- Never push.

## In order

1. **`TODO.md`** -- move `REVIEW [x]` items to `TODO_ARCHIVE.md`.
2. **`HANDOFF_LOG.md`** -- move an entry to `HANDOFF_LOG_ARCHIVE.md` once its work has been checked
   and nothing still open refers to it.
3. **`NEXT_PROPOSAL.md`** -- move any "Choices made" older than the last build to
   `NEXT_PROPOSAL_ARCHIVE.md`.
4. **`PROPOSALS.md` and `proposals/`** -- remove anything already built or approved and queued;
   raise anything that looks abandoned.
5. **`CURRENT_CONTEXT.md`** -- remove lines that are no longer true or no longer live.
6. **`ACTIVE_WORK.md` and `PENDING_WRITES.md`** -- move notes nobody still needs to
   `ACTIVE_WORK_ARCHIVE.md` as they are, and remove pending entries already applied. **Never remove another writer's lock or pending entry**: raise a stale
   one with the owner.
7. **`THOUGHT_TREE.md`** -- move entries whose topic has gone cold to `THOUGHT_TREE_ARCHIVE.md`, after
   moving any reasoning worth keeping to its permanent home. Nothing in the thought tree is ever
   deleted. Then check the conversation for branches dropped without being written down under
   "Parked", and add them.
8. **`OPEN_POINTS.md`** -- move any closed point still listed to the archive, and raise any point
   that has waited a long while with nothing moving.
9. **`DECISIONS.md`** -- for each entry marked `[Replaced by N]` whose topic has gone quiet -- no open
   point, thought-tree entry, plan or current work refers to it -- move its full text to
   `DECISIONS_ARCHIVE.md` and leave a one-line stub in its place:
   `## 4. [Replaced by 12] Short title -- full text in DECISIONS_ARCHIVE.md`. Numbers and references
   keep working. An entry only partly replaced stays where it is.
10. **Cross-references** -- fix every link and mention the moves above have broken.
11. **Stray planning documents** -- notes, plans or drafts left outside `docs/project/`: fold each into
    the file where it belongs, or raise it. First check what it claims against how things are now,
    and correct or flag anything out of date. Delete files confirmed empty, such as placeholders
    some tools leave behind, and list them in the report.
12. **The report** -- file by file, what moved or went and why, the commit, the start check before and
    after, and anything that needs the owner's decision.
