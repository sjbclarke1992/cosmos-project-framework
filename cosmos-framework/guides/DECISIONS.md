# Guide: DECISIONS.md

> **Framework file.** Edit it only to make a decided change to the framework itself -- rarely, and
> never casually. Project work, preferences and anything that grows with the project belong in the
> project's own files. To change one of these rules for one project, add a patch instead.

**The file:** `docs/project/work/DECISIONS.md`, with detail files in
`docs/project/work/decisions/` and replaced entries in `docs/project/work/DECISIONS_ARCHIVE.md`.
**Created:** the file at start, if missing; the folder and the archive when first needed. **Read:** not at start, because it only grows. **Search it** before advising
on, or making, any choice that may already have been made.

## What it is for

Everything settled, so it is not argued again, and so a session that never saw the conversation can
still follow the rule. Entries are never deleted.

## When to write an entry

When the owner decides, approves, rejects or corrects anything, write it here **before replying**.
There is no size threshold: a one-line ruling is a decision. If it is not settled yet, it belongs in
`THOUGHT_TREE.md` instead.

## The entry

~~~markdown
## 12. Short title
YYYY-MM-DD HH:MM, who decided (their words, quoted, when they are short). The decision, in plain words:
what now holds, and why. What it changes, if anything.
~~~

- Number entries in order, and never renumber.
- Keep each entry compact: the rule, not the discussion that led to it.
- **A decision that changes gets a new entry** saying which one it replaces ("Replaces decision 4"
  or "Replaces the part of decision 4 that ..."). **The old entry stays, and is marked** in the same
  reply, so nobody follows it by mistake:
  - replaced whole: at the start of its heading -- `## 4. [Replaced by 12] Short title` -- because a
    search shows the heading line;
  - replaced in part: a line at the top of the entry, "**Partly replaced by 12:** <which part>".
- **Entries are never deleted.** Once a wholly replaced entry's topic has gone quiet, `CLEANUP` moves
  its full text to `DECISIONS_ARCHIVE.md` and leaves a one-line stub with the same number, so the
  file stays short without losing anything (`CLEANUP.md`). The archive starts with this guide's
  pointer line and `# Decisions archive`.
- **Check claims about how things are now before writing them.** An entry that says "the product
  already does X" is checked against the product first. If the owner's own words were hedged, ask
  one question rather than turning them into a firm entry.
- **A decision that rests on research links to its file:** "Research: `research/<topic>.md`"
  (`guides/RESEARCH-FILE.md`).
- **The date and time** are when the owner's answer arrived: a clock reading taken as soon as it
  arrives (`WORKING-RULES.md`). When the entry answers an open point, name the point and the date it
  was asked: "answering open point 12, asked 2026-03-02". When it answers a point of a reply, name
  it by its id: "answering R2026-03-04T14:10:05Z.c".

## Detail files

When a decision has history worth keeping -- options rejected, research, the reasoning -- put it in
`decisions/NNN-short-name.md` and end the entry with "Full history: `decisions/NNN-short-name.md`".
Only when there is real history; most decisions need none. The folder is never read at start; search
it when a decision's background matters.

## While a decision is being reconsidered

- If a discussion is revising an entry, add a line to that entry at once: "**Under reconsideration**
  since YYYY-MM-DD: see `THOUGHT_TREE.md`." Remove it when the discussion ends, with the new entry.
- If a discussion is heading toward a new decision, an entry titled `[PROVISIONAL]` may be added
  early, and replaced by the settled one.
- **Other files that rest on the decision** -- a proposal, the plan, feature notes, a research file
  -- get a short note at the place affected: "May not hold while decision 4 is reconsidered; holds
  only if ...". Do not rewrite them quietly before the decision settles. When it settles, correct
  the text and remove the note.

## New archives start fresh

When a new kind of record is introduced, it applies from then on. Do not dig through history to fill
it in backwards.

## Starting text

~~~markdown
> Guide: `cosmos-framework/guides/DECISIONS.md` -- read it before changing this file.

# Decisions
~~~
