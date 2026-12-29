# [Post-Deploy Regression] GCP IAM Role Binding Spec for orbit

Following the latest release window, canary verification caught a regression on **GCP IAM Role Binding Spec for orbit** (`CL177`).

- **Host / File:** `/opt/cloud/gcp/iam/orbit.yaml`
- **Expected baseline:** **`serviceAccount:orbit@prod-proj.iam.gserviceaccount.com`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/gcp/iam/orbit.yaml` without replacing the entire file with a stub.
- Restore **`serviceAccount:orbit@prod-proj.iam.gserviceaccount.com`** and confirm the configuration parses cleanly.
