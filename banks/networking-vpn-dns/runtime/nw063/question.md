# [SEV-2 Alert] CoreDNS Corefile Block for gamma.local

Automated health checks flagged **CoreDNS Corefile Block for gamma.local** (`NW063`) after a routine config audit.

- **Affected file:** `/etc/coredns/conf.d/gamma.corefile`
- **Symptom:** Service compliance verification failed because the expected setting **`gamma.local:53`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/coredns/conf.d/gamma.corefile` and remediate the faulty directive so **`gamma.local:53`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
