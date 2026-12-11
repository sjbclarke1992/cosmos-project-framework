# Research and delegation

> **Framework file.** Edit it only to make a decided change to the framework itself -- rarely, and
> never casually. Project work, preferences and anything that grows with the project belong in the
> project's own files. To change one of these rules for one project, add a patch instead.

How to research, check and hand work to other agents so that it costs as little as it can **without
lowering the standard of evidence**.

**When to read it: on a trigger, not at start.** Read it in full, as a step of its own, before
whichever comes first in a session: handing any piece of work to another agent (before writing the
brief), or starting research, checking or analysis whose conclusion something will be built on -- a
design choice, a claim that will go into `DECISIONS.md`, anything the owner will rely on. A session
that does neither never needs it. `INIT.md` section 2 carries the trigger. Where a wrong answer would be costly, being right wins over being
cheap. It names no model, setting or product on purpose: those change, and a written-down answer
stops people checking. Read your own tool's options instead.

---

## 1. Ask first whether the task needs a model at all

**Code is the cheapest and most exact worker.** Downloading, counting, comparing, sorting, matching
text, checking that links resolve: if a script can do it exactly, write the script. Use agents for
what needs reading and judgement.

## 2. The main session owns the result

Whatever is delegated, the session the owner is talking to is responsible for the conclusion. It
reads the material the conclusion rests on itself, and never reports a file as read when it has only
seen a summary of it.

## 3. Break the work up before spending on it

Most research falls into a few kinds of step, each needing different strength:

| Step | What it is | What it needs |
|---|---|---|
| Discovery | Finding what material exists | Breadth; cheap, wide, often scriptable |
| Extraction | Pulling set facts from known material | Care; bounded, checkable |
| Verification | Checking a claim against its source | Precision; the full context of the source |
| Synthesis | Working out what it all means | The strongest reasoning available |
| Challenge | Attacking the conclusion from outside | Independence; a fresh session, not the author |
| Production | Formatting, assembling, re-checking | Mechanical; scripts first |

**Match strength to risk, not to size.** A long, easy list is cheaper work than a short, decisive
exception.

## 4. The brief for a delegated task

Every piece of work handed to another agent states:

1. **The objective** -- the exact question or output.
2. **The scope** -- which files, sources, dates or systems; and **what is out of scope**.
3. **What it must not decide or change.** Delegated agents read and report; they do not write the
   project (`COORDINATION.md`).
4. **Which sources win** when sources disagree.
5. **The context it needs** -- definitions, surrounding material, assumptions.
6. **How to give evidence** -- the exact path or address, the place within it, the date or version,
   and the quotation or data.
7. **Labels** -- verified fact, a source's claim, opinion, inference, one-sided argument, or
   unresolved.
8. **What to do on a gap** -- report it. Never fill a gap with a guess.
9. **The shape of the answer**, and **the test for done**.
10. **Inputs already saved** -- work from those; do not fetch them again.
11. **A coverage list** -- end the answer by listing what was covered and what was not.
12. **Stop** after one bounded unit, and hand back.

Do not tell the agent the conclusion you hope for. An agent handed your answer tends to return it.

- **An agent that formats or assembles must not reword a quotation, change a qualifier, or choose
  between sources that disagree.** That is judgement, and belongs to the main session.
- **An agent that checks must be free to answer "false" or "cannot be checked".** Say so in the
  brief.
- **Escalate when a worker reports** ambiguity, conflict, missing context or higher stakes than
  expected: give that part a stronger setup. Do not split up judgement whose parts depend on each
  other.

## 5. Evidence rules delegation must not weaken

- **Read the whole relevant context,** not a fragment. A quotation without the exception after it is
  wrong.
- **Prefer the original** over a summary, a copy or a citation of it.
- **Keep provenance** -- where each fact came from, who said it and in what role, and when it was
  read.
- **Check it is current.** A superseded source is not evidence.
- **Agreement is not verification.** Two agents repeating one source is one source.
- **Keep the unresolved apart.** What could not be checked is labelled and kept out of conclusions.
- **A list of sources you were handed is a starting point, not the whole field.** Search for later
  and contrary material too.
- **Label one-sided work.** Research asked to argue one side says so on its face wherever it is
  used, and its estimates are an advocate's, not a probability.
- **Keep what matters:** the exact passage relied on, where it is, and when it was checked; and one
  line for each source looked at and set aside, or nobody can show it was looked at. Raw downloads go
  in a cache the project ignores, not in the records, each with its address, when it was taken and
  its version.

## 6. Spending less

- **Every step re-sends the whole conversation.** Long-running workers spend most of their cost
  re-reading. Keep delegated tasks short, and start fresh rather than continuing a long one.
- **Fetch each source once, by script, and save it.** Work from the saved copy.
- **Triage large sets by their snippets** before reading in full -- but test the filter: read in full
  about one in five of what it discarded, at least one per batch. If any of them mattered, read the
  whole batch and fix the search. A snippet should include the surrounding paragraphs, and each
  document's opening and end.
- **A checking script reports how many items it checked,** so one that silently found nothing cannot
  pass as clean. A clean result proves only what the script compared. Keep the script beside the
  result it produced.
- **Retries belong in scripts,** which retry for free. Never loop retries through an agent: each
  one costs a whole turn.
- **Long work across sittings:** run each unit in a fresh session that resumes from checkpoint files,
  so nothing depends on an old conversation. The main session is the most expensive conversation of
  all: keep raw output out of it.
- **Review in proportion.** Re-running a script is proof; paying a strong agent to re-read a
  mechanical result is waste.
- **Watch the cost as you go.** If it runs high, narrow the task and save progress; never lower the
  standard to fit.

## 7. Choosing a model and effort for each agent

- **Choose both for each delegated task,** from what your own tool offers. Do not assume.
- **An unset effort is not a low one.** An agent you cannot set it for may inherit the session's.
- **Record what you set** along with what the agent checked. "An agent checked it" is not a record.
- **Limits stop agents mid-task,** and what they had not saved is lost. Long tasks save progress to
  disk as they go.
- **If a limit forces a change of model, tell the owner** rather than switching quietly: it changes
  what produced the result.
- **Never write passing state into a rules file** -- which model is out of allowance today, which
  host is refusing this week. It goes stale, and a stale rule is believed.
- **Ask the owner before launching a very large number of agents** -- around fifteen or more at once
  -- and before any delegated run would write, move or delete the owner's things.

## 8. Retrieving from the web

`KNOWN-ISSUES.md` lists the traps: summarising fetch layers, silent truncation, "not found" that is
not absence, and hosts that refuse. In addition:

- **When testing whether something exists, do not lead.** Ask for the item without naming the answer
  you expect.
- **Learn a document's length or range before quoting a place in it.** A place outside the range is
  invented.
- **Fetch every quotation the conclusion rests on twice, asked differently,** and treat any
  difference between the two as unchecked. Asking twice at the same address may only re-read a
  copy the tool saved, which repeats any cut-off and looks like confirmation: to test the fetch
  itself, use another form of the address (another page, format or version) or come back later.
- **A search may not match other forms of a word.** Try each wording -- singular and plural, other
  phrasings -- before saying something is absent. The same number of results does not mean the same
  results.
- **Failures can be cached** and look like a stable pattern. Change the request before believing one.
- **Text taken from a web page can gain characters,** such as brackets around links. Take exact
  quotations from the original document.
- **A concession from a source asked to argue the other way is not confirmation.**
- **Obey each site's rules for automated access,** whatever the tool. Do not route around a refusal
  with another tool.
- **Space out requests to a site even when it has not refused.** After a handful of failures, record
  the source as unreachable for now, with when to try again, and leave the claim unchecked. Never
  fill the gap from a second-hand source.

## 9. Where the results go

Each piece of research is written up in its own file, `docs/project/work/research/<topic>.md`, in the
layout its guide gives (`guides/RESEARCH-FILE.md`): the question; the answer in plain words; how sure
we are; the evidence, each claim with its source, place and date checked; what is unresolved; the
sources set aside; and what uses it. Downloads go in `research/cache/`, which git ignores. A
decision that rests on research links to its file.

## 10. Before calling it done

Research something will be built on is not finished until:

- every question has an answer, or is marked unresolved;
- every claim the conclusion rests on has a checked source and a place within it;
- fact, a source's claim, opinion and inference are visibly apart;
- the strongest case against the conclusion has been looked at;
- the conclusion says what it depends on, and what would change it;
- an independent session has challenged anything consequential or doubtful, looking for: missing
  evidence, hidden assumptions, exceptions and other readings, out-of-date facts, the strongest
  contrary explanation, what follows if the conclusion is wrong, and the smallest correction needed;
- links, quotations and figures have been re-checked, by script where possible; and
- the main session has read the result and stands behind it.

The session that produced a consequential conclusion hands it over as ready for review, not as
finally accepted.

## 11. Common failures

- The strongest setup for everything, or the cheapest for everything.
- A summary reported as a reading.
- A fragment verified without its context.
- A reviewer told the answer in advance.
- Repeated agent claims treated as separate evidence.
- Difficult parts dropped without saying so.
- An agent used for work a script does exactly.
- A clean result trusted from a script that was never seen to fail.

## 12. The pattern, end to end

1. Define the question, the stakes, the output and the test for done.
2. Scripts gather and save the material, with where it came from.
3. Scripts run the mechanical checks and list the defects.
4. Short, bounded agents extract and check what must be read, from the saved copies.
5. The strongest reasoning does the synthesis.
6. An independent session attacks the conclusion, given the sources, not the author's history.
7. The main session settles the challenge against the evidence, and records what is still uncertain.
8. Scripts re-run the checks on the final result.
