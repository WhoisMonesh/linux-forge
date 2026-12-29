# [Post-Deploy Regression] Define SRE SLO Document: incident-mttr

Following the latest release window, canary verification caught a regression on **Define SRE SLO Document: incident-mttr** (`O088`).

- **Host / File:** `/opt/sre/slos/incident-mttr.md`
- **Expected baseline:** **`30m`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/sre/slos/incident-mttr.md` without replacing the entire file with a stub.
- Restore **`30m`** and confirm the configuration parses cleanly.
