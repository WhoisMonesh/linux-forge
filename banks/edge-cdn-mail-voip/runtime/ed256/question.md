# [SEV-2 Alert] Suricata Alert Rule: auto (suricata)

Automated health checks flagged **Suricata Alert Rule: auto (suricata)** (`ED256`) after a routine config audit.

- **Affected file:** `/etc/suricata/rules/auto.rules`
- **Symptom:** Service compliance verification failed because the expected setting **`Probe auto`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/suricata/rules/auto.rules` and remediate the faulty directive so **`Probe auto`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
