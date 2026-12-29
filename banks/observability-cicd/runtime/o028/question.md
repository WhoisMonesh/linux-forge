# [SEV-2 Alert] Loki Log Shipper Pipeline: kernel-dmesg

Automated health checks flagged **Loki Log Shipper Pipeline: kernel-dmesg** (`O028`) after a routine config audit.

- **Affected file:** `/opt/logging/kernel-dmesg.yml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: kernel-dmesg`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/logging/kernel-dmesg.yml` and remediate the faulty directive so **`name: kernel-dmesg`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
