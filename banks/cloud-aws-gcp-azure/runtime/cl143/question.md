# [Post-Deploy Regression] GCP IAM Role Binding Spec for edge

Following the latest release window, canary verification caught a regression on **GCP IAM Role Binding Spec for edge** (`CL143`).

- **Host / File:** `/opt/cloud/gcp/iam/edge.yaml`
- **Expected baseline:** **`serviceAccount:edge@prod-proj.iam.gserviceaccount.com`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/gcp/iam/edge.yaml` without replacing the entire file with a stub.
- Restore **`serviceAccount:edge@prod-proj.iam.gserviceaccount.com`** and confirm the configuration parses cleanly.
