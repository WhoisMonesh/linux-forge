# [Staging Promotion Blocker] TF Security Group: Vault API SG

Release automation paused promotion for **TF Security Group: Vault API SG** (`T100`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/terraform/security/sg_vault_api.tf`
- **Validation check:** Expects **`from_port = 8200`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/terraform/security/sg_vault_api.tf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
