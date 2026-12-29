# [SEV-2 Alert] Suricata Alert Rule: job (suricata)

Automated health checks flagged **Suricata Alert Rule: job (suricata)** (`ED303`) after a routine config audit.

- **Affected file:** `/etc/suricata/rules/job.rules`
- **Symptom:** Service compliance verification failed because the expected setting **`Probe job`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/suricata/rules/job.rules` and remediate the faulty directive so **`Probe job`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
