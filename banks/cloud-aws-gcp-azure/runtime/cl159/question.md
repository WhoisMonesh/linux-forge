# [Staging Promotion Blocker] GCP IAM Role Binding Spec for kernel

Release automation paused promotion for **GCP IAM Role Binding Spec for kernel** (`CL159`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/cloud/gcp/iam/kernel.yaml`
- **Validation check:** Expects **`serviceAccount:kernel@prod-proj.iam.gserviceaccount.com`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/cloud/gcp/iam/kernel.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
