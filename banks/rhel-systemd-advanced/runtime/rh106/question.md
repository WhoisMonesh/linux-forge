# [On-Call Handoff] Systemd .path Unit: gql (path)

Previous on-call escalated **Systemd .path Unit: gql (path)** (`RH106`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/systemd/system/watch-gql.path`
- **Goal:** Ensure **`PathChanged=/opt/watch/gql`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/systemd/system/watch-gql.path` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
