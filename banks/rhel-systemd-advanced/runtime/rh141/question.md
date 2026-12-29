# [SEV-2 Alert] Systemd .slice Cgroup: cart (slice)

Automated health checks flagged **Systemd .slice Cgroup: cart (slice)** (`RH141`) after a routine config audit.

- **Affected file:** `/etc/systemd/system/app-cart.slice`
- **Symptom:** Service compliance verification failed because the expected setting **`Description=Slice cart`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/systemd/system/app-cart.slice` and remediate the faulty directive so **`Description=Slice cart`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
