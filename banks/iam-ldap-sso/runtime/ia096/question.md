# [On-Call Handoff] Kerberos Realm Config: exp (krb5)

Previous on-call escalated **Kerberos Realm Config: exp (krb5)** (`IA096`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/krb5.conf.d/exp.conf`
- **Goal:** Ensure **`EXP.INTERNAL`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/krb5.conf.d/exp.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
