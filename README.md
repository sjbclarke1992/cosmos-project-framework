# Cosmos project framework

Turn a cloud of ideas into a project that ships -- with AI agents and people working from the same
files.

Cosmos is a set of plain Markdown files you add to any project. They give every agent, in any tool,
the same start-up routine, the same record of what has been decided, and the same rule about what
it may change. You talk through ideas freely; Cosmos makes sure they are written down, shaped into
decisions and plans, and built only when you say so.

---

## What you get

- **Agents that pick up where the last one stopped.** A new conversation, a different tool, or a
  compacted context window: every session reads the same start-up file and the same record, so you
  never explain the project twice.
- **Nothing gets lost.** Every decision is written down, numbered and dated, before an agent acts on
  it. Ideas you drop are parked, not deleted, so you can bring them back months later.
- **You stay in control of what changes.** Agents plan, research and write proposals as much as you
  like, but your product -- code, chapters, designs, whatever the project makes -- changes only when
  you type `ACTION`.
- **Research you can check.** When an agent researches something, or hands work to another agent,
  it follows set research rules first and files the results, with their sources, in one place in
  the project.
- **A clear view of what is waiting on you.** Every question an agent needs you to answer goes in one
  numbered list, and every reply ends with what was settled, what is ready to build, and what is
  still open.
- **Answer any reply by name.** Every reply opens with an id -- `R` and the date and time it was
  written, such as **R2026-03-04T14:10:05Z** -- and its points are lettered, so
  "R2026-03-04T14:10:05Z.c: yes" answers point c of that reply. With several agents running, and
  newer replies in between, your answer still reaches the right one.
- **Several agents at once, safely.** Agents take a lock before writing, so they never overwrite
  each other. If one stops part-way through a build, the written plan shows where it got to, so the
  build can be picked up again.
- **Works with any agent and any kind of project.** Claude, Codex, Gemini and other tools that read
  `AGENTS.md`; software, writing, design or research. Cosmos tracks the thinking and the plan, not
  the product itself.
- **Just text.** No server, no database, no account. Everything lives in your project, readable by
  a person, diffable in git.

## Who it suits

Cosmos assumes a person who approves the work: agents discuss, plan and record as much as you like,
but nothing is built until you say so. It also writes a lot down -- every decision, open question
and build -- which is how nothing gets lost, but it is more record than a quick throwaway project
needs. If you want an agent to just get on with things unchecked, Cosmos will feel slow.

## How you use it

### 1. Set it up

Download the ZIP from this page (under **Releases**, open the latest one, then **Source code (zip)**)
and unzip it where your project will live.

Open the folder with your agent and start talking. In the first session it sees the project is not
set up yet and asks a few questions -- what the project is, which files are its product, who
decides, which optional modules you want. It then creates your project's files with sensible
defaults, and offers to start a git repository for it. Nothing to install; no copying by hand.

**Already have a project with its own way of working with agents?** Follow
[`cosmos-framework/MIGRATION-GUIDE.md`](cosmos-framework/MIGRATION-GUIDE.md). It moves every rule and
record across with a ledger, an independent check and a trial run, so nothing is lost.

### 2. Just talk

Start a session with your agent as you normally would. It reads the start-up file first, then
works as the **Planner**: it discusses, researches and plans, and keeps the record as it goes.

- Half-formed ideas and options under discussion go into the **thought tree**.
- Questions only you can answer go into **open points**, by number, so you can answer "33: yes"
  whenever you get to them.
- When you decide something, the agent writes it into **decisions** before it replies.
- Say **"add to todo"** to note a piece of work, or **"propose"** to have the agent write a design
  for it.

### 3. Approve, then build

When a proposal looks right, approve it. It joins the queue, and the next item in the queue becomes
the plan for the next build. Type **`ACTION`** and the agent builds exactly that plan, as the
**Actor**: it checks the work against your conventions, tests it, commits it, and logs what was
built. It never pushes, deploys or sends anything -- publishing is always your call.

`ACTION 3, 4` builds only those points of the plan. `REPEAT-ACTION` works through the whole
approved queue, one item after another.

### 4. Check and hand over

Type **`REVIEW`** to have the record checked against what was actually built. Type **`HANDOVER`**
before you close a session, and everything still only in the conversation gets written down. The
next session -- tomorrow, on another machine, in another tool -- starts from there.

## Keywords

| Keyword | What it does | Changes the product? |
|---|---|---|
| `ACTION` | Builds the plan (or only the points you name) | Yes |
| `REPEAT-ACTION` | Builds the approved queue, one item after another; add `REVIEW` for a check between items | Yes |
| `REVIEW` | Checks the record against what was built | No |
| `STATUS` | Tells you where things stand, and does nothing else | No |
| `HANDOVER` | Makes the session safe to close | No |
| `CLEANUP` | Moves finished entries into archives, so the working files stay short | No |
| `INIT` | Runs the start-up again | No |
| "add to todo" | Notes a piece of work | No |
| "propose" | Writes a design as a proposal | No |

Keywords that change the product count only in capitals, and only when you use them as a command:
asking "should we `ACTION` that?" builds nothing. The full rules are in
[`cosmos-framework/COMMANDS.md`](cosmos-framework/COMMANDS.md).

## What lives in your project

```
my-project/
  AGENTS.md  CLAUDE.md  GEMINI.md   entry files: they send every agent to the start-up file
  cosmos-framework/                 the rules, the guides, the scripts, the modules
  docs/
    project/
      settings/                     what the project is, its conventions, your preferences
      work/                         the record, kept by you and your agents
```

**The framework** is the rules, and you never edit it in your project: upgrading means replacing it
whole. **Settings** change rarely, and only on your word. **Working files** change all the time:

| File | What it holds |
|---|---|
| `CURRENT_CONTEXT.md` | What is live right now, in about a page |
| `THOUGHT_TREE.md` | Ideas still being discussed, and the ones parked |
| `OPEN_POINTS.md` | Every question waiting on you, by number |
| `DECISIONS.md` | Everything settled, numbered, with who and when |
| `TODO.md` | Work noted, and what is built but not yet checked |
| `PROPOSALS.md`, `proposals/` | Designs not yet approved |
| `QUEUED_PROPOSAL.md` | Approved designs, soonest first |
| `NEXT_PROPOSAL.md` | The next build's plan |
| `HANDOFF_LOG.md` | What was built, and when |
| `FEATURE_NOTES.md` | How each part of the product works, and its traps |

You never create these by hand. Each file has a guide in `cosmos-framework/guides/`, and when a
file is missing, the agent creates it from its guide. Each one opens with a pointer back to that
guide, so you and your agents always know how to keep it.

## Making it yours

- **Preferences.** Tell agents how you like to work in your project's `PREFERENCES.md`.
- **Patches.** If a framework rule does not suit one project, write a patch for it instead of
  editing the framework. Patches win wherever they apply, and survive upgrades.
- **Modules.** Switch on optional parts in your project's settings:
  - **briefs** -- a short brief per conversation, so you can carry it on from another machine;
  - **loops** -- `REPEAT-ACTION`, for working through the approved queue unattended.

## Upgrading

Download the latest release's ZIP (under **Releases**) and replace your `cosmos-framework/`
folder with the one inside it. Nothing else changes: your settings, working files and patches are never overwritten, and any file a new
version adds is created at the next session. What changed in each version is in
[`cosmos-framework/CHANGELOG.md`](cosmos-framework/CHANGELOG.md). At its next start, the agent checks the framework's files against the release's
fingerprints, tells you if any were edited by hand, and offers to turn the edit into a patch. It
also checks each patch against the new rules.

## Glossary

Cosmos uses plain names. If you know the industry terms:

| Cosmos | Also known as |
|---|---|
| Proposal | Design doc, RFC |
| Decisions | Decision log; ADRs (architecture decision records) for code |
| The pipeline | A kanban board |
| Open points | Open questions |
| Thought tree | Discussion notes, with dropped ideas kept |
| Handoff log | Build log, changelog |
| Patch | A local override of a framework rule |

## Licence

MIT. See [`LICENSE`](LICENSE).
