# [SEV-2 Alert] CoreDNS Corefile Block for orbit.local

Automated health checks flagged **CoreDNS Corefile Block for orbit.local** (`NW117`) after a routine config audit.

- **Affected file:** `/etc/coredns/conf.d/orbit.corefile`
- **Symptom:** Service compliance verification failed because the expected setting **`orbit.local:53`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/coredns/conf.d/orbit.corefile` and remediate the faulty directive so **`orbit.local:53`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
