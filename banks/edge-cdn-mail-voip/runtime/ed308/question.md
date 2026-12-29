# [On-Call Handoff] Suricata Alert Rule: map (suricata)

Previous on-call escalated **Suricata Alert Rule: map (suricata)** (`ED308`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/suricata/rules/map.rules`
- **Goal:** Ensure **`Probe map`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/suricata/rules/map.rules` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
