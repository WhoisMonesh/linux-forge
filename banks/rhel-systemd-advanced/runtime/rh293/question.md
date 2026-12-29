# [On-Call Handoff] udev Device Rule: grpc (udev)

Previous on-call escalated **udev Device Rule: grpc (udev)** (`RH293`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/udev/rules.d/99-grpc.rules`
- **Goal:** Ensure **`ID_SERIAL}=="grpc"`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/udev/rules.d/99-grpc.rules` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
