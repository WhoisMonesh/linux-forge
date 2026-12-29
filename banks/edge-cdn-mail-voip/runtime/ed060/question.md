# [On-Call Handoff] Postfix Transport Map: map (postfix)

Previous on-call escalated **Postfix Transport Map: map (postfix)** (`ED060`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/postfix/maps/map.cf`
- **Goal:** Ensure **`map.corp.internal`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/postfix/maps/map.cf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
