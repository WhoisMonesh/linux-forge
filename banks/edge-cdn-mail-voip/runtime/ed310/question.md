# [On-Call Handoff] Suricata Alert Rule: meta (suricata)

Previous on-call escalated **Suricata Alert Rule: meta (suricata)** (`ED310`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/suricata/rules/meta.rules`
- **Goal:** Ensure **`Probe meta`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/suricata/rules/meta.rules` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
