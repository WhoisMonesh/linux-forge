# [SEV-2 Alert] Add fstab EXT4 Mount Entry #03

Automated health checks flagged **Add fstab EXT4 Mount Entry #03** (`I023`) after a routine config audit.

- **Affected file:** `/etc/fstab.d/mount-03.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`/mnt/store-03`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/fstab.d/mount-03.conf` and remediate the faulty directive so **`/mnt/store-03`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
