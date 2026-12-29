# [Staging Promotion Blocker] SSSD Domain Profile: cert (sssd)

Release automation paused promotion for **SSSD Domain Profile: cert (sssd)** (`IA143`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/sssd/conf.d/cert.conf`
- **Validation check:** Expects **`[domain/cert.internal]`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/sssd/conf.d/cert.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
