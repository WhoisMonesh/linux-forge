# [Post-Deploy Regression] DR Game-Day Checklist: iam (gameday)

Following the latest release window, canary verification caught a regression on **DR Game-Day Checklist: iam (gameday)** (`SR298`).

- **Host / File:** `/opt/sre/gameday/iam.md`
- **Expected baseline:** **`Game Day: iam`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/sre/gameday/iam.md` without replacing the entire file with a stub.
- Restore **`Game Day: iam`** and confirm the configuration parses cleanly.
