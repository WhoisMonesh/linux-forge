# [Post-Deploy Regression] GCP IAM Role Binding Spec for epsilon

Following the latest release window, canary verification caught a regression on **GCP IAM Role Binding Spec for epsilon** (`CL125`).

- **Host / File:** `/opt/cloud/gcp/iam/epsilon.yaml`
- **Expected baseline:** **`serviceAccount:epsilon@prod-proj.iam.gserviceaccount.com`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/gcp/iam/epsilon.yaml` without replacing the entire file with a stub.
- Restore **`serviceAccount:epsilon@prod-proj.iam.gserviceaccount.com`** and confirm the configuration parses cleanly.
