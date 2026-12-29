# [Post-Deploy Regression] GCP IAM Role Binding Spec for mercury

Following the latest release window, canary verification caught a regression on **GCP IAM Role Binding Spec for mercury** (`CL168`).

- **Host / File:** `/opt/cloud/gcp/iam/mercury.yaml`
- **Expected baseline:** **`serviceAccount:mercury@prod-proj.iam.gserviceaccount.com`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/gcp/iam/mercury.yaml` without replacing the entire file with a stub.
- Restore **`serviceAccount:mercury@prod-proj.iam.gserviceaccount.com`** and confirm the configuration parses cleanly.
