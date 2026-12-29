# [Post-Deploy Regression] DR Game-Day Checklist: auto (gameday)

Following the latest release window, canary verification caught a regression on **DR Game-Day Checklist: auto (gameday)** (`SR256`).

- **Host / File:** `/opt/sre/gameday/auto.md`
- **Expected baseline:** **`Game Day: auto`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/sre/gameday/auto.md` without replacing the entire file with a stub.
- Restore **`Game Day: auto`** and confirm the configuration parses cleanly.
