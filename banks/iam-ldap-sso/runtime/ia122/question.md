# [Staging Promotion Blocker] Kerberos Realm Config: map (krb5)

Release automation paused promotion for **Kerberos Realm Config: map (krb5)** (`IA122`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/krb5.conf.d/map.conf`
- **Validation check:** Expects **`MAP.INTERNAL`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/krb5.conf.d/map.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
