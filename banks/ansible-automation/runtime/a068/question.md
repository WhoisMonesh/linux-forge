# [Post-Deploy Regression] Vault/Vars Config for Role grafana_dash

Following the latest release window, canary verification caught a regression on **Vault/Vars Config for Role grafana_dash** (`A068`).

- **Host / File:** `/opt/ansible/group_vars/grafana_dash.yml`
- **Expected baseline:** **`role_name: grafana_dash`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/ansible/group_vars/grafana_dash.yml` without replacing the entire file with a stub.
- Restore **`role_name: grafana_dash`** and confirm the configuration parses cleanly.
