# [Staging Promotion Blocker] GCP IAM Role Binding Spec for kite

Release automation paused promotion for **GCP IAM Role Binding Spec for kite** (`CL160`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/cloud/gcp/iam/kite.yaml`
- **Validation check:** Expects **`serviceAccount:kite@prod-proj.iam.gserviceaccount.com`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/cloud/gcp/iam/kite.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
