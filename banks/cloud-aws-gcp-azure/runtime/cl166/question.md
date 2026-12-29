# [Post-Deploy Regression] GCP IAM Role Binding Spec for matrix

Following the latest release window, canary verification caught a regression on **GCP IAM Role Binding Spec for matrix** (`CL166`).

- **Host / File:** `/opt/cloud/gcp/iam/matrix.yaml`
- **Expected baseline:** **`serviceAccount:matrix@prod-proj.iam.gserviceaccount.com`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/gcp/iam/matrix.yaml` without replacing the entire file with a stub.
- Restore **`serviceAccount:matrix@prod-proj.iam.gserviceaccount.com`** and confirm the configuration parses cleanly.
