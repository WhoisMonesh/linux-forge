# [Staging Promotion Blocker] TF Security Group: Private PostgreSQL SG

Release automation paused promotion for **TF Security Group: Private PostgreSQL SG** (`T092`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/terraform/security/sg_postgres_priv.tf`
- **Validation check:** Expects **`from_port = 5432`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/terraform/security/sg_postgres_priv.tf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
