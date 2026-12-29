# [Staging Promotion Blocker] GCP IAM Role Binding Spec for cedar

Release automation paused promotion for **GCP IAM Role Binding Spec for cedar** (`CL134`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/cloud/gcp/iam/cedar.yaml`
- **Validation check:** Expects **`serviceAccount:cedar@prod-proj.iam.gserviceaccount.com`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/cloud/gcp/iam/cedar.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
