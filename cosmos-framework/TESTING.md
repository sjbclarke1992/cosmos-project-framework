# Testing

> **Framework file.** Edit it only to make a decided change to the framework itself -- rarely, and
> never casually. Project work, preferences and anything that grows with the project belong in the
> project's own files. To change one of these rules for one project, add a patch instead.

How the Actor checks a build before committing it (`PIPELINE.md`). It applies to every kind of
product: in code, a test; in writing or design, a check against what was asked for. The project's
own testing rules are in `docs/project/settings/CONVENTIONS.md` and add to these.

---

## The principles

1. **A test counts only once it has been seen to fail.** Break the thing it checks -- change the
   line, remove the rule -- run it, watch it fail, then put it back. A test that has never failed may
   be checking nothing.
2. **Capture, never invent.** When a test depends on what a real system returns, record a real
   response and test against that. An invented response tests your guess.
3. **Check the behaviour where it happens.** A result on the screen can hide a wrong value
   underneath. Read the part that produces it, not only what it shows.
4. **Never pin today's date.** A test that depends on the day it was written fails later for no
   reason. Fix the date inside the test.
5. **Test what ships.** Check the version that will be used -- the build, the exported file, the
   printed page -- not a stand-in that only resembles it.
6. **A script's clean result needs proof too.** Run a checking script once on input that must fail,
   and once on input that must pass, before trusting it.
7. **Use the cheapest check that answers the question.** A direct request before a browser, a text
   comparison before a screenshot. Save the expensive checks for what only they can show.

## Reporting

- Say what was checked and how, in the handoff log entry and the TODO item (`PIPELINE.md`).
- **When a test caught a fault, say so:** what was broken, and that the test caught it.
- **Say what was not checked**, and why: no access to a real account, no device of that kind, not
  yet live. An unchecked part is a `REVIEW [ ]` item, not a pass.
