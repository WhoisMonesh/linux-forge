# [Staging Promotion Blocker] GCP IAM Role Binding Spec for falcon

Release automation paused promotion for **GCP IAM Role Binding Spec for falcon** (`CL145`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/cloud/gcp/iam/falcon.yaml`
- **Validation check:** Expects **`serviceAccount:falcon@prod-proj.iam.gserviceaccount.com`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/cloud/gcp/iam/falcon.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
