# [Post-Deploy Regression] DR Game-Day Checklist: kiosk (gameday)

Following the latest release window, canary verification caught a regression on **DR Game-Day Checklist: kiosk (gameday)** (`SR305`).

- **Host / File:** `/opt/sre/gameday/kiosk.md`
- **Expected baseline:** **`Game Day: kiosk`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/sre/gameday/kiosk.md` without replacing the entire file with a stub.
- Restore **`Game Day: kiosk`** and confirm the configuration parses cleanly.
