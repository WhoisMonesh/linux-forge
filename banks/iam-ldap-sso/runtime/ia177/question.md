# [Staging Promotion Blocker] SSSD Domain Profile: ing (sssd)

Release automation paused promotion for **SSSD Domain Profile: ing (sssd)** (`IA177`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/sssd/conf.d/ing.conf`
- **Validation check:** Expects **`[domain/ing.internal]`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/sssd/conf.d/ing.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
