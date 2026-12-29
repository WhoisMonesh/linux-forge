# [SEV-2 Alert] Systemd .slice Cgroup: crm (slice)

Automated health checks flagged **Systemd .slice Cgroup: crm (slice)** (`RH149`) after a routine config audit.

- **Affected file:** `/etc/systemd/system/app-crm.slice`
- **Symptom:** Service compliance verification failed because the expected setting **`Description=Slice crm`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/systemd/system/app-crm.slice` and remediate the faulty directive so **`Description=Slice crm`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
