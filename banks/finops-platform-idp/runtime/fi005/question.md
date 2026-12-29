# [Post-Deploy Regression] Backstage Component YAML: app (backstage)

Following the latest release window, canary verification caught a regression on **Backstage Component YAML: app (backstage)** (`FI005`).

- **Host / File:** `/opt/idp/backstage/app.yaml`
- **Expected baseline:** **`owner: team-app`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/idp/backstage/app.yaml` without replacing the entire file with a stub.
- Restore **`owner: team-app`** and confirm the configuration parses cleanly.
