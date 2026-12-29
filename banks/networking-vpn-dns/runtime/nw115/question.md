# [SEV-2 Alert] CoreDNS Corefile Block for oasis.local

Automated health checks flagged **CoreDNS Corefile Block for oasis.local** (`NW115`) after a routine config audit.

- **Affected file:** `/etc/coredns/conf.d/oasis.corefile`
- **Symptom:** Service compliance verification failed because the expected setting **`oasis.local:53`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/coredns/conf.d/oasis.corefile` and remediate the faulty directive so **`oasis.local:53`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
