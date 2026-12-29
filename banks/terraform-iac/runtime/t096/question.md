# [Staging Promotion Blocker] TF Security Group: EKS Control Plane API SG

Release automation paused promotion for **TF Security Group: EKS Control Plane API SG** (`T096`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/terraform/security/sg_eks_api.tf`
- **Validation check:** Expects **`from_port = 6443`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/terraform/security/sg_eks_api.tf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
