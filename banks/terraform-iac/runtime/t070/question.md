# [Post-Deploy Regression] Terraform Module Call: bastion

Following the latest release window, canary verification caught a regression on **Terraform Module Call: bastion** (`T070`).

- **Host / File:** `/opt/terraform/modules/bastion/main.tf`
- **Expected baseline:** **`module "bastion"`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/terraform/modules/bastion/main.tf` without replacing the entire file with a stub.
- Restore **`module "bastion"`** and confirm the configuration parses cleanly.
