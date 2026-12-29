# [SEV-2 Alert] mdadm RAID Array Config: acct (mdadm)

Automated health checks flagged **mdadm RAID Array Config: acct (mdadm)** (`ST063`) after a routine config audit.

- **Affected file:** `/etc/mdadm/conf.d/acct.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`/dev/md/acct`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/mdadm/conf.d/acct.conf` and remediate the faulty directive so **`/dev/md/acct`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
