# [SEV-2 Alert] Suricata Alert Rule: chat (suricata)

Automated health checks flagged **Suricata Alert Rule: chat (suricata)** (`ED268`) after a routine config audit.

- **Affected file:** `/etc/suricata/rules/chat.rules`
- **Symptom:** Service compliance verification failed because the expected setting **`Probe chat`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/suricata/rules/chat.rules` and remediate the faulty directive so **`Probe chat`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
