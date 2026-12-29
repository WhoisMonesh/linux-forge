# [Post-Deploy Regression] DR Game-Day Checklist: data (gameday)

Following the latest release window, canary verification caught a regression on **DR Game-Day Checklist: data (gameday)** (`SR275`).

- **Host / File:** `/opt/sre/gameday/data.md`
- **Expected baseline:** **`Game Day: data`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/sre/gameday/data.md` without replacing the entire file with a stub.
- Restore **`Game Day: data`** and confirm the configuration parses cleanly.
