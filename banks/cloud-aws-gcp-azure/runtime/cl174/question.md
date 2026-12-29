# [Staging Promotion Blocker] GCP IAM Role Binding Spec for nova

Release automation paused promotion for **GCP IAM Role Binding Spec for nova** (`CL174`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/cloud/gcp/iam/nova.yaml`
- **Validation check:** Expects **`serviceAccount:nova@prod-proj.iam.gserviceaccount.com`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/cloud/gcp/iam/nova.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
