# [SEV-2 Alert] ZFS Dataset Policy: grpc (zfs)

Automated health checks flagged **ZFS Dataset Policy: grpc (zfs)** (`ST045`) after a routine config audit.

- **Affected file:** `/etc/zfs/conf.d/grpc.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`tank/grpc`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/zfs/conf.d/grpc.conf` and remediate the faulty directive so **`tank/grpc`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
