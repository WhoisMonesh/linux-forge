# [Staging Promotion Blocker] SSSD Domain Profile: data (sssd)

Release automation paused promotion for **SSSD Domain Profile: data (sssd)** (`IA151`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/sssd/conf.d/data.conf`
- **Validation check:** Expects **`[domain/data.internal]`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/sssd/conf.d/data.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
