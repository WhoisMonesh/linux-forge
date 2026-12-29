# [SEV-2 Alert] ZFS Dataset Policy: acct (zfs)

Automated health checks flagged **ZFS Dataset Policy: acct (zfs)** (`ST001`) after a routine config audit.

- **Affected file:** `/etc/zfs/conf.d/acct.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`tank/acct`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/zfs/conf.d/acct.conf` and remediate the faulty directive so **`tank/acct`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
