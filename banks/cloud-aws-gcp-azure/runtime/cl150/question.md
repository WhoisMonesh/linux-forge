# [Post-Deploy Regression] GCP IAM Role Binding Spec for fusion

Following the latest release window, canary verification caught a regression on **GCP IAM Role Binding Spec for fusion** (`CL150`).

- **Host / File:** `/opt/cloud/gcp/iam/fusion.yaml`
- **Expected baseline:** **`serviceAccount:fusion@prod-proj.iam.gserviceaccount.com`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/gcp/iam/fusion.yaml` without replacing the entire file with a stub.
- Restore **`serviceAccount:fusion@prod-proj.iam.gserviceaccount.com`** and confirm the configuration parses cleanly.
