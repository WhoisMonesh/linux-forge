# [On-Call Handoff] Postfix Transport Map: bill (postfix)

Previous on-call escalated **Postfix Transport Map: bill (postfix)** (`ED011`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/postfix/maps/bill.cf`
- **Goal:** Ensure **`bill.corp.internal`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/postfix/maps/bill.cf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
