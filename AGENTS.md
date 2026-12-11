# AGENTS.md

This project keeps its plans, decisions and open questions in plain-text files that people and AI
agents both read and edit. The rules for those files are in `cosmos-framework/`. This file is only
the way in.

## Before anything else

Read `cosmos-framework/INIT.md` and follow it:

1. at the start of every session, before your first reply;
2. again after any compaction, before your next reply. You can tell one has happened when your
   context opens with a summary of earlier work instead of the conversation itself.

The second matters as much as the first. A compacted session has lost the rules along with
everything else, and this file is the only one sure to be loaded again.

## Never edit `cosmos-framework/`

Those files are the framework's rules. They are replaced whole on upgrade, so an edit there is lost
then, and until then it changes the rules without anyone having decided to. Rules and preferences
for this project go in `docs/project/settings/`.

## If you are a person

Start in the same place. `cosmos-framework/INIT.md` says what each file is for and the order to read
them in.
