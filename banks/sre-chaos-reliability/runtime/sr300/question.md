# [Post-Deploy Regression] DR Game-Day Checklist: img (gameday)

Following the latest release window, canary verification caught a regression on **DR Game-Day Checklist: img (gameday)** (`SR300`).

- **Host / File:** `/opt/sre/gameday/img.md`
- **Expected baseline:** **`Game Day: img`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/sre/gameday/img.md` without replacing the entire file with a stub.
- Restore **`Game Day: img`** and confirm the configuration parses cleanly.
