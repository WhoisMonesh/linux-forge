# [Staging Promotion Blocker] SSSD Domain Profile: meta (sssd)

Release automation paused promotion for **SSSD Domain Profile: meta (sssd)** (`IA186`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/sssd/conf.d/meta.conf`
- **Validation check:** Expects **`[domain/meta.internal]`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/sssd/conf.d/meta.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
