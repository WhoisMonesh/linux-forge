# [On-Call Handoff] Kerberos Realm Config: dns (krb5)

Previous on-call escalated **Kerberos Realm Config: dns (krb5)** (`IA091`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/krb5.conf.d/dns.conf`
- **Goal:** Ensure **`DNS.INTERNAL`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/krb5.conf.d/dns.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
