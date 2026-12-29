# [SEV-2 Alert] ZFS Dataset Policy: cli (zfs)

Automated health checks flagged **ZFS Dataset Policy: cli (zfs)** (`ST022`) after a routine config audit.

- **Affected file:** `/etc/zfs/conf.d/cli.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`tank/cli`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/zfs/conf.d/cli.conf` and remediate the faulty directive so **`tank/cli`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
