# [On-Call Handoff] Suricata Alert Rule: api (suricata)

Previous on-call escalated **Suricata Alert Rule: api (suricata)** (`ED252`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/suricata/rules/api.rules`
- **Goal:** Ensure **`Probe api`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/suricata/rules/api.rules` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
