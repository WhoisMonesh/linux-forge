# [On-Call Handoff] Kerberos Realm Config: ing (krb5)

Previous on-call escalated **Kerberos Realm Config: ing (krb5)** (`IA115`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/krb5.conf.d/ing.conf`
- **Goal:** Ensure **`ING.INTERNAL`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/krb5.conf.d/ing.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
