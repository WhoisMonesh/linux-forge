# [On-Call Handoff] Suricata Alert Rule: boot (suricata)

Previous on-call escalated **Suricata Alert Rule: boot (suricata)** (`ED261`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/suricata/rules/boot.rules`
- **Goal:** Ensure **`Probe boot`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/suricata/rules/boot.rules` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
