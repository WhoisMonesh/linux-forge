# [SEV-2 Alert] mdadm RAID Array Config: docs (mdadm)

Automated health checks flagged **mdadm RAID Array Config: docs (mdadm)** (`ST092`) after a routine config audit.

- **Affected file:** `/etc/mdadm/conf.d/docs.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`/dev/md/docs`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/mdadm/conf.d/docs.conf` and remediate the faulty directive so **`/dev/md/docs`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
