# [Staging Promotion Blocker] Kerberos Realm Config: etl (krb5)

Release automation paused promotion for **Kerberos Realm Config: etl (krb5)** (`IA094`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/krb5.conf.d/etl.conf`
- **Validation check:** Expects **`ETL.INTERNAL`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/krb5.conf.d/etl.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
