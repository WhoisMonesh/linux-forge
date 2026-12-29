# [SEV-2 Alert] Systemd .slice Cgroup: bak (slice)

Automated health checks flagged **Systemd .slice Cgroup: bak (slice)** (`RH133`) after a routine config audit.

- **Affected file:** `/etc/systemd/system/app-bak.slice`
- **Symptom:** Service compliance verification failed because the expected setting **`Description=Slice bak`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/systemd/system/app-bak.slice` and remediate the faulty directive so **`Description=Slice bak`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
