# [On-Call Handoff] Postfix Transport Map: ci (postfix)

Previous on-call escalated **Postfix Transport Map: ci (postfix)** (`ED021`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/postfix/maps/ci.cf`
- **Goal:** Ensure **`ci.corp.internal`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/postfix/maps/ci.cf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
