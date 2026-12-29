# [Post-Deploy Regression] GCP IAM Role Binding Spec for iron

Following the latest release window, canary verification caught a regression on **GCP IAM Role Binding Spec for iron** (`CL156`).

- **Host / File:** `/opt/cloud/gcp/iam/iron.yaml`
- **Expected baseline:** **`serviceAccount:iron@prod-proj.iam.gserviceaccount.com`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/gcp/iam/iron.yaml` without replacing the entire file with a stub.
- Restore **`serviceAccount:iron@prod-proj.iam.gserviceaccount.com`** and confirm the configuration parses cleanly.
