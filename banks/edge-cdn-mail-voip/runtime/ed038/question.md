# [On-Call Handoff] Postfix Transport Map: flag (postfix)

Previous on-call escalated **Postfix Transport Map: flag (postfix)** (`ED038`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/postfix/maps/flag.cf`
- **Goal:** Ensure **`flag.corp.internal`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/postfix/maps/flag.cf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
