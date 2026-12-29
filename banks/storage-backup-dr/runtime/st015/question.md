# [SEV-2 Alert] ZFS Dataset Policy: cache (zfs)

Automated health checks flagged **ZFS Dataset Policy: cache (zfs)** (`ST015`) after a routine config audit.

- **Affected file:** `/etc/zfs/conf.d/cache.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`tank/cache`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/zfs/conf.d/cache.conf` and remediate the faulty directive so **`tank/cache`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
