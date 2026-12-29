# [Post-Deploy Regression] Backstage Component YAML: db (backstage)

Following the latest release window, canary verification caught a regression on **Backstage Component YAML: db (backstage)** (`FI028`).

- **Host / File:** `/opt/idp/backstage/db.yaml`
- **Expected baseline:** **`owner: team-db`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/idp/backstage/db.yaml` without replacing the entire file with a stub.
- Restore **`owner: team-db`** and confirm the configuration parses cleanly.
