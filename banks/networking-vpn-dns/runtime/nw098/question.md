# [SEV-2 Alert] CoreDNS Corefile Block for jet.local

Automated health checks flagged **CoreDNS Corefile Block for jet.local** (`NW098`) after a routine config audit.

- **Affected file:** `/etc/coredns/conf.d/jet.corefile`
- **Symptom:** Service compliance verification failed because the expected setting **`jet.local:53`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/coredns/conf.d/jet.corefile` and remediate the faulty directive so **`jet.local:53`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
