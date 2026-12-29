# [On-Call Handoff] Suricata Alert Rule: dns (suricata)

Previous on-call escalated **Suricata Alert Rule: dns (suricata)** (`ED277`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/suricata/rules/dns.rules`
- **Goal:** Ensure **`Probe dns`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/suricata/rules/dns.rules` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
