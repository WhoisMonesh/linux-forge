# [On-Call Handoff] Kerberos Realm Config: job (krb5)

Previous on-call escalated **Kerberos Realm Config: job (krb5)** (`IA117`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/krb5.conf.d/job.conf`
- **Goal:** Ensure **`JOB.INTERNAL`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/krb5.conf.d/job.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
