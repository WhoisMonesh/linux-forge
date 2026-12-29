# [On-Call Handoff] Suricata Alert Rule: cart (suricata)

Previous on-call escalated **Suricata Alert Rule: cart (suricata)** (`ED265`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/suricata/rules/cart.rules`
- **Goal:** Ensure **`Probe cart`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/suricata/rules/cart.rules` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
