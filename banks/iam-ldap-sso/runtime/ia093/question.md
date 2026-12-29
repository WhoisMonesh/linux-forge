# [Staging Promotion Blocker] Kerberos Realm Config: edge (krb5)

Release automation paused promotion for **Kerberos Realm Config: edge (krb5)** (`IA093`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/krb5.conf.d/edge.conf`
- **Validation check:** Expects **`EDGE.INTERNAL`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/krb5.conf.d/edge.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
