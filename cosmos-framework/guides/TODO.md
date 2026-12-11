# Guide: TODO.md

> **Framework file.** Edit it only to make a decided change to the framework itself -- rarely, and
> never casually. Project work, preferences and anything that grows with the project belong in the
> project's own files. To change one of these rules for one project, add a patch instead.

**The file:** `docs/project/work/TODO.md`, with checked items in
`docs/project/work/TODO_ARCHIVE.md`. **Created:** the file at start, if missing; the archive at the
first `CLEANUP` that needs it. **Read:** when picking up work.

## What it is for

Work that waits only on whoever builds: noted, not yet designed or approved. Anything that needs the
owner's answer is an open point instead (`OPEN_POINTS.md`). An item here is a candidate for a
proposal, not permission to build it.

## Item states

| Line | Meaning |
|---|---|
| `- [ ] item` | Noted, not started |
| `- REVIEW [ ] item` | Built, not yet checked against the product |
| `- REVIEW [x] item` | Checked; a permanent record, not looked at again |

## How to keep it

- **"add to todo"** from the owner means: note it here (`ROLES.md`).
- Each item says what the work is and where it came from, in enough words that someone else could
  pick it up.
- **Never delete an item.** When a build finishes one, mark it `REVIEW [ ]` and say what was built,
  the commit, and how it was checked (`PIPELINE.md`). `REVIEW` checks it and marks it `REVIEW [x]`
  with what was checked. `CLEANUP` moves `REVIEW [x]` items to the archive.
- Problems found in the product during a build, outside the lines being changed, go here rather
  than being fixed quietly.
- Group items under headings when the list grows: by part of the product, or by stage.

## Starting text

~~~markdown
> Guide: `cosmos-framework/guides/TODO.md` -- read it before changing this file.

# TODO
~~~
