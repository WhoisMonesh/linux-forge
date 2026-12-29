# [Post-Deploy Regression] Vault/Vars Config for Role loki_agent

Following the latest release window, canary verification caught a regression on **Vault/Vars Config for Role loki_agent** (`A069`).

- **Host / File:** `/opt/ansible/group_vars/loki_agent.yml`
- **Expected baseline:** **`role_name: loki_agent`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/ansible/group_vars/loki_agent.yml` without replacing the entire file with a stub.
- Restore **`role_name: loki_agent`** and confirm the configuration parses cleanly.
