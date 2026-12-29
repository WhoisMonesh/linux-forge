# [SEV-2 Alert] ZFS Dataset Policy: app (zfs)

Automated health checks flagged **ZFS Dataset Policy: app (zfs)** (`ST005`) after a routine config audit.

- **Affected file:** `/etc/zfs/conf.d/app.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`tank/app`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/zfs/conf.d/app.conf` and remediate the faulty directive so **`tank/app`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
