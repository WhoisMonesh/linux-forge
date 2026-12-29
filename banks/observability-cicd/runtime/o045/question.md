# [Post-Deploy Regression] Loki Log Shipper Pipeline: ansible-runs

Following the latest release window, canary verification caught a regression on **Loki Log Shipper Pipeline: ansible-runs** (`O045`).

- **Host / File:** `/opt/logging/ansible-runs.yml`
- **Expected baseline:** **`name: ansible-runs`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/logging/ansible-runs.yml` without replacing the entire file with a stub.
- Restore **`name: ansible-runs`** and confirm the configuration parses cleanly.
