# [Staging Promotion Blocker] GCP IAM Role Binding Spec for helix

Release automation paused promotion for **GCP IAM Role Binding Spec for helix** (`CL154`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/cloud/gcp/iam/helix.yaml`
- **Validation check:** Expects **`serviceAccount:helix@prod-proj.iam.gserviceaccount.com`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/cloud/gcp/iam/helix.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
