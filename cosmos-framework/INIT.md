# INIT -- start here

> **Framework file.** Edit it only to make a decided change to the framework itself -- rarely, and
> never casually. Project work, preferences and anything that grows with the project belong in the
> project's own files. To change one of these rules for one project, add a patch instead.

Every session runs this file: at the start, before its first reply, and again after any
compaction, before its next reply. `AGENTS.md` sends you here. A person new to the project can read
it the same way.

Paths are from the project's root folder. If your tool sees the project somewhere else, work from
wherever it is.

---

## How the project's files are arranged

Three kinds of file, kept apart:

- **The framework** -- `cosmos-framework/`. The rules: this file, a guide to every working file, the
  keywords, the scripts and the optional modules. **Never edit anything in it.** It is replaced
  whole when the framework is upgraded, so an edit there is lost then, and until then it changes
  the rules without anyone having decided to. If a rule seems wrong for this project, tell the
  owner; the project's own rules go in its settings.
- **Settings** -- `docs/project/settings/`. What the project is, its conventions, how its people
  like to work, and which modules are switched on. Changed rarely, and only on the owner's word.
- **Working files** -- `docs/project/work/`. The project's record: what is live, decided, open,
  planned and built. Changed all the time, by people and agents, each as its guide says.

Each settings and working file opens with a one-line pointer to its guide in
`cosmos-framework/guides/`, and is first created from the starting text in that guide. Read a file's
guide before you first change that file in a session.

Where this project needs a framework rule to work differently, the change is a **patch**, in
`docs/project/framework-patches/`, never an edit to the framework (`guides/PATCHES.md`).

**The owner** is the person, or the people, who decide what the project does and approve what gets
built. In a project run by one person, that is them.

---

## 1. Every session reads these, in order

1. **This file**, to the end, before going further. Then
   `docs/project/framework-patches/INIT-patches.md`, if it exists. From here on, whenever you read a framework file, also read its patch file in
   `docs/project/framework-patches/` if there is one: a patch wins wherever it applies.
2. **`docs/project/settings/PREFERENCES.md`** -- how this project's people like to work. It applies
   from your first reply.
3. **`docs/project/settings/PROJECT.md`** -- what the project is, which files are its product, who
   takes which role, and which modules are switched on. **If it does not exist, the project has not
   been set up yet:** read `cosmos-framework/SETUP.md` and run it with the owner, then come back to
   step 4.
4. **`cosmos-framework/WORKING-RULES.md`** -- rules that apply from your first message.
5. **`cosmos-framework/COMMANDS.md`** -- every keyword the owner may use. Know them before one is
   used.
6. **`docs/project/work/CURRENT_CONTEXT.md`** -- what is live right now.
7. **`docs/project/work/THOUGHT_TREE.md`** -- unsettled thinking. Read "Parked" properly rather than
   skimming it: a branch dropped earlier and needed now is most likely to be found there.
8. **`docs/project/work/OPEN_POINTS.md`** -- everything waiting on the owner, by number.
9. **`docs/project/work/ACTIVE_WORK.md`** and **`cosmos-framework/COORDINATION.md`** -- who else is
   writing, and how not to collide with them. Both are needed before you change any file.
10. **The start check:** `bash cosmos-framework/tools/start-check.sh`, or
    `cosmos-framework/tools/start-check.ps1` in PowerShell where bash is missing. It reports and
    decides nothing: the days since the last cleanup, how far the start-up files have grown, and
    whether any framework file differs from the release's fingerprints.
    Mention anything it flags in your first reply. If you cannot run it, say it was skipped.

Then **create any project file that is missing.** Each guide in `cosmos-framework/guides/` says
which file it is for, where it lives, and whether it is created at start. For each one created at
start whose file does not exist, create it from the guide's starting text, exactly, under the lock
(`COORDINATION.md`), and say in your first reply which files you created. **Never overwrite or
rewrite a file that exists**, even if its guide's starting text has changed: if an upgrade changed
how a file should be laid out, tell the owner and offer the change.

Then, for each module `PROJECT.md` lists as switched on, read the `MODULE.md` in its folder under
`cosmos-framework/modules/`. It says what that module adds to start-up.

`docs/project/work/DECISIONS.md` is not read at start, because it only grows. Search it for
anything in play before you advise on, or make, a choice that may already have been decided.

## 2. Then, by task

Work out what this session is for. If the owner's first message does not make it clear, finish
section 1 and ask.

- **Changing the product** -- the files `PROJECT.md` names as the product: code, chapters, designs,
  whatever the project makes. Read `cosmos-framework/ROLES.md`, `cosmos-framework/PIPELINE.md`,
  `cosmos-framework/TESTING.md` and `docs/project/settings/CONVENTIONS.md`; then
  `docs/project/work/NEXT_PROPOSAL.md`, and the summaries in `PROPOSALS.md` and
  `QUEUED_PROPOSAL.md`. Product files change only through the `ACTION` keyword. Unless
  `PROJECT.md` gives you a role, you are the Planner, who never changes product files.
- **Planning, deciding or writing about the project**, without changing the product. Read
  `cosmos-framework/ROLES.md` and the summaries in `PROPOSALS.md`. Writing a proposal is planning;
  building one is changing the product.
- **Working on one part of the product.** Also read that part's section of
  `docs/project/work/FEATURE_NOTES.md`, which holds how it works and the traps in it.
- **If you have been asked to research something, or you are about to hand any part of the work to
  another agent, you must first read `cosmos-framework/RESEARCH.md`,** in full, as a step of its own.
  That includes analysis that something will be built on. If neither applies, do not read it.

A session can move between these. When it does, read what the new task adds before starting it.

## 3. Rules that hold whatever the task

The full set is in `WORKING-RULES.md`. These are the ones most often missed:

- **Record a decision before replying to it.** When the owner decides, approves, rejects or
  corrects anything, write it into `DECISIONS.md` -- or `THOUGHT_TREE.md` if it is not settled --
  and only then reply. There is no size threshold: a one-line ruling is a decision.
- **Keep the working files current as you go**, in the same reply as the thing they record, not at
  the end of the session.
- **Never write a date or time you have not just read from a clock**, read as a step of its own.
- **Never edit `cosmos-framework/`.**
- **Check every reply is plain before sending it:** explain every reference, number and invented
  name in the same sentence, and say when something is your own guess.
- **Answer the question asked before doing the next thing.** When the owner asks for an
  explanation, give it, and stop there.
- **A question or a thought is not an instruction.** When the owner asks or thinks aloud, answer
  with your view and questions. Do only what was said as a decision.
- **Every reply opens with its id:** `R` and the date and time it was written, in UTC
  (**R2026-03-04T14:10:05Z**). Its points are lettered, so the owner can answer one by name
  (**R2026-03-04T14:10:05Z.c**). Call an open point by its number alone, and in words: "**24**, which
  payment provider to use".

## 4. Running it again

- **After a compaction**, run this file again from section 1 before your next reply. A compaction
  never counts as permission to carry on changing the product: `PIPELINE.md` says when an
  interrupted build may continue.
- **When the owner says `INIT`**, run it again from section 1.

---

## 5. Where everything is

| Path | What it holds | When to read it |
|---|---|---|
| `AGENTS.md`, `CLAUDE.md`, `GEMINI.md` | The entry files: pointers to this file | Loaded by tools |
| `cosmos-framework/INIT.md` | This file | Every start |
| `cosmos-framework/WORKING-RULES.md` | Rules that apply from the first message | Every start |
| `cosmos-framework/COMMANDS.md` | Every keyword | Every start |
| `cosmos-framework/COORDINATION.md` | Sharing the files without collisions | Every start |
| `cosmos-framework/ROLES.md` | The Planner and the Actor | Product or planning work |
| `cosmos-framework/PIPELINE.md` | From idea to built; the ACTION gate; resuming a build | Product work |
| `cosmos-framework/TESTING.md` | Testing policy | Product work |
| `cosmos-framework/CLEANUP.md` | Tidying the working files | When the start check suggests it; on `CLEANUP` |
| `cosmos-framework/MIGRATION-GUIDE.md` | Moving an existing project onto the framework | When migrating a project |
| `cosmos-framework/CHANGELOG.md` | What changed in each version | After an upgrade |
| `cosmos-framework/RESEARCH.md` | Research, and handing work to other agents | Before the first research or delegation in a session |
| `cosmos-framework/SETUP.md` | Setting up a new project | When `PROJECT.md` is missing |
| `cosmos-framework/KNOWN-ISSUES.md` | Traps in tools and environments | When something behaves oddly |
| `cosmos-framework/guides/` | One guide per project file, with its starting text | Before first changing that file in a session |
| `cosmos-framework/modules/` | Optional parts | Each switched-on module's `MODULE.md`, at start |
| `cosmos-framework/tools/` | Scripts | As this file and the guides say |
| `docs/project/settings/PROJECT.md` | What the project is; product files; roles; modules on | Every start |
| `docs/project/settings/PREFERENCES.md` | How the project's people like to work | Every start |
| `docs/project/framework-patches/` | This project's changes to framework rules | With the framework file each patches |
| `docs/project/settings/CONVENTIONS.md` | The project's own rules for its product | Product work |
| `docs/project/work/CURRENT_CONTEXT.md` | What is live right now | Every start |
| `docs/project/work/THOUGHT_TREE.md`, `thought-trees/` | Unsettled thinking | Every start |
| `docs/project/work/OPEN_POINTS.md` | Everything waiting on the owner | Every start |
| `docs/project/work/ACTIVE_WORK.md` | Who is writing right now | Every start, and before any write |
| `docs/project/work/PENDING_WRITES.md` | Edits held back by another writer's lock | When a lock clears |
| `docs/project/work/DECISIONS.md`, `decisions/` | What is settled | Searched before any choice |
| `docs/project/work/TODO.md` | Work waiting only on whoever builds | When picking up work |
| `docs/project/work/PROPOSALS.md`, `proposals/` | Designs not yet approved to build | Planning and product work |
| `docs/project/work/QUEUED_PROPOSAL.md` | Approved designs, soonest first | Product work |
| `docs/project/work/NEXT_PROPOSAL.md` | The next build | Product work |
| `docs/project/work/NEXT_PROPOSAL_ARCHIVE.md` | Past builds' plans and the choices made in them | When a past build's reasoning matters |
| `docs/project/work/HANDOFF_LOG.md` | What was built, and when | When that history matters |
| `docs/project/work/research/` | One file per piece of research, and its ignored cache | When its topic comes up |
| `docs/project/work/FEATURE_NOTES.md` | How each part works, and its traps | Working on that part |
| `docs/project/work/*_ARCHIVE.md` | Entries moved out of a working file by a cleanup | Not at start; when that history matters |
