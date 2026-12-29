# [Post-Deploy Regression] GCP IAM Role Binding Spec for frost

Following the latest release window, canary verification caught a regression on **GCP IAM Role Binding Spec for frost** (`CL149`).

- **Host / File:** `/opt/cloud/gcp/iam/frost.yaml`
- **Expected baseline:** **`serviceAccount:frost@prod-proj.iam.gserviceaccount.com`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/gcp/iam/frost.yaml` without replacing the entire file with a stub.
- Restore **`serviceAccount:frost@prod-proj.iam.gserviceaccount.com`** and confirm the configuration parses cleanly.
