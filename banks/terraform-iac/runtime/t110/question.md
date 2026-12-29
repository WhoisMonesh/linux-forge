# [Staging Promotion Blocker] TF Security Group: Internal NTP SG

Release automation paused promotion for **TF Security Group: Internal NTP SG** (`T110`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/terraform/security/sg_ntp_123.tf`
- **Validation check:** Expects **`from_port = 123`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/terraform/security/sg_ntp_123.tf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
