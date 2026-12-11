# Guide: FEATURE_NOTES.md

> **Framework file.** Edit it only to make a decided change to the framework itself -- rarely, and
> never casually. Project work, preferences and anything that grows with the project belong in the
> project's own files. To change one of these rules for one project, add a patch instead.

**The file:** `docs/project/work/FEATURE_NOTES.md`. **Created:** at start, if missing. **Read:** not at start; read the section for the part you are working on (INIT section 2).

## What it is for

How each part of the product works, and the traps in it, for whoever works on that part next. Not a
history: what is true now.

## How to keep it

- One section per part of the product, under a heading that names it plainly. A contents list at
  the top once there are more than a few.
- When a build finishes, how the new work behaves and its traps go here (`PIPELINE.md`), not in
  `CURRENT_CONTEXT.md`.
- **Where a note and the product disagree, the product is right**, and the note is corrected.
- When a part is removed or rebuilt, its section is rewritten or removed, not left to mislead.

## Starting text

~~~markdown
> Guide: `cosmos-framework/guides/FEATURE_NOTES.md` -- read it before changing this file.

# Feature notes

How each part of the product works, and its traps. Read the section for the part you are working on.
~~~
