# [Post-Deploy Regression] DR Game-Day Checklist: git (gameday)

Following the latest release window, canary verification caught a regression on **DR Game-Day Checklist: git (gameday)** (`SR291`).

- **Host / File:** `/opt/sre/gameday/git.md`
- **Expected baseline:** **`Game Day: git`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/sre/gameday/git.md` without replacing the entire file with a stub.
- Restore **`Game Day: git`** and confirm the configuration parses cleanly.
