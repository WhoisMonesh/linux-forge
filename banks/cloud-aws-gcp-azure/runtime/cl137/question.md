# [Post-Deploy Regression] GCP IAM Role Binding Spec for cobalt

Following the latest release window, canary verification caught a regression on **GCP IAM Role Binding Spec for cobalt** (`CL137`).

- **Host / File:** `/opt/cloud/gcp/iam/cobalt.yaml`
- **Expected baseline:** **`serviceAccount:cobalt@prod-proj.iam.gserviceaccount.com`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/gcp/iam/cobalt.yaml` without replacing the entire file with a stub.
- Restore **`serviceAccount:cobalt@prod-proj.iam.gserviceaccount.com`** and confirm the configuration parses cleanly.
