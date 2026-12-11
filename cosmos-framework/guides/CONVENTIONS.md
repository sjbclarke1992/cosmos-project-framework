# Guide: CONVENTIONS.md

> **Framework file.** Edit it only to make a decided change to the framework itself -- rarely, and
> never casually. Project work, preferences and anything that grows with the project belong in the
> project's own files. To change one of these rules for one project, add a patch instead.

**The file:** `docs/project/settings/CONVENTIONS.md`. **Created:** at start, if missing. **Read:** for
product work (INIT section 2), and by the Actor before committing (`PIPELINE.md`).

## What it is for

The project's own rules for its product: how it is laid out, how it is written, how it is tested and
reviewed. The Actor checks every changed product file against it before committing; `REVIEW` checks
recent work against it. Passing tests is not the same as following the conventions.

## What goes in

Only rules a checker could act on. For example:

- **Layout** -- where things go, and how files are named.
- **Style** -- the rules for writing the product: a code style, a house style for prose, a design
  system's tokens.
- **Testing** -- what must pass before a commit, beyond `TESTING.md`.
- **Review** -- anything a change must be checked for.
- **Never** -- the things that must not happen to the product.

## How to keep it

- **Changed only on the owner's word**, and recorded in `DECISIONS.md`.
- **One rule, one home.** A rule that is about how agents work, not about the product, belongs in
  the framework or `PREFERENCES.md`, not here. Point to other documents rather than copying them.
- Problems that were already in the product when a rule was added go into `TODO.md`, not fixed
  quietly in the next unrelated build.

## Starting text

~~~markdown
> Guide: `cosmos-framework/guides/CONVENTIONS.md` -- read it before changing this file.

# Conventions

The project's own rules for its product. Every changed product file is checked against them before
it is committed.

## Layout

## Style

## Testing

## Review

## Never
~~~
