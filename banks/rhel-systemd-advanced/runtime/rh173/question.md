# [SEV-2 Alert] Systemd .slice Cgroup: hr (slice)

Automated health checks flagged **Systemd .slice Cgroup: hr (slice)** (`RH173`) after a routine config audit.

- **Affected file:** `/etc/systemd/system/app-hr.slice`
- **Symptom:** Service compliance verification failed because the expected setting **`Description=Slice hr`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/systemd/system/app-hr.slice` and remediate the faulty directive so **`Description=Slice hr`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
