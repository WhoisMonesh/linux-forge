# [SEV-2 Alert] mdadm RAID Array Config: edge (mdadm)

Automated health checks flagged **mdadm RAID Array Config: edge (mdadm)** (`ST093`) after a routine config audit.

- **Affected file:** `/etc/mdadm/conf.d/edge.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`/dev/md/edge`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/mdadm/conf.d/edge.conf` and remediate the faulty directive so **`/dev/md/edge`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
