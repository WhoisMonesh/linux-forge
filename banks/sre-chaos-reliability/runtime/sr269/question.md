# [Post-Deploy Regression] DR Game-Day Checklist: ci (gameday)

Following the latest release window, canary verification caught a regression on **DR Game-Day Checklist: ci (gameday)** (`SR269`).

- **Host / File:** `/opt/sre/gameday/ci.md`
- **Expected baseline:** **`Game Day: ci`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/sre/gameday/ci.md` without replacing the entire file with a stub.
- Restore **`Game Day: ci`** and confirm the configuration parses cleanly.
