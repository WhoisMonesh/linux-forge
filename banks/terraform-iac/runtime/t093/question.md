# [Post-Deploy Regression] TF Security Group: Private MySQL SG

Following the latest release window, canary verification caught a regression on **TF Security Group: Private MySQL SG** (`T093`).

- **Host / File:** `/opt/terraform/security/sg_mysql_priv.tf`
- **Expected baseline:** **`from_port = 3306`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/terraform/security/sg_mysql_priv.tf` without replacing the entire file with a stub.
- Restore **`from_port = 3306`** and confirm the configuration parses cleanly.
