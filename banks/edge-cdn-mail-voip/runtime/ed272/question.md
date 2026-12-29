# [SEV-2 Alert] Suricata Alert Rule: core (suricata)

Automated health checks flagged **Suricata Alert Rule: core (suricata)** (`ED272`) after a routine config audit.

- **Affected file:** `/etc/suricata/rules/core.rules`
- **Symptom:** Service compliance verification failed because the expected setting **`Probe core`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/suricata/rules/core.rules` and remediate the faulty directive so **`Probe core`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
