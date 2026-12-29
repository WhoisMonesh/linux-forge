# [SEV-2 Alert] ZFS Dataset Policy: iam (zfs)

Automated health checks flagged **ZFS Dataset Policy: iam (zfs)** (`ST050`) after a routine config audit.

- **Affected file:** `/etc/zfs/conf.d/iam.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`tank/iam`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/zfs/conf.d/iam.conf` and remediate the faulty directive so **`tank/iam`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
