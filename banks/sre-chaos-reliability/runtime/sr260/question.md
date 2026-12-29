# [Post-Deploy Regression] DR Game-Day Checklist: blob (gameday)

Following the latest release window, canary verification caught a regression on **DR Game-Day Checklist: blob (gameday)** (`SR260`).

- **Host / File:** `/opt/sre/gameday/blob.md`
- **Expected baseline:** **`Game Day: blob`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/sre/gameday/blob.md` without replacing the entire file with a stub.
- Restore **`Game Day: blob`** and confirm the configuration parses cleanly.
