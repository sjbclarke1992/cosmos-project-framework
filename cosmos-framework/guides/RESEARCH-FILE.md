# Guide: research files

> **Framework file.** Edit it only to make a decided change to the framework itself -- rarely, and
> never casually. Project work, preferences and anything that grows with the project belong in the
> project's own files. To change one of these rules for one project, add a patch instead.

**The files:** `docs/project/work/research/<topic>.md`, one per piece of research, named in lower case
with hyphens: `competitor-pricing.md`. Downloads and raw output go in `docs/project/work/research/cache/`,
which git ignores. **Created:** the folder with the first research file, together with
`docs/project/work/research/.gitignore` holding the one line `cache/`. **Read:** when the topic comes
up, and whenever a decision that rests on it is in play.

## What it is for

The result of a piece of research, kept so it can be checked, reused and challenged later, and so a
decision that rests on it can show what it rests on. How to do the research is in `RESEARCH.md`; this
guide is about the file it produces.

## How to keep it

- **One file per question or topic.** Research that continues an earlier piece adds to its file, and
  says when.
- **Keep to the layout below.** Every claim the answer rests on has its source, the place within it,
  and the date it was checked.
- **A decision that rests on research links to its file** ("Research: `research/<topic>.md`"), and the
  file names the decision once it is made.
- **Raw downloads stay in `cache/`**, never in the file itself or the records. The file quotes only
  the passages it relies on.
- When the research is overtaken by later findings, say so at the top, with a link to what replaced
  it. Do not delete it.

## Starting text

~~~markdown
> Guide: `cosmos-framework/guides/RESEARCH-FILE.md` -- read it before changing this file.

# Research: <the question, in plain words>

Asked by: <who>, YYYY-MM-DD. Done by: <session>. Status: in progress | ready for review | accepted.

## The answer
<In plain words, in a few sentences.>

## How sure we are
<Confident, fairly sure, or unsure -- and what it depends on, and what would change it.>

## The evidence
- <Claim.> Source: <path or address>, <where in it>, checked YYYY-MM-DD. "<The exact passage relied
  on.>" Label: fact | a source's claim | opinion | inference | one-sided argument.

## Unresolved
- <What could not be checked, and why.>

## Sources set aside
- <Source> -- <one line on why it was not used>.

## Used by
- <Decision numbers, proposals or work that rest on this research.>
~~~
