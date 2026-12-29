# [On-Call Handoff] udev Device Rule: gql (udev)

Previous on-call escalated **udev Device Rule: gql (udev)** (`RH292`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/udev/rules.d/99-gql.rules`
- **Goal:** Ensure **`ID_SERIAL}=="gql"`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/udev/rules.d/99-gql.rules` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
