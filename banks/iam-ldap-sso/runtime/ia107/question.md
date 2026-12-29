# [On-Call Handoff] Kerberos Realm Config: grpc (krb5)

Previous on-call escalated **Kerberos Realm Config: grpc (krb5)** (`IA107`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/krb5.conf.d/grpc.conf`
- **Goal:** Ensure **`GRPC.INTERNAL`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/krb5.conf.d/grpc.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
