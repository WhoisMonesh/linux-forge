# [SEV-2 Alert] ZFS Dataset Policy: adm (zfs)

Automated health checks flagged **ZFS Dataset Policy: adm (zfs)** (`ST002`) after a routine config audit.

- **Affected file:** `/etc/zfs/conf.d/adm.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`tank/adm`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/zfs/conf.d/adm.conf` and remediate the faulty directive so **`tank/adm`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
