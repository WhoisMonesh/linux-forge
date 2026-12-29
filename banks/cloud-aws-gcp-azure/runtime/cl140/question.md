# [Staging Promotion Blocker] GCP IAM Role Binding Spec for crown

Release automation paused promotion for **GCP IAM Role Binding Spec for crown** (`CL140`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/cloud/gcp/iam/crown.yaml`
- **Validation check:** Expects **`serviceAccount:crown@prod-proj.iam.gserviceaccount.com`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/cloud/gcp/iam/crown.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
