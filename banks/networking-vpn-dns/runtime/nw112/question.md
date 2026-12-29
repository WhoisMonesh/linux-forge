# [SEV-2 Alert] CoreDNS Corefile Block for nimbus.local

Automated health checks flagged **CoreDNS Corefile Block for nimbus.local** (`NW112`) after a routine config audit.

- **Affected file:** `/etc/coredns/conf.d/nimbus.corefile`
- **Symptom:** Service compliance verification failed because the expected setting **`nimbus.local:53`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/coredns/conf.d/nimbus.corefile` and remediate the faulty directive so **`nimbus.local:53`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
