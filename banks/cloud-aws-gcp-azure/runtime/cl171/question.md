# [Staging Promotion Blocker] GCP IAM Role Binding Spec for nexus

Release automation paused promotion for **GCP IAM Role Binding Spec for nexus** (`CL171`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/cloud/gcp/iam/nexus.yaml`
- **Validation check:** Expects **`serviceAccount:nexus@prod-proj.iam.gserviceaccount.com`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/cloud/gcp/iam/nexus.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
