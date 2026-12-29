# [SEV-2 Alert] CoreDNS Corefile Block for beta.local

Automated health checks flagged **CoreDNS Corefile Block for beta.local** (`NW062`) after a routine config audit.

- **Affected file:** `/etc/coredns/conf.d/beta.corefile`
- **Symptom:** Service compliance verification failed because the expected setting **`beta.local:53`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/coredns/conf.d/beta.corefile` and remediate the faulty directive so **`beta.local:53`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
