# [On-Call Handoff] Kerberos Realm Config: calc (krb5)

Previous on-call escalated **Kerberos Realm Config: calc (krb5)** (`IA078`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/krb5.conf.d/calc.conf`
- **Goal:** Ensure **`CALC.INTERNAL`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/krb5.conf.d/calc.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
