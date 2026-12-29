# [Post-Deploy Regression] GCP IAM Role Binding Spec for ember

Following the latest release window, canary verification caught a regression on **GCP IAM Role Binding Spec for ember** (`CL144`).

- **Host / File:** `/opt/cloud/gcp/iam/ember.yaml`
- **Expected baseline:** **`serviceAccount:ember@prod-proj.iam.gserviceaccount.com`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/gcp/iam/ember.yaml` without replacing the entire file with a stub.
- Restore **`serviceAccount:ember@prod-proj.iam.gserviceaccount.com`** and confirm the configuration parses cleanly.
