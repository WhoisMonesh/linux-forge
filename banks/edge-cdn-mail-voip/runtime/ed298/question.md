# [SEV-2 Alert] Suricata Alert Rule: iam (suricata)

Automated health checks flagged **Suricata Alert Rule: iam (suricata)** (`ED298`) after a routine config audit.

- **Affected file:** `/etc/suricata/rules/iam.rules`
- **Symptom:** Service compliance verification failed because the expected setting **`Probe iam`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/suricata/rules/iam.rules` and remediate the faulty directive so **`Probe iam`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
