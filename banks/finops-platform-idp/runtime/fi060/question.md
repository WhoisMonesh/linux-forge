# [Post-Deploy Regression] Backstage Component YAML: map (backstage)

Following the latest release window, canary verification caught a regression on **Backstage Component YAML: map (backstage)** (`FI060`).

- **Host / File:** `/opt/idp/backstage/map.yaml`
- **Expected baseline:** **`owner: team-map`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/idp/backstage/map.yaml` without replacing the entire file with a stub.
- Restore **`owner: team-map`** and confirm the configuration parses cleanly.
