# [On-Call Handoff] Kerberos Realm Config: img (krb5)

Previous on-call escalated **Kerberos Realm Config: img (krb5)** (`IA114`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/krb5.conf.d/img.conf`
- **Goal:** Ensure **`IMG.INTERNAL`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/krb5.conf.d/img.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
