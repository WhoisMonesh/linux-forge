# [SEV-2 Alert] ZFS Dataset Policy: img (zfs)

Automated health checks flagged **ZFS Dataset Policy: img (zfs)** (`ST052`) after a routine config audit.

- **Affected file:** `/etc/zfs/conf.d/img.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`tank/img`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/zfs/conf.d/img.conf` and remediate the faulty directive so **`tank/img`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
