# [On-Call Handoff] Postfix Transport Map: ing (postfix)

Previous on-call escalated **Postfix Transport Map: ing (postfix)** (`ED053`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/postfix/maps/ing.cf`
- **Goal:** Ensure **`ing.corp.internal`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/postfix/maps/ing.cf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
