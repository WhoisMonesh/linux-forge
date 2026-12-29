# [Post-Deploy Regression] Vault/Vars Config for Role backup_s3

Following the latest release window, canary verification caught a regression on **Vault/Vars Config for Role backup_s3** (`A078`).

- **Host / File:** `/opt/ansible/group_vars/backup_s3.yml`
- **Expected baseline:** **`role_name: backup_s3`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/ansible/group_vars/backup_s3.yml` without replacing the entire file with a stub.
- Restore **`role_name: backup_s3`** and confirm the configuration parses cleanly.
