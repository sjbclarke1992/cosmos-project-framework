# Guide: PROJECT.md

> **Framework file.** Edit it only to make a decided change to the framework itself -- rarely, and
> never casually. Project work, preferences and anything that grows with the project belong in the
> project's own files. To change one of these rules for one project, add a patch instead.

**The file:** `docs/project/settings/PROJECT.md`. **Created:** by setup (`SETUP.md`), from the
starting text below with the owner's answers filled in. **Read:** at every start (INIT step 3).

## What it is for

One brief any agent or person can read to know what the project is, what it makes, who decides, and
how it is set up. **If it does not exist, the project has not been set up yet**: run `SETUP.md`.

## What goes in

- **What the project is**, in a few sentences: what it makes, for whom, and why.
- **The owner** -- who decides and approves.
- **Product files** -- which files are the product: code, chapters, designs, data. These change only
  through `ACTION`. Everything under `docs/project/` and `cosmos-framework/` is not product, and
  neither is the project's README, which describes the project and is kept current by the Planner
  -- unless the README is itself part of what the project makes, which this section then says.
- **Protected paths** -- optional: product files that need the owner's word even inside a build,
  such as a published dataset or a signed contract.
- **Roles** -- who takes which role by default (`ROLES.md`). Unless it says otherwise, every agent is
  the Planner.
- **Modules** -- which optional modules are switched on (`cosmos-framework/modules/`).
- **Where things are** -- anything about the project's layout a newcomer would not guess.

## How to keep it

- **Changed only on the owner's word**, and recorded in `DECISIONS.md` when it is.
- Kept current: when a fact in it changes, change it in the same session.
- Kept short. The product's own rules go in `CONVENTIONS.md`; how people like to work, in
  `PREFERENCES.md`.

## Starting text

~~~markdown
> Guide: `cosmos-framework/guides/PROJECT.md` -- read it before changing this file.

# Project

## What this project is
<A few sentences: what it makes, for whom, and why.>

## Owner
<Name, or names.>

## Product files
<Which files or folders are the product.>

## Protected paths
None.

## Roles
Every agent is the Planner unless the owner says otherwise for a session.

## Modules switched on
None.

## Where things are
- The framework: `cosmos-framework/` -- never edited.
- This project's settings: `docs/project/settings/`.
- This project's records: `docs/project/work/`.
~~~
