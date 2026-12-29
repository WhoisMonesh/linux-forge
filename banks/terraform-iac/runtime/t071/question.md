# [Post-Deploy Regression] Terraform Module Call: vpn_gateway

Following the latest release window, canary verification caught a regression on **Terraform Module Call: vpn_gateway** (`T071`).

- **Host / File:** `/opt/terraform/modules/vpn_gateway/main.tf`
- **Expected baseline:** **`module "vpn_gateway"`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/terraform/modules/vpn_gateway/main.tf` without replacing the entire file with a stub.
- Restore **`module "vpn_gateway"`** and confirm the configuration parses cleanly.
