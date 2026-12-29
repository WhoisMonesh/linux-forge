# [On-Call Handoff] Kerberos Realm Config: auto (krb5)

Previous on-call escalated **Kerberos Realm Config: auto (krb5)** (`IA070`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/krb5.conf.d/auto.conf`
- **Goal:** Ensure **`AUTO.INTERNAL`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/krb5.conf.d/auto.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
