# Guide: patches

> **Framework file.** Edit it only to make a decided change to the framework itself -- rarely, and
> never casually. Project work, preferences and anything that grows with the project belong in the
> project's own files. To change one of these rules for one project, add a patch instead.

**The files:** `docs/project/framework-patches/<FRAMEWORK-FILE>-patches.md`, one per framework
file a project changes: `INIT-patches.md`, `PIPELINE-patches.md`, `guides-TODO-patches.md`. **Created:** when the
first patch to that framework file is decided. **Read:** each one straight after the framework file
it patches (INIT section 1).

## What a patch is for

A project that needs a framework rule to work differently changes it with a patch, never by editing
the framework. The framework stays untouched, so an upgrade is still a straight swap of
`cosmos-framework/`, and the project's own rules survive it.

## How to write one

- **Only on the owner's word.** The patch is its own record: it says who decided it, when, in their
  words where they are short, and why. It does not also go in `DECISIONS.md`, which holds the
  project's own decisions, not changes to the framework.
- Each patch names exactly what it replaces -- the file, the section, and the rule -- and gives the
  new rule in full. **A patch wins wherever it applies.**
- One file per framework file, so hundreds of patches stay easy to follow. Patches to a guide go in
  a file named after the guide, with `guides-` in front.

~~~markdown
## Patch 1 -- PIPELINE.md, "Building: the Actor's steps", "Before committing"
Decided: YYYY-MM-DD, by the owner ("Every commit needs the visual check too").
Why: the product is a design system; most breakages are visual and the tests cannot see them.
Replaces: "Test as `TESTING.md` says."
With: Run the full test suite and the visual check before every commit.
~~~

## After an upgrade

Check every patch against the new framework text. A patch whose rule the framework now has can be
retired; a patch whose target moved or changed is raised with the owner.

## Starting text

~~~markdown
> Guide: `cosmos-framework/guides/PATCHES.md` -- read it before changing this file.

# Patches to <framework file>
~~~
