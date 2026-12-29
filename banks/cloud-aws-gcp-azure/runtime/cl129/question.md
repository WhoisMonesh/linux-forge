# [Post-Deploy Regression] GCP IAM Role Binding Spec for apex

Following the latest release window, canary verification caught a regression on **GCP IAM Role Binding Spec for apex** (`CL129`).

- **Host / File:** `/opt/cloud/gcp/iam/apex.yaml`
- **Expected baseline:** **`serviceAccount:apex@prod-proj.iam.gserviceaccount.com`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/gcp/iam/apex.yaml` without replacing the entire file with a stub.
- Restore **`serviceAccount:apex@prod-proj.iam.gserviceaccount.com`** and confirm the configuration parses cleanly.
