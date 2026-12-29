# [On-Call Handoff] Postfix Transport Map: acct (postfix)

Previous on-call escalated **Postfix Transport Map: acct (postfix)** (`ED001`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/postfix/maps/acct.cf`
- **Goal:** Ensure **`acct.corp.internal`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/postfix/maps/acct.cf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
