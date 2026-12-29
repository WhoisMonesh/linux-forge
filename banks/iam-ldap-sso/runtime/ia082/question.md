# [On-Call Handoff] Kerberos Realm Config: chat (krb5)

Previous on-call escalated **Kerberos Realm Config: chat (krb5)** (`IA082`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/krb5.conf.d/chat.conf`
- **Goal:** Ensure **`CHAT.INTERNAL`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/krb5.conf.d/chat.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
