# [On-Call Handoff] Suricata Alert Rule: blob (suricata)

Previous on-call escalated **Suricata Alert Rule: blob (suricata)** (`ED260`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/suricata/rules/blob.rules`
- **Goal:** Ensure **`Probe blob`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/suricata/rules/blob.rules` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
