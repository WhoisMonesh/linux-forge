# [SEV-2 Alert] Suricata Alert Rule: mail (suricata)

Automated health checks flagged **Suricata Alert Rule: mail (suricata)** (`ED307`) after a routine config audit.

- **Affected file:** `/etc/suricata/rules/mail.rules`
- **Symptom:** Service compliance verification failed because the expected setting **`Probe mail`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/suricata/rules/mail.rules` and remediate the faulty directive so **`Probe mail`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
