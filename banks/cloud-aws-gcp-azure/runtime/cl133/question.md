# [Staging Promotion Blocker] GCP IAM Role Binding Spec for carbon

Release automation paused promotion for **GCP IAM Role Binding Spec for carbon** (`CL133`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/cloud/gcp/iam/carbon.yaml`
- **Validation check:** Expects **`serviceAccount:carbon@prod-proj.iam.gserviceaccount.com`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/cloud/gcp/iam/carbon.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
