# [On-Call Handoff] Systemd .path Unit: cart (path)

Previous on-call escalated **Systemd .path Unit: cart (path)** (`RH079`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/systemd/system/watch-cart.path`
- **Goal:** Ensure **`PathChanged=/opt/watch/cart`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/systemd/system/watch-cart.path` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
