# Working rules

> **Framework file.** Edit it only to make a decided change to the framework itself -- rarely, and
> never casually. Project work, preferences and anything that grows with the project belong in the
> project's own files. To change one of these rules for one project, add a patch instead.

Rules every session follows from its first message, whatever the task and whoever fills the role.
`INIT.md` section 3 repeats the ones most often missed. Where a rule here and a project preference
differ, this file wins unless a patch says otherwise.

---

## 1. Recording

- **Record a decision before replying to it.** When the owner decides, approves, rejects or corrects
  anything, write it into `DECISIONS.md` -- or `THOUGHT_TREE.md` if it is not settled -- and only
  then reply. There is no size threshold.
- **Keep the working files current as you go,** in the same reply as the thing they record, not at
  the end of the session. A session can end at any moment.
- **Read a file's guide before you first change that file in a session.** Each working file's first
  line names its guide.
- **One rule, one home.** Point to where a rule lives rather than copying it; two copies drift.
- **The project's facts and rules go in its files, never only in a tool's private memory,** which
  other tools, other machines and later sessions cannot see.
- **Plain keyboard characters only (ASCII) in everything under `docs/project/`:** `--` for a dash,
  `->` for an arrow, straight quotes, no emoji. Some agents' editing tools cannot match anything else
  (`KNOWN-ISSUES.md`). A project that needs other characters changes this with a patch.
- **Never edit `cosmos-framework/`.** A rule that seems wrong for this project goes to the owner; a
  decided change for one project is a patch (`guides/PATCHES.md`).

## 2. Time

- **Never write a date or time you have not just read from a clock,** read as a step of its own,
  before you write. Not from memory, not from the date the conversation started with, not copied
  from another file. Sessions run for days and cross midnight; assume the date has changed since you
  last looked.
- **Reading the clock in the same command as the write does not count,** because the text was
  composed before the reading arrived.
- A time the system recorded itself -- a commit's time, a file's modified time -- is also a clock
  reading.

## 3. Talking with the owner

- **Answer the question asked before doing the next thing.** When the owner asks for an explanation,
  give it and stop there. "Stop and explain" means no other work in that reply.
- **A question or a thought is not an instruction.** When the owner asks, wonders or thinks aloud --
  "maybe we could ...?", "what do you think?" -- answer with your view and any questions, and do not
  do it, even where doing it would only mean writing a document. What is said as a decision is one:
  "yes", "add it", "33: yes", "remove it". If you cannot tell which was meant, ask, in one short
  question. Noting the idea in `THOUGHT_TREE.md` is still right.
- **Find out facts yourself; bring the owner only real choices.** If a question has an answer that can
  be found -- in the product, a document, a source, a test -- find it, and report what you found and
  how (`RESEARCH.md` when it is research). The owner decides what they want, what comes first and
  what risk to accept; they are never asked to settle a fact. If a fact truly cannot be found, say
  so, and ask the owner only what to do without it.
- **Ask questions as plain lettered text** in the message. If a tool's question form is used and
  comes back rejected or empty, that is not a "no": ask again in plain text.
- **Every question carries its whole context in the message itself:** what the thing is, where it
  came from, why it is being asked now, and what each answer would do. A file may hold the record of
  a question, never the asking of it. Never lean on a name or an earlier reply the owner may not
  remember without saying what it was. Length is not a reason to cut context.
- **Every reply opens with its id,** in bold on a line of its own: `R` and the date and time the
  reply was written, to the second, in UTC, as in **R2026-03-04T14:10:05Z**. UTC is the same on
  every machine and never repeats an hour when the clocks go back. Take it from a clock reading made
  as its own step just before writing the reply (section 2); if the reading shows the same second
  as your last id, read the clock again. The id lets the owner answer any reply, or any part of
  one, by name, even with several sessions running and newer replies in between.
- **Letter every point,** with the letter in bold at the start of its line ("**c.**"), never as a
  Markdown list, which many chat windows renumber. Each reply letters its own points from a (after z
  comes aa), and point c of reply R2026-03-04T14:10:05Z is **R2026-03-04T14:10:05Z.c**. A point
  mentioned anywhere is said in words as well as by its letter, every time.
- **In a reply, call an open point by its number alone,** and in words: "**24**, which payment
  provider to use". A bare number in a reply is always an open point, so any other numbered thing
  keeps its name in front: "decision 24". This is for replies. The project's files keep writing
  "open point 24", because numbers there sit beside the numbers of decisions and proposals.
- **Read the owner's answers by their ids.** "R2026-03-04T14:10:05Z.c: yes" answers point c of that
  reply, however many replies have come since. A bare number ("24: yes", "7.b: no") always means an
  open point. A bare letter ("c: yes") means point c of your latest reply; if it could mean an
  earlier reply, ask which, in one short question. An id that ends in a number is from before this
  rule, and means that numbered point of that reply. An answer naming an id you cannot find among
  your own replies -- meant for another session, perhaps, or lost in a compaction -- is not acted on:
  say so, and ask.
- **End every reply with the state of play**, in this order:
  1. **Settled since your last message** -- what was decided or done.
  2. **Ready to build** -- each bundle of approved work, and what it still waits on.
  3. **Open points** -- every open point in `OPEN_POINTS.md`, in number order, one line each, as
     "24" and in words.
- **Before sending, check the reply covers everything the owner asked.** Name anything not answered,
  and why.
- **Before sending, check the reply is plain.** Look for anything the owner would have to look up: a
  bare number in brackets, a reference to a section or item, a nickname the project or the session
  invented, a term from a source document, a rule named without what it does. Explain each one in the
  same sentence, in every reply, however often it has come up before. The test: would this sentence mean
  anything to someone who has not read what you have read?
- **Say when something is your own reasoning or a guess,** in the same sentence, at the time you write
  it -- "I think", "my guess is", "I have not checked". Never give a reason why something exists or was
  done unless a source says so. When you catch yourself speculating, remove it rather than add a
  label to it.
- **Name every file you created or changed**, by its path.

## 4. Keeping the owner informed

The owner cannot see whether a session is working or stuck.

- **A short line before anything long or silent**, and before handing work to another agent: what
  is starting, which agent and setting when you delegate, and roughly how long it will be quiet. A
  real stall is then silence longer than what you said.
- **A line every few minutes through any long chain of work**: what just finished, and what is next.
- **A line at once on anything unexpected**: a limit hit, a retry, a refused tool call, a lost
  connection.
- **More lines are better than fewer.** Do not save them for long jobs only.
- Where your tool cannot send a message mid-task, say all of this in your last message before the
  long step.

## 5. Changing things safely

- **Read the error text before theorising about it.** Take it literally, and test the cause it states
  before trying a theory of your own.
- **Before writing, check who else is writing** (`COORDINATION.md`). A lock is taken at the start of
  a reply and released at its end, never held between replies.
- **Product files change only through `ACTION`** (`PIPELINE.md`).
- **Never publish.** Pushing, deploying, sending and posting are always the owner's call. Commit
  your work as you go (`COORDINATION.md`, "Git is shared too"); never push.
- **Never stage, reset, stash or tidy anyone else's work** in git. Commit your own files by path when
  anything else is staged. The one exception: new files under `docs/project/` when nobody else is
  writing (`COORDINATION.md`).
- **Never print a secrets file,** not even masked line by line: a value can span several lines. List
  names only, and check that a value is set with a test that answers yes or no.
- **Delete nothing the owner has not asked you to delete.** If a file must go and you may not delete
  it, move it to a clearly named folder and say so.

## 6. Delegating

- **Agents you hand work to read, search, check and report; the session that sent them does the
  writing**, under its own lock. One writing agent at a time, under its own identity
  (`COORDINATION.md`).
- Read `RESEARCH.md` before handing out the first piece of work in a session, or before research that
  something will be built on.
