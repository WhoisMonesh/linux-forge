# [On-Call Handoff] Kerberos Realm Config: flag (krb5)

Previous on-call escalated **Kerberos Realm Config: flag (krb5)** (`IA100`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/krb5.conf.d/flag.conf`
- **Goal:** Ensure **`FLAG.INTERNAL`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/krb5.conf.d/flag.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
