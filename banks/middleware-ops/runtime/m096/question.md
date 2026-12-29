# [Staging Promotion Blocker] Nightly LDAP Directory Sync Cron

Release automation paused promotion for **Nightly LDAP Directory Sync Cron** (`M096`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/cron.d/ldap-sync`
- **Validation check:** Expects **`15 2 * * * root /usr/local/bin/ldap-sync.sh`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/cron.d/ldap-sync` in place.
- Re-verify the updated file contents and ensure no stale value remains.
