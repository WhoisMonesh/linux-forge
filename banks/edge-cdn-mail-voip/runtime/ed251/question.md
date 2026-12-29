# [SEV-2 Alert] Suricata Alert Rule: alert (suricata)

Automated health checks flagged **Suricata Alert Rule: alert (suricata)** (`ED251`) after a routine config audit.

- **Affected file:** `/etc/suricata/rules/alert.rules`
- **Symptom:** Service compliance verification failed because the expected setting **`Probe alert`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/suricata/rules/alert.rules` and remediate the faulty directive so **`Probe alert`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
