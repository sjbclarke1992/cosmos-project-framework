# Moving an existing project onto the framework

> **Framework file.** Edit it only to make a decided change to the framework itself -- rarely, and
> never casually. Project work, preferences and anything that grows with the project belong in the
> project's own files. To change one of these rules for one project, add a patch instead.

For a project that already has its own way of working with agents -- an `AGENTS.md` or `CLAUDE.md`,
instruction files, notes, a task list, a log of decisions -- and wants to run on this framework
instead. The aim is that nothing is lost on the way: every rule and every record the project has
today either moves across, is covered by a framework rule, or is dropped on purpose, with the
owner's approval.

A person can follow this by hand, or an agent can run it with the owner. Either way, the owner
approves each stage before the next one starts, and nothing is deleted until the last step.

---

## The stages at a glance

1. Secure the current state.
2. Add the framework.
3. List everything the project already has.
4. Build the ledger, and move each item.
5. Archive the old files, read-only.
6. Check it independently.
7. Run real work on it.
8. Finish.

---

## 1. Secure the current state

- **Commit everything** the project has now, so the starting point can always be got back.
- **Work on a branch** of its own, such as `move-to-framework`. The main branch stays as it was
  until step 8.
- **No git?** Copy the whole project folder somewhere safe first, and work on the original.
- **Tell everyone** who works on the project, people and agents, that a migration is under way, so
  nobody writes to the old files in the meantime.

## 2. Add the framework

- Download the framework and copy its `cosmos-framework/` folder into the project's root.
- **Entry files.** If the project has no `AGENTS.md`, `CLAUDE.md` or `GEMINI.md`, copy the
  framework's. If it has any, do not overwrite them: put the framework's text at the top of each,
  and leave the old content below it. The old content is migrated like everything else (step 4),
  and removed only when every line of it is accounted for.
- Do not create the project's own files by hand. The first session creates each missing file from
  its guide in `guides/`, with its pointer line, and asks the setup questions. Answer them as the
  project is today.

## 3. List everything the project already has

Find every file that holds a rule for agents or people, or a record of the project's work. Look
beyond the obvious:

- entry files and tool-specific instruction files and folders, at the root and in subfolders;
- instruction, convention, style and process documents;
- decision logs, task lists, roadmaps, plans, designs and specifications;
- handover notes, session logs, changelogs, meeting and research notes;
- comments in scripts and configuration that state a rule ("never run this on...").

Write the list at the top of the ledger (step 4). Ask the owner whether anything is missing from it:
rules that live only in people's heads belong in the ledger too.

## 4. Build the ledger, and move each item

The ledger is `docs/project/migration/LEDGER.md`: one row for every rule and every record in the
files on the list, in the order they appear. Go through each file line by line. A paragraph that
holds three rules is three rows.

| Source | What it says | Status | Where it went, or why not |
|---|---|---|---|
| `AGENTS.md`, "Testing" | Run the full test suite before every commit | Moved | `docs/project/settings/CONVENTIONS.md` |
| `NOTES.md`, line 40 | Never write a date without checking the clock | Covered | Framework: `INIT.md` section 3 |
| `PROCESS.md`, "Deploys" | Deploys need two approvals | Patched | `docs/project/framework-patches/PIPELINE-patches.md` |
| `TODO.txt` | 14 open tasks | Moved | `docs/project/work/TODO.md` |
| `AGENTS.md`, "Old server" | Restart the old server by hand | Dropped -- owner OK | Server retired |

Every row has one status:

- **Moved** -- copied across as it was, into the file where it now belongs.
- **Rewritten** -- reworded to fit its new file, meaning unchanged.
- **Covered** -- the framework already has this rule. Name the framework file and section, and
  check that it really says the same thing. If it says something different, the row is not covered.
- **Patched** -- the project keeps its own version of a framework rule, as a patch.
- **Dropped** -- left out on purpose, with the reason. **Every drop needs the owner's approval**,
  written in the row. An agent never drops anything on its own judgement.

A row with no status is unfinished. The ledger is not done until every row has one.

### Where things go

| What it is | Where it goes |
|---|---|
| What the project is, its product files, who takes which role | `docs/project/settings/PROJECT.md` |
| Rules about the product itself: code style, tests, layout, review | `docs/project/settings/CONVENTIONS.md` |
| How the project's people like to work with agents | `docs/project/settings/PREFERENCES.md` |
| A different version of a framework rule | A patch, as the patches guide says |
| Something decided | `docs/project/work/DECISIONS.md`, with its old number or date |
| A question still waiting on someone | `docs/project/work/OPEN_POINTS.md` |
| An idea or option still being discussed, or one set aside | `docs/project/work/THOUGHT_TREE.md` |
| A task | `docs/project/work/TODO.md` |
| A design or plan not yet approved | `docs/project/work/PROPOSALS.md` and `proposals/` |
| An approved plan waiting to be built | `docs/project/work/QUEUED_PROPOSAL.md` |
| What was built, and when | `docs/project/work/HANDOFF_LOG.md` |
| How a part of the product works, and its traps | `docs/project/work/FEATURE_NOTES.md` |
| What is live right now | `docs/project/work/CURRENT_CONTEXT.md` |

Read each file's guide before moving anything into it, and keep to its format. Records keep their
original dates and numbers, so references to them from elsewhere can still be followed. A rule that
fits nowhere is a question for the owner, not a drop.

## 5. Archive the old files, read-only

When the ledger is finished, move every file on the list into `docs/project/migration/archive/`,
keeping its folder structure. Add a short `README.md` there saying that these files are superseded,
are kept only to look things up, and must not be edited. Make them read-only if your system allows.

Then search the project for links to the old paths, and point each one at the new home.

## 6. Check it independently

The check is done by a session that did not do the migration -- a fresh agent session, or another
person -- so it is not marking its own work. Give it the ledger, the archive and the new files, and
ask it to confirm:

1. every rule and record in the archive has a row in the ledger;
2. every row marked moved, rewritten or patched is really in the place it names, and says the same
   thing;
3. every row marked covered matches what the framework actually says;
4. every row marked dropped shows the owner's approval;
5. nothing in the new files contradicts anything kept from the old ones.

Its findings go to the owner. Fix each one, add the fix to the ledger, and run the check again until
it finds nothing.

## 7. Run real work on it

Work on the branch as normal for a while -- a few days, or a handful of sessions; the owner decides
how long. Every gap that shows up (an agent missing a rule, a record nobody can find) goes into the
ledger as a new row and is fixed. The archive stays where it is, so anything can still be looked up.

## 8. Finish

On the owner's word:

1. Merge the branch.
2. Record the migration in `DECISIONS.md`: the date, and that the ledger and archive are in
   `docs/project/migration/`.
3. Decide with the owner what happens to the archive: keep it, or delete it. The ledger stays
   either way; it is the record of where everything went.
