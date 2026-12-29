# [On-Call Handoff] Postfix Transport Map: edge (postfix)

Previous on-call escalated **Postfix Transport Map: edge (postfix)** (`ED031`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/postfix/maps/edge.cf`
- **Goal:** Ensure **`edge.corp.internal`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/postfix/maps/edge.cf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
