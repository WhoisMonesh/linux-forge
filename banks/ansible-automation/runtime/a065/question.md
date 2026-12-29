# [Post-Deploy Regression] Vault/Vars Config for Role kafka_broker

Following the latest release window, canary verification caught a regression on **Vault/Vars Config for Role kafka_broker** (`A065`).

- **Host / File:** `/opt/ansible/group_vars/kafka_broker.yml`
- **Expected baseline:** **`role_name: kafka_broker`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/ansible/group_vars/kafka_broker.yml` without replacing the entire file with a stub.
- Restore **`role_name: kafka_broker`** and confirm the configuration parses cleanly.
