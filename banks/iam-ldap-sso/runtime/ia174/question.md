# [Staging Promotion Blocker] SSSD Domain Profile: iam (sssd)

Release automation paused promotion for **SSSD Domain Profile: iam (sssd)** (`IA174`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/sssd/conf.d/iam.conf`
- **Validation check:** Expects **`[domain/iam.internal]`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/sssd/conf.d/iam.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
