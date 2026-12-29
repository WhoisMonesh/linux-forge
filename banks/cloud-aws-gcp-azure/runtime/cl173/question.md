# [Staging Promotion Blocker] GCP IAM Role Binding Spec for node

Release automation paused promotion for **GCP IAM Role Binding Spec for node** (`CL173`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/cloud/gcp/iam/node.yaml`
- **Validation check:** Expects **`serviceAccount:node@prod-proj.iam.gserviceaccount.com`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/cloud/gcp/iam/node.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
