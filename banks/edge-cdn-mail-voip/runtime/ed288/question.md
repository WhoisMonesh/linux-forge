# [On-Call Handoff] Suricata Alert Rule: form (suricata)

Previous on-call escalated **Suricata Alert Rule: form (suricata)** (`ED288`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/suricata/rules/form.rules`
- **Goal:** Ensure **`Probe form`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/suricata/rules/form.rules` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
