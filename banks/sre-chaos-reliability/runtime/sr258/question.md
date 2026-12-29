# [Post-Deploy Regression] DR Game-Day Checklist: batch (gameday)

Following the latest release window, canary verification caught a regression on **DR Game-Day Checklist: batch (gameday)** (`SR258`).

- **Host / File:** `/opt/sre/gameday/batch.md`
- **Expected baseline:** **`Game Day: batch`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/sre/gameday/batch.md` without replacing the entire file with a stub.
- Restore **`Game Day: batch`** and confirm the configuration parses cleanly.
