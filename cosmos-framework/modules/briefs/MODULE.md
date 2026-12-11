# Module: briefs

> **Framework file.** Edit it only to make a decided change to the framework itself -- rarely, and
> never casually. Project work, preferences and anything that grows with the project belong in the
> project's own files. To change one of these rules for one project, add a patch instead.

**What it adds:** one short brief per conversation, so a conversation can be picked up where it was
left -- in a new session, on another machine, or after the old one has ended.

**Switched on** by listing `briefs` under "Modules switched on" in `docs/project/settings/PROJECT.md`.

## What it adds to start-up

After INIT section 1, list `docs/project/work/briefs/` and **read in full the brief of the
conversation you are continuing.** If the owner's first message does not make clear whether you are
continuing one, or which, ask, naming each brief's title and status.

## The files

`docs/project/work/briefs/<conversation-title>.md`, one per conversation, named after the title the
owner sees, in lower case with hyphens: a conversation titled "Spring pricing review" writes
`spring-pricing-review.md`. A conversation that does not know its title asks the owner before writing
its first brief. The folder is created with the first brief.

## What a brief holds

What a new session needs to carry the conversation on, and no other file holds:

1. where things stand;
2. answers and reasons given only in the conversation;
3. the questions asked, open and answered;
4. the owner's own questions and proposals, and where each stands;
5. what waits on the owner;
6. **the conversation's open points, by number,** pointing to `OPEN_POINTS.md` -- never a copy of them.

It points to other files rather than repeating them. **`DECISIONS.md` wins** wherever the two
disagree, and the brief is corrected.

## The rules

- **Written whenever the conversation is handed over** (`HANDOVER`), before any push the owner asks
  for, and whenever the owner asks.
- **Rewritten whole, not added to**, holding only what is still relevant. Aim for under 100 lines.
- **It opens with a header:** the conversation's title, the machine it runs on, when it was written
  (a clock reading), and a one-line status.
- **Each conversation writes only its own brief,** under the lock like any file.
- **A conversation carrying on another's keeps that conversation's name** and writes its brief.

## Starting text

~~~markdown
> Guide: `cosmos-framework/modules/briefs/MODULE.md` -- read it before changing this file.

# Brief: <conversation title>

Machine: <name>. Written: YYYY-MM-DD HH:MM. Status: <one line>.

## Where things stand

## Answered only in conversation

## Questions asked

## The owner's questions and proposals

## Waiting on the owner

## Open points
See `OPEN_POINTS.md`: <numbers>.
~~~
