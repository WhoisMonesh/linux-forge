# [On-Call Handoff] Suricata Alert Rule: hr (suricata)

Previous on-call escalated **Suricata Alert Rule: hr (suricata)** (`ED297`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/suricata/rules/hr.rules`
- **Goal:** Ensure **`Probe hr`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/suricata/rules/hr.rules` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
