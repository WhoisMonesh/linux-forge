# [SEV-2 Alert] CoreDNS Corefile Block for cipher.local

Automated health checks flagged **CoreDNS Corefile Block for cipher.local** (`NW075`) after a routine config audit.

- **Affected file:** `/etc/coredns/conf.d/cipher.corefile`
- **Symptom:** Service compliance verification failed because the expected setting **`cipher.local:53`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/coredns/conf.d/cipher.corefile` and remediate the faulty directive so **`cipher.local:53`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
