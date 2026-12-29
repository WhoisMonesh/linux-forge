# [Staging Promotion Blocker] TF Security Group: Loki Ingestion SG

Release automation paused promotion for **TF Security Group: Loki Ingestion SG** (`T099`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/terraform/security/sg_loki_push.tf`
- **Validation check:** Expects **`from_port = 3100`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/terraform/security/sg_loki_push.tf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
