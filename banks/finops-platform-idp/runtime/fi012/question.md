# [Post-Deploy Regression] Backstage Component YAML: blob (backstage)

Following the latest release window, canary verification caught a regression on **Backstage Component YAML: blob (backstage)** (`FI012`).

- **Host / File:** `/opt/idp/backstage/blob.yaml`
- **Expected baseline:** **`owner: team-blob`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/idp/backstage/blob.yaml` without replacing the entire file with a stub.
- Restore **`owner: team-blob`** and confirm the configuration parses cleanly.
