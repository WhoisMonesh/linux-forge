# [On-Call Handoff] Kerberos Realm Config: iam (krb5)

Previous on-call escalated **Kerberos Realm Config: iam (krb5)** (`IA112`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/krb5.conf.d/iam.conf`
- **Goal:** Ensure **`IAM.INTERNAL`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/krb5.conf.d/iam.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
