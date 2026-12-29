# [Post-Deploy Regression] Backstage Component YAML: cli (backstage)

Following the latest release window, canary verification caught a regression on **Backstage Component YAML: cli (backstage)** (`FI022`).

- **Host / File:** `/opt/idp/backstage/cli.yaml`
- **Expected baseline:** **`owner: team-cli`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/idp/backstage/cli.yaml` without replacing the entire file with a stub.
- Restore **`owner: team-cli`** and confirm the configuration parses cleanly.
