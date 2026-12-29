# [SEV-2 Alert] ZFS Dataset Policy: gw (zfs)

Automated health checks flagged **ZFS Dataset Policy: gw (zfs)** (`ST046`) after a routine config audit.

- **Affected file:** `/etc/zfs/conf.d/gw.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`tank/gw`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/zfs/conf.d/gw.conf` and remediate the faulty directive so **`tank/gw`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
