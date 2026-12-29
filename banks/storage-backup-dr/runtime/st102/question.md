# [SEV-2 Alert] mdadm RAID Array Config: form (mdadm)

Automated health checks flagged **mdadm RAID Array Config: form (mdadm)** (`ST102`) after a routine config audit.

- **Affected file:** `/etc/mdadm/conf.d/form.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`/dev/md/form`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/mdadm/conf.d/form.conf` and remediate the faulty directive so **`/dev/md/form`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
