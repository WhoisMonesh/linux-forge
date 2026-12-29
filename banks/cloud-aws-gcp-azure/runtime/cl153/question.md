# [Post-Deploy Regression] GCP IAM Role Binding Spec for harbor

Following the latest release window, canary verification caught a regression on **GCP IAM Role Binding Spec for harbor** (`CL153`).

- **Host / File:** `/opt/cloud/gcp/iam/harbor.yaml`
- **Expected baseline:** **`serviceAccount:harbor@prod-proj.iam.gserviceaccount.com`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/gcp/iam/harbor.yaml` without replacing the entire file with a stub.
- Restore **`serviceAccount:harbor@prod-proj.iam.gserviceaccount.com`** and confirm the configuration parses cleanly.
