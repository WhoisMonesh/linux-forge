# [Post-Deploy Regression] GCP IAM Role Binding Spec for granite

Following the latest release window, canary verification caught a regression on **GCP IAM Role Binding Spec for granite** (`CL152`).

- **Host / File:** `/opt/cloud/gcp/iam/granite.yaml`
- **Expected baseline:** **`serviceAccount:granite@prod-proj.iam.gserviceaccount.com`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/gcp/iam/granite.yaml` without replacing the entire file with a stub.
- Restore **`serviceAccount:granite@prod-proj.iam.gserviceaccount.com`** and confirm the configuration parses cleanly.
