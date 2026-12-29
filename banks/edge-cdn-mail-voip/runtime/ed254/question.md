# [On-Call Handoff] Suricata Alert Rule: arch (suricata)

Previous on-call escalated **Suricata Alert Rule: arch (suricata)** (`ED254`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/suricata/rules/arch.rules`
- **Goal:** Ensure **`Probe arch`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/suricata/rules/arch.rules` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
