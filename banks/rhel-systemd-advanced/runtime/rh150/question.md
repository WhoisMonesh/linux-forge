# [SEV-2 Alert] Systemd .slice Cgroup: cron (slice)

Automated health checks flagged **Systemd .slice Cgroup: cron (slice)** (`RH150`) after a routine config audit.

- **Affected file:** `/etc/systemd/system/app-cron.slice`
- **Symptom:** Service compliance verification failed because the expected setting **`Description=Slice cron`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/systemd/system/app-cron.slice` and remediate the faulty directive so **`Description=Slice cron`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
