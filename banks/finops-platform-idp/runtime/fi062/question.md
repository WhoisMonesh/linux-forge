# [Post-Deploy Regression] Backstage Component YAML: meta (backstage)

Following the latest release window, canary verification caught a regression on **Backstage Component YAML: meta (backstage)** (`FI062`).

- **Host / File:** `/opt/idp/backstage/meta.yaml`
- **Expected baseline:** **`owner: team-meta`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/idp/backstage/meta.yaml` without replacing the entire file with a stub.
- Restore **`owner: team-meta`** and confirm the configuration parses cleanly.
