# cosmos-framework/guides/

> **Framework file.** Edit it only to make a decided change to the framework itself -- rarely, and
> never casually. Project work, preferences and anything that grows with the project belong in the
> project's own files. To change one of these rules for one project, add a patch instead.

One guide per project file: what the file is for, what goes in it, how to keep it, and the text
it starts with. When a guide's file does not exist yet, the agent creates it from that text. Each
file in a project opens with a one-line pointer to its guide here, so the rules can change on
upgrade without anyone touching the project's own files.

Settings, in `docs/project/settings/`: `PROJECT.md`, `CONVENTIONS.md`, `PREFERENCES.md`.

Working files, in `docs/project/work/`: `CURRENT_CONTEXT.md`, `THOUGHT_TREE.md`, `OPEN_POINTS.md`,
`DECISIONS.md`, `TODO.md`, `PROPOSALS.md`, `QUEUED_PROPOSAL.md`, `NEXT_PROPOSAL.md`, `HANDOFF_LOG.md`,
`FEATURE_NOTES.md`, `ACTIVE_WORK.md`, `PENDING_WRITES.md`; and one file per piece of research in
`research/`: `RESEARCH-FILE.md`. A file's archive, when it has one, is kept by
the same guide.

Patches, in `docs/project/framework-patches/`: `PATCHES.md`.

Each guide opens by naming its file, when it is created -- at start if missing, or when first
needed -- and when it is read.

