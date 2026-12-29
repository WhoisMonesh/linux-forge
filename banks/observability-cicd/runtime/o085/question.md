# [Post-Deploy Regression] Define SRE SLO Document: cdn-cache-hit

Following the latest release window, canary verification caught a regression on **Define SRE SLO Document: cdn-cache-hit** (`O085`).

- **Host / File:** `/opt/sre/slos/cdn-cache-hit.md`
- **Expected baseline:** **`95%`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/sre/slos/cdn-cache-hit.md` without replacing the entire file with a stub.
- Restore **`95%`** and confirm the configuration parses cleanly.
