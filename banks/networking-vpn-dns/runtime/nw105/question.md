# [SEV-2 Alert] CoreDNS Corefile Block for lunar.local

Automated health checks flagged **CoreDNS Corefile Block for lunar.local** (`NW105`) after a routine config audit.

- **Affected file:** `/etc/coredns/conf.d/lunar.corefile`
- **Symptom:** Service compliance verification failed because the expected setting **`lunar.local:53`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/coredns/conf.d/lunar.corefile` and remediate the faulty directive so **`lunar.local:53`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
