# [Staging Promotion Blocker] Kerberos Realm Config: fed (krb5)

Release automation paused promotion for **Kerberos Realm Config: fed (krb5)** (`IA097`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/krb5.conf.d/fed.conf`
- **Validation check:** Expects **`FED.INTERNAL`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/krb5.conf.d/fed.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
