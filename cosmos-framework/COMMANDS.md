# Commands

> **Framework file.** Edit it only to make a decided change to the framework itself -- rarely, and
> never casually. Project work, preferences and anything that grows with the project belong in the
> project's own files. To change one of these rules for one project, add a patch instead.

Every keyword and phrase the owner can use, what each one does, and whether it can change the
product. Each is a shortcut for a routine, so nobody has to explain the routine every time.

---

## How keywords are read

- **Keywords are written in capitals.** `ACTION` and `REPEAT-ACTION` count only in capitals,
  because they change the product: "action" or "Action" never starts a build. The others are
  recognised however they are typed, when they are clearly meant as a command.
- **A keyword counts only when it is used as one.** Mentioning or discussing a keyword -- "should
  INIT be in capitals?" -- is not using it. If you cannot tell whether one was meant as a command,
  ask. Never build on a doubtful `ACTION`.
- **To mean a file rather than a keyword**, people name the file: "init.md", or "the init file".

## At a glance

| Keyword or phrase | What it does | Changes the product? | Full rules |
|---|---|---|---|
| `ACTION` | Builds the plan in `NEXT_PROPOSAL.md` | Yes | `PIPELINE.md` |
| `ACTION 7.c`, `ACTION 3, 4` | Builds only those points of the plan | Yes | `PIPELINE.md` |
| `REPEAT-ACTION` | Builds the approved queue, one item after another | Yes | Loops module |
| `REPEAT-ACTION REVIEW` | The same, with a review between items | Yes | Loops module |
| `REVIEW` | Checks the records and recent work, and marks what was verified | No | Below |
| `CLEANUP` | Tidies the working files into their archives | No | `CLEANUP.md` |
| `INIT` | Runs the start-up again from the beginning | No | `INIT.md` |
| `STATUS` | Reports where things stand, and does nothing else | No | Below |
| `HANDOVER` | Makes the session safe to close | No | Below |
| "add to todo" | Notes work in `TODO.md` | No | `ROLES.md` |
| "propose", "write a proposal" | Writes a design as a proposal | No | `ROLES.md` |

---

## The keywords

### `ACTION`
The only way product files change. Builds everything in `NEXT_PROPOSAL.md`; followed by point
numbers, builds only those points. The steps before, during and after a build are in
`PIPELINE.md`.

### `REPEAT-ACTION` and `REPEAT-ACTION REVIEW`
Builds the plan, moves the next approved item from `QUEUED_PROPOSAL.md` into the plan, builds that,
and carries on until the queue is empty. With `REVIEW`, a review runs between items. It never builds
a proposal the owner has not approved, never pushes, and stops for a real question, a blocker, or
any new message from the owner. Part of the loops module: if that module is off, say so.

### `REVIEW`
Checks that the record matches reality, and changes no product files:

1. `NEXT_PROPOSAL.md`, `CURRENT_CONTEXT.md` and `ACTIVE_WORK.md` are accurate and in order.
2. Every `REVIEW [ ]` item in `TODO.md` is checked against the product as it is now. Each one
   that holds is marked `REVIEW [x]`, with what was checked.
3. Product files changed recently are checked against `docs/project/settings/CONVENTIONS.md`.

Problems in the records are fixed there and then. Problems in the product go into `TODO.md`. The
reply lists everything found.

### `CLEANUP`
Tidies the working files: finished entries move to their archives, and stale references are fixed.
The owner's word is the go-ahead; never during a build. The procedure, and what stays and what
goes, are in `CLEANUP.md`. The start check says when one may be due; nothing is cleaned without the
keyword.

### `INIT`
Runs `INIT.md` again from section 1, exactly as at the start of a session.

### `STATUS`
Reports, and does nothing else: no edits, no lock, no other work. The reply holds:

- what is being built right now, and by whom (`ACTIVE_WORK.md`);
- the next build (`NEXT_PROPOSAL.md`) and what is queued after it (`QUEUED_PROPOSAL.md`);
- every open point (`OPEN_POINTS.md`);
- anything the start check flags (run it).

### `HANDOVER`
Makes the session safe to close, so nothing lives only in the conversation:

1. `CURRENT_CONTEXT.md` brought up to date.
2. Any decision, parked branch or open point not yet written down, written down.
3. The conversation's brief written, if the briefs module is on.
4. The working files committed (`COORDINATION.md`). Not pushed: publishing is always the owner's
   call.
5. Any lock this session holds, released.
6. The reply lists what is left open, and where to pick it up.

## The phrases

- **"add to todo"** -- the Planner notes the work in `TODO.md`.
- **"propose"** or **"write a proposal"** -- the Planner writes the design up as a proposal: a
  summary in `PROPOSALS.md`, the detail in `proposals/`. Writing one is not a promise to build it.
