# cosmos-framework/tools/

> **Framework file.** Edit it only to make a decided change to the framework itself -- rarely, and
> never casually. Project work, preferences and anything that grows with the project belong in the
> project's own files. To change one of these rules for one project, add a patch instead.

Scripts the framework uses. Each is written in bash first, so it runs on Mac, Linux and Windows with
Git Bash, with a PowerShell twin for Windows machines without bash. Run them from the project's root.

| Script | What it does |
|---|---|
| `start-check.sh`, `start-check.ps1` | The start check (INIT step 10): days since the last cleanup, the size of the start-up files, and framework files changed since the release. Reports; decides nothing. |
| `check-lock.sh`, `check-lock.ps1` | Reads `ACTIVE_WORK.md`: exit 0 if you may write, 1 if someone else holds the lock (`COORDINATION.md`). |
| `tests/run-check-lock-tests.sh`, `.ps1` | Runs both lock checks against the same cases in `tests/check-lock/`. |
| `make-fingerprints.sh`, `.ps1` | Writes `FINGERPRINTS` for a release. A project never runs it. |
