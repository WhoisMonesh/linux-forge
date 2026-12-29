# [SEV-2 Alert] Squid ACL Policy: gql (squid)

Automated health checks flagged **Squid ACL Policy: gql (squid)** (`ED168`) after a routine config audit.

- **Affected file:** `/etc/squid/conf.d/gql.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`allow_gql`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/squid/conf.d/gql.conf` and remediate the faulty directive so **`allow_gql`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
