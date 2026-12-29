# [On-Call Handoff] Kerberos Realm Config: crm (krb5)

Previous on-call escalated **Kerberos Realm Config: crm (krb5)** (`IA087`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/krb5.conf.d/crm.conf`
- **Goal:** Ensure **`CRM.INTERNAL`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/krb5.conf.d/crm.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
