# [Staging Promotion Blocker] SSSD Domain Profile: fin (sssd)

Release automation paused promotion for **SSSD Domain Profile: fin (sssd)** (`IA161`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/sssd/conf.d/fin.conf`
- **Validation check:** Expects **`[domain/fin.internal]`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/sssd/conf.d/fin.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
