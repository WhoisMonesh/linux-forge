# [SEV-2 Alert] ZFS Dataset Policy: gql (zfs)

Automated health checks flagged **ZFS Dataset Policy: gql (zfs)** (`ST044`) after a routine config audit.

- **Affected file:** `/etc/zfs/conf.d/gql.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`tank/gql`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/zfs/conf.d/gql.conf` and remediate the faulty directive so **`tank/gql`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
