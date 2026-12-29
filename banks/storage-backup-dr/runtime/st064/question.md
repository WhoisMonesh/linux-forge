# [SEV-2 Alert] mdadm RAID Array Config: adm (mdadm)

Automated health checks flagged **mdadm RAID Array Config: adm (mdadm)** (`ST064`) after a routine config audit.

- **Affected file:** `/etc/mdadm/conf.d/adm.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`/dev/md/adm`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/mdadm/conf.d/adm.conf` and remediate the faulty directive so **`/dev/md/adm`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
