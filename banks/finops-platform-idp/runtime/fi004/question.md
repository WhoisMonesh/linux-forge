# [Post-Deploy Regression] Backstage Component YAML: api (backstage)

Following the latest release window, canary verification caught a regression on **Backstage Component YAML: api (backstage)** (`FI004`).

- **Host / File:** `/opt/idp/backstage/api.yaml`
- **Expected baseline:** **`owner: team-api`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/idp/backstage/api.yaml` without replacing the entire file with a stub.
- Restore **`owner: team-api`** and confirm the configuration parses cleanly.
