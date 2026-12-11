# Known issues

> **Framework file.** Edit it only to make a decided change to the framework itself -- rarely, and
> never casually. Project work, preferences and anything that grows with the project belong in the
> project's own files. To change one of these rules for one project, add a patch instead.

Traps in tools and environments that sessions keep falling into. Read this when something behaves
oddly. Each entry says what happens and what to do. A project's own traps go in its
`FEATURE_NOTES.md`, not here.

---

## Files and text

- **Non-ASCII characters break some editing tools.** Tools that edit by matching text can fail to
  match curly quotes, long dashes or emoji. Framework files and the project's working files are ASCII only
  (`WORKING-RULES.md`, section 1): `--` for a dash, `->` for an arrow, straight quotes. Check with a
  search for any byte above 127.
- **Control bytes hide inside the ASCII range.** A stray NUL or DEL byte passes an ASCII check, but
  makes tools treat the file as binary; some searches then silently show nothing. Check separately
  for bytes 0 to 31 (other than tab, newline and carriage return) and 127.
- **Writing that check can create the byte it checks for.** An escape sequence for a control byte,
  written inside a string or a heredoc that expands escapes, becomes the byte itself. Describe the
  check in words, or use a raw string or a quoted heredoc.
- **On Windows, `bash` may not be Git Bash.** Typed in PowerShell or a command prompt, `bash` can
  start the Windows Subsystem for Linux instead, which sees paths differently. Run the scripts from
  Git Bash itself, or call it by its full path (usually `C:\Program Files\Git\bin\bash.exe`).
- **Scripts need the right line endings.** A bash script saved with Windows line endings fails with
  confusing errors. The repository's `.gitattributes` keeps `*.sh` files at Unix endings.

## Commands

- **Never inspect and write in one command.** If a single command both reads a file and overwrites
  it, you cannot act on what the read showed before the write has happened. Read as one step, decide,
  then write.
- **Reading the clock in the same command as a write** does not give you the time for that write
  (`WORKING-RULES.md`, section 2).
- **Read-only git commands can leave lock files** in a shared working tree. Use
  `git --no-optional-locks status` for status checks while others may be working.

## Sessions and connections

- **A compaction loses the rules along with the conversation.** After one, run `INIT.md` again
  before the next reply. The entry files are the only ones sure to be loaded again, which is why they
  say so.
- **A summary saying a build was under way is not permission to carry on.** `PIPELINE.md` says when
  an interrupted build may continue.
- **Connections to a device or workspace drop mid-session.** Wait, retry, then check which of your
  writes actually landed before carrying on. Write one complete unit per step, so a dropped step can
  be redone.
- **Some shells cannot delete files.** Move the file into a clearly named folder and tell the owner.
- **Question forms in chat tools can lose answers.** Ask in plain text (`WORKING-RULES.md`).

## Fetching from the web

- **A fetch tool's summary is not the page.** Fetch layers can shorten, summarise, drop qualifiers or
  refuse to quote. For anything that matters, get the original text and read it.
- **A "not found" from a fetch tool is not proof of absence.** The layer may have failed, been
  refused, or been cut off. Read its error, and check another way before concluding.
- **Back off a refusing host, not just the request.** Wait longer between tries -- minutes, then tens
  of minutes -- and stop after a handful. Follow each site's rules for automated access whatever the
  tool.
