# Guide: THOUGHT_TREE.md

> **Framework file.** Edit it only to make a decided change to the framework itself -- rarely, and
> never casually. Project work, preferences and anything that grows with the project belong in the
> project's own files. To change one of these rules for one project, add a patch instead.

**The file:** `docs/project/work/THOUGHT_TREE.md`, with longer entries in
`docs/project/work/thought-trees/`, and entries that have left in
`docs/project/work/THOUGHT_TREE_ARCHIVE.md`. **Created:** the file at start, if missing; the folder
when its first entry needs it; the archive when the first entry leaves. **Read:** at every start
(INIT step 7) -- "Parked" properly, not skimmed. The archive is not read at start; it is searched
(below).

## What it is for

Unsettled thinking. `DECISIONS.md` holds what is settled; this file holds what is still open. Many
ideas run side by side in a project: one is discussed for hours while the others are set aside, and
after a long spell on one branch the rest are hard to find again. This file is how they are found.
Its entries are expected to leave it, but nothing in it is ever deleted: an entry that leaves moves
to the archive, so an idea set aside can be found again and brought back.

## The three triggers

Keep it as the conversation goes, with no keyword and no scheduled pass. Each trigger is acted on in
the same reply that fires it.

1. **A branch was parked** -- raised, not pursued, attention moved on. One line under `## Parked`:
   the branch in a sentence, the date, the topic it split from, why it was parked, and what would
   bring it back, if anything. There is no
   size threshold: a branch worth finding again has often had one sentence spent on it.
2. **A topic is running long** -- one sub-topic still open at the fourth reply, counting both
   sides. A short paragraph under `## In discussion`: the question, the options so far, what has
   been said for and against each, and where it stands. Update it as options and corrections
   arrive, not afterwards. When it outgrows a paragraph, move it to
   `thought-trees/<short-name>.md` and leave a one-line pointer in its place.
3. **A decision was written, changed or corrected** -- re-read the `In discussion` entry it
   belongs to and bring it up to date. A decision changing is the surest sign an entry has gone
   stale.

## How entries relate to decisions

- When an entry in discussion is revising an existing decision, flag that decision at once (its
  guide says how), so `DECISIONS.md` does not look final while it is being reconsidered.
- **An entry leaves when its topic goes cold, not when it is decided.** A topic has gone cold when
  the conversation has moved away from that whole area, not merely when its question has an answer:
  a decision taken while the conversation around it is still live can still be changed by what
  comes next. Where it is a judgement call, keep the entry.
- **Leaving means moving, never deleting.** The entry goes to `THOUGHT_TREE_ARCHIVE.md` whole, under
  the date it left. A note in `thought-trees/` stays where it is, and the archived entry points to
  it. The archive starts with this guide's pointer line and `# Thought tree archive`.
- **Before suggesting an idea or a design, search `THOUGHT_TREE_ARCHIVE.md` and `DECISIONS.md` for
  it.** If it was considered before, say so: when, why it was set aside, and what has changed since.
  Work that already closed an idea is not done again.
- Reasoning that should outlast the entry moves to its proper home first: a decision's reasoning
  into its detail file under `decisions/`, a finished build into `HANDOFF_LOG.md`.
- Link entries to what they relate to: a proposal, a TODO item, a decision by number.

`CLEANUP` is the backstop for anything missed.

## Starting text

~~~markdown
> Guide: `cosmos-framework/guides/THOUGHT_TREE.md` -- read it before changing this file.

# Thought tree

## Parked

## In discussion
~~~
