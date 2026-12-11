# Coordination

> **Framework file.** Edit it only to make a decided change to the framework itself -- rarely, and
> never casually. Project work, preferences and anything that grows with the project belong in the
> project's own files. To change one of these rules for one project, add a patch instead.

How several writers -- agents in any tool, and people -- share one project without overwriting each
other's work. It is always on, and it applies to every writer, not only the ones building the
product: a lock works only if everyone honours it. This file is self-contained.

---

## The rule

**Before writing or changing any file in the project, read `docs/project/work/ACTIVE_WORK.md`.** If
it says `No active writer`, you are clear. If someone else holds the lock, do not change the files it
lists. You may still read them, and you may still change other files. Reading never needs a lock.

## Who you are: your identity

Every writer names itself as **`<tool> - <session name>`**, for example `Claude Code - pricing page`
or `Codex - spring tidy-up`.

- **The tool's name alone is not an identity.** Several sessions of one tool often run at once, and
  a writer that cannot recognise its own lock will one day clear someone else's.
- **Use the session's own title** if your tool shows one. If not, agree a short label with the owner
  at the start, and keep it.
- **Keep it exactly the same for the whole session.** Releasing a lock matches on it character for
  character.
- **It must let the owner tell, at a glance, which of their open sessions holds the lock.** That is
  the test.
- **Carrying on a conversation on another machine:** keep that conversation's name and add the
  machine's, as in `Claude Code - pricing page (laptop)`, so the two sessions can never be taken for
  each other.
- **Never hand your identity to an agent you delegate to.** Two writers sharing one identity cannot
  tell their locks apart.

## The lock file

~~~markdown
# Active work

## Primary writer
Agent: Claude Code - pricing page
Started: YYYY-MM-DD HH:MM
Status: editing
Last heartbeat: YYYY-MM-DD HH:MM
Objective: One line on the task.

## Files locked
- path/to/file.md

## Notes for other agents
Short notes only.
~~~

Every time in it comes from a clock reading taken as its own step (`WORKING-RULES.md`). A wrong time
here is worse than none: this file is how the owner tells a working session from a stuck one.

**Primary writer status:** `editing` (working) | `waiting` (stopped mid-build for the owner's answer).

When nobody holds the lock, the Primary writer block says only `No active writer.`

## Taking the lock

1. **Read `ACTIVE_WORK.md` as a step of its own,** or run the lock check, and see the result before
   deciding anything. Never in the same command as a write.
2. **Write only if it says `No active writer`, or the `Agent:` line is yours.** Anything else means
   someone is working: do other work, or wait, or queue the edit (below).
3. **Never use a command that both reads the lock and overwrites it.** A check you cannot act on
   before the write is not a check.
4. **Fill in the Primary writer block and list the files you will change.** Edit only that block and
   the file list; leave the rest of the file as it is.
5. **If you ever destroy someone's lock by mistake, say so** in the file and in your reply. They
   cannot get their objective back, but they need to know their lock is gone.

## Releasing the lock

1. **Read `ACTIVE_WORK.md` again, immediately before releasing.** Never release from memory.
2. **Compare the `Agent:` line with your identity, character for character.** Release only if it
   matches.
3. **If it does not match, the lock is not yours,** and yours is already gone: someone took it while
   you worked. Do not touch it. Note what you changed under "Notes for other agents", and tell the
   owner. Do not take the lock back and carry on.
4. **Release by putting `No active writer.` back in your own block and clearing your file list.**
   Never overwrite the whole file: that silently deletes anything another writer put there.

## Behaviour

1. **A lock lasts one reply.** Take it at the start of a reply that writes, and release it at the end.
   Never hold it between replies: a lock nobody is using blocks everyone and looks stalled.
2. **Keep the heartbeat fresh** during long work: update `Last heartbeat` about once a minute, from
   the clock, so the owner can tell a working session from a stuck one.
3. **Stopping mid-build to wait for the owner:** set `Status: waiting`, or release the lock. **A
   waiting lock is not stale, however old its heartbeat.**
4. **An edit blocked by someone else's lock goes in `PENDING_WRITES.md`,** not in the conversation.
   Check that file whenever a lock clears, apply your own entries, and delete them.
5. **To speak to another writer,** add a short line under "Notes for other agents". It is not a chat
   log. Never put coordination comments inside the files being edited.
6. **Do not override a lock that looks stale** because it looks stale. Check its heartbeat: a lock
   under five minutes old is live. A lock that looks stalled is raised with the owner; never take it
   over yourself. How an interrupted build is picked up again is in `PIPELINE.md`.
7. **Only one primary writer at a time.**
8. **Two writers on separate files.** If you must work while someone else holds the lock, on files
   they have not locked, add a line under "Notes for other agents" with your identity and the files
   you are changing, change only those, and remove the line when done. **If your files overlap theirs
   at all, wait.**

## Delegated agents do not write

Agents you send to read, search or check return what they found; **the session that sent them does
the writing**, under its own lock. If a delegated agent must write, it works alone -- one writing agent
at a time, with nobody else writing -- and takes and releases the lock itself, under **its own**
identity.

## Git is shared too

A file lock does not cover git's staging area, and every writer shares it.

1. **Run `git status --short` before `git add` and again before `git commit`,** and read what is
   staged. Anything staged that you did not stage is someone else's work. Read the untracked files
   (`??`) too: a new file of yours that is not added is not in the commit.
2. **When anything is staged that is not yours, commit by path:** `git commit -- path/one path/two`
   commits only those paths. A new file of your own still needs its own `git add` first.
3. **Never reset, unstage, stash or check out someone else's work** to tidy it away. Leave it, and
   note it for them.
4. **Commit the working files as you go**, if the project uses git: at the end of every reply that
   changed anything under `docs/project/`, before releasing the lock. A session can end at any
   moment, and what is not committed is not in the project's history and never reaches the owner's
   other machines.
5. **When nobody else is writing** -- no other lock, and no writer named under "Notes for other
   agents" -- add every new file under `docs/project/` to that commit, whoever made it. A file there
   you do not recognise is still part of the record: left out, it stays out of git for good,
   because every later session leaves it alone too. When someone else is writing, add only your
   own, and mention the rest.
6. **Never push.** Publishing is always the owner's call.

## The lock check

`cosmos-framework/tools/check-lock.sh` (or `check-lock.ps1` where bash is missing) reads
`ACTIVE_WORK.md` and answers: **exit 0** if nobody else holds the lock, **exit 1** if someone else
does, or if the file cannot be read. Pass your identity, or a lock you hold yourself reads as held:

~~~
bash cosmos-framework/tools/check-lock.sh --me "Claude Code - pricing page"
~~~

It reads only the Primary writer block. It does not read the free-text notes of rule 8; read those
yourself. Its tests are in `tools/tests/`, and both versions must pass the same cases.
