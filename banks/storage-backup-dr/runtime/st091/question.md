# [SEV-2 Alert] mdadm RAID Array Config: dns (mdadm)

Automated health checks flagged **mdadm RAID Array Config: dns (mdadm)** (`ST091`) after a routine config audit.

- **Affected file:** `/etc/mdadm/conf.d/dns.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`/dev/md/dns`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/mdadm/conf.d/dns.conf` and remediate the faulty directive so **`/dev/md/dns`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
