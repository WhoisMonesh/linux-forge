# [Post-Deploy Regression] Backstage Component YAML: cache (backstage)

Following the latest release window, canary verification caught a regression on **Backstage Component YAML: cache (backstage)** (`FI015`).

- **Host / File:** `/opt/idp/backstage/cache.yaml`
- **Expected baseline:** **`owner: team-cache`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/idp/backstage/cache.yaml` without replacing the entire file with a stub.
- Restore **`owner: team-cache`** and confirm the configuration parses cleanly.
