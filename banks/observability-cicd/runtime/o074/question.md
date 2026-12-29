# [Post-Deploy Regression] Define SRE SLO Document: checkout-availability

Following the latest release window, canary verification caught a regression on **Define SRE SLO Document: checkout-availability** (`O074`).

- **Host / File:** `/opt/sre/slos/checkout-availability.md`
- **Expected baseline:** **`99.99%`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/sre/slos/checkout-availability.md` without replacing the entire file with a stub.
- Restore **`99.99%`** and confirm the configuration parses cleanly.
