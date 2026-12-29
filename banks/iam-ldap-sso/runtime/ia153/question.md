# [Staging Promotion Blocker] SSSD Domain Profile: dns (sssd)

Release automation paused promotion for **SSSD Domain Profile: dns (sssd)** (`IA153`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/sssd/conf.d/dns.conf`
- **Validation check:** Expects **`[domain/dns.internal]`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/sssd/conf.d/dns.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
