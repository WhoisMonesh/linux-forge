# [SEV-2 Alert] mdadm RAID Array Config: cache (mdadm)

Automated health checks flagged **mdadm RAID Array Config: cache (mdadm)** (`ST077`) after a routine config audit.

- **Affected file:** `/etc/mdadm/conf.d/cache.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`/dev/md/cache`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/mdadm/conf.d/cache.conf` and remediate the faulty directive so **`/dev/md/cache`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
