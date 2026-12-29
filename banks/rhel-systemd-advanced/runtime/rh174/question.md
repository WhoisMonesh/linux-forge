# [SEV-2 Alert] Systemd .slice Cgroup: iam (slice)

Automated health checks flagged **Systemd .slice Cgroup: iam (slice)** (`RH174`) after a routine config audit.

- **Affected file:** `/etc/systemd/system/app-iam.slice`
- **Symptom:** Service compliance verification failed because the expected setting **`Description=Slice iam`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/systemd/system/app-iam.slice` and remediate the faulty directive so **`Description=Slice iam`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
