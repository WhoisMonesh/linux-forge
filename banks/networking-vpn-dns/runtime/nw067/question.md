# [SEV-2 Alert] CoreDNS Corefile Block for theta.local

Automated health checks flagged **CoreDNS Corefile Block for theta.local** (`NW067`) after a routine config audit.

- **Affected file:** `/etc/coredns/conf.d/theta.corefile`
- **Symptom:** Service compliance verification failed because the expected setting **`theta.local:53`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/coredns/conf.d/theta.corefile` and remediate the faulty directive so **`theta.local:53`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
