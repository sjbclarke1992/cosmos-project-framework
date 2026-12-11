# Guide: PENDING_WRITES.md

> **Framework file.** Edit it only to make a decided change to the framework itself -- rarely, and
> never casually. Project work, preferences and anything that grows with the project belong in the
> project's own files. To change one of these rules for one project, add a patch instead.

**The file:** `docs/project/work/PENDING_WRITES.md`. **Created:** at start, if missing. **Read:**
whenever a lock clears.

## What it is for

Edits that are ready but cannot be made, because another writer holds a lock on the file. Without it,
the blocked edit lives only in the conversation, and a conversation ends. It is a queue, not a record.

## How to keep it

- When an edit is blocked by someone else's lock, add an entry here instead of carrying it in the
  conversation: who is waiting, which file, and the edit itself, in enough detail that anyone could
  apply it.
- Whenever a lock clears, check this file. Apply the entries that are yours, then delete them.
- Writing here needs no lock on the blocked file, but this file is itself written under the usual
  rules (`COORDINATION.md`).

~~~markdown
## <who is waiting> -- <file> -- YYYY-MM-DD HH:MM
The edit: what to change, and where, exactly.
~~~

## Starting text

~~~markdown
> Guide: `cosmos-framework/guides/PENDING_WRITES.md` -- read it before changing this file.

# Pending writes

Edits waiting on another writer's lock. Apply your own when the lock clears, then delete them.
~~~
