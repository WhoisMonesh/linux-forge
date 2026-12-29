# [SEV-2 Alert] ZFS Dataset Policy: form (zfs)

Automated health checks flagged **ZFS Dataset Policy: form (zfs)** (`ST040`) after a routine config audit.

- **Affected file:** `/etc/zfs/conf.d/form.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`tank/form`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/zfs/conf.d/form.conf` and remediate the faulty directive so **`tank/form`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
