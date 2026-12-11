# Setup

> **Framework file.** Edit it only to make a decided change to the framework itself -- rarely, and
> never casually. Project work, preferences and anything that grows with the project belong in the
> project's own files. To change one of these rules for one project, add a patch instead.

How a new project is set up. **An agent runs it** in the first session, because `INIT.md` sends it
here when `docs/project/settings/PROJECT.md` does not exist; **a person can follow it by hand** just
as well. It creates the project's own files from the guides, and never overwrites a file that
exists.

---

## Before you start

- **The folder.** The project's root is the folder holding `cosmos-framework/` and `AGENTS.md`.
  Everything below is relative to it.
- **An existing project with its own way of working with agents** -- its own instruction files,
  notes, task lists or decision log -- is moved across with `MIGRATION-GUIDE.md` instead, so nothing
  is lost. Setup is for a project starting on the framework.
- **Nothing here is decided for the owner.** Every default below is offered, and the owner can
  change any answer later, on their word.

## 1. Ask the questions

**Assume the person knows nothing about this framework**, or has forgotten it since their last
project. Every question explains itself: why it is asked, what the answer changes, and an example.
Use the wording below, or your own words that do the same. Ask in one message, as plain numbered
text. Leave out a question whose "Ask only if" does not hold.

Open with:

> Before we start, a few questions so I can set up this project's files. Answer in your own words,
> as briefly as you like. Anything you skip gets the default, and you can change any answer later
> just by telling me.

**1. What are you making?**

> Tell me in a few sentences what this project is: what you are making, who it is for, and why. For
> example, "a fantasy novel for young adults", or "a booking app for a dog-grooming business". I keep
> this as the project's description, and every future session reads it first, so it never has to be
> explained again.

No default: if it is skipped, ask again before going on.

**2. Who has the final say?**

> Who decides what gets done, and approves changes? Usually that is you. If others share it, name
> them. *Default: you.*

**3. Which files are the work itself?**

Before asking, look at the folder and work out what is probably the work -- a `src/` folder, a
`chapters/` folder, a spreadsheet -- so the question can be a yes or no.

> I keep my own notes -- plans, decisions, open questions -- separate from the thing you are making.
> I can update my notes at any time, but I only change the work itself when you say `ACTION`, so you
> always stay in control of it. Looking at this folder, I think the work is: <what you found>. Is
> that right? If anything in it must never be changed, even after `ACTION` -- a signed contract, a
> published dataset -- tell me that too. *Default: everything outside my notes and the README is the work, and
> nothing is off limits.*

**4. Optional extras.**

> There are two optional extras. Each does one job; switch on any that sound useful:
>
> - **Briefs** -- if you will pick this project up on different computers or in different chats, I
>   keep a short note for each conversation, so the next one carries on where this one stopped.
> - **Loops** -- if you would like to approve several pieces of work and have me build them one after
>   another without stopping to ask between them.
>
> *Default: none. You can switch any of them on later.*

**5. How do you like to work?**

> Anything about how you would like me to work with you? For example: short replies or full
> explanations; British or American spelling; how often to check in during long tasks. *Default:
> nothing special -- tell me whenever something comes up.*

**6. Keeping every version.** Ask only if the folder is not already a git repository, and git is
installed. For a person who has mentioned git or works on software, the short form is enough: "Shall
I start a git repository here?" Otherwise:

> Would you like me to keep a history of every change, so any earlier version can be got back? It
> uses a free tool called git, which is already on this computer. You never need to use it yourself.
> *Default: yes.*

**7. Sharing.**

> Will you share this project publicly, for example on GitHub? If so, I will write a short front
> page (a README) that tells visitors what it is, and you can choose a licence, which tells others
> what they may do with your work. If it stays private, neither is needed. *Default: private, so
> neither.*

**8. A safety catch.** Ask only if the tool you are running in has permission settings you can
write for this project -- Claude Code does, in `.claude/settings.json`.

> Two things I might do are hard to undo: sending your work to an online copy, such as GitHub (a
> "push"), and deleting a whole folder with everything in it. I never push without your word, and I
> rarely need to delete a folder. As a second safeguard, I can switch on a setting in the tool you
> are using, so that it stops and asks you before either one, even if I get it wrong. You answer yes
> or no when it asks. *Default: yes.*

Rules the work itself must follow -- a house style, a layout, checks that must pass -- are not asked
for at setup. Most people do not know them yet. Say in the closing message that whenever the person
states one ("always use British spelling in the chapters"), it is noted in `CONVENTIONS.md`.

## 2. Create the project's files

On the answers, under the lock (`COORDINATION.md`; create `docs/project/work/ACTIVE_WORK.md` from its
guide first). **Skip any file that already exists, and say which.**

1. `docs/project/settings/PROJECT.md` -- from `guides/PROJECT.md`, with answers 1 to 4 filled in.
   Roles stay at the default: every agent plans, and builds only on `ACTION` (`ROLES.md`).
2. `docs/project/settings/PREFERENCES.md` -- from `guides/PREFERENCES.md`, with answer 5.
3. `docs/project/settings/CONVENTIONS.md` -- from `guides/CONVENTIONS.md`, as its starting text.
4. **Every other file whose guide says it is created at start** -- each from its guide's starting
   text, exactly, as INIT does.
5. **The first decision,** in `docs/project/work/DECISIONS.md`: "1. The project is set up", with the
   date from a clock reading, the owner's name, and the answers in brief.
6. **README and licence,** only if the project will be shared (answer 7), at the project's root.
   The README says what the project is, and that it runs on this framework, starting at `AGENTS.md`.
7. **Git,** if the answer to 6 was yes: start the repository. The first commit only on the owner's
   word; never push.
8. **The safety catch,** if the answer to 8 was yes: rules in the tool's project settings that make
   it ask the owner before any push and before deleting a folder with everything in it. Ask, never
   refuse: when a folder does need deleting, the owner says yes. If the settings file exists, add
   the rules to it; never remove or change what is already there. Check the tool's own documentation
   for the current form, since it changes. For Claude Code (checked 2026-12-11), in
   `.claude/settings.json`:

   ```json
   {
     "permissions": {
       "ask": [
         "Bash(git push *)",
         "PowerShell(git push *)",
         "Bash(rm -r *)",
         "Bash(rm -rf *)",
         "Bash(rm -fr *)",
         "Bash(rm -R *)",
         "Bash(rm -Rf *)",
         "Bash(rm --recursive *)",
         "PowerShell(Remove-Item *-Recurse*)"
       ]
     }
   }
   ```

   Such rules catch the usual way of writing a command, not every way: a second safeguard, not a
   lock. Say so to the owner.

## 3. Finish

- Run the start check (`tools/start-check.sh`, or `start-check.ps1`), and report what it says.
- Reply with every file created, every file skipped because it existed, and anything still open.
  Say in plain words what happens next: the person talks, the agent keeps the notes, and nothing in
  the work changes until they say `ACTION`.
- Then carry on from `INIT.md` section 1, step 4.

## Later

- **Changing an answer** -- a module switched on, a new owner -- is a change to settings: on the
  owner's word, recorded in `DECISIONS.md`. Setup does not need to run again.
- **After an upgrade,** files a new version adds are created by INIT at the next start. Existing files
  are never rewritten.
