# [SEV-2 Alert] CoreDNS Corefile Block for comet.local

Automated health checks flagged **CoreDNS Corefile Block for comet.local** (`NW078`) after a routine config audit.

- **Affected file:** `/etc/coredns/conf.d/comet.corefile`
- **Symptom:** Service compliance verification failed because the expected setting **`comet.local:53`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/coredns/conf.d/comet.corefile` and remediate the faulty directive so **`comet.local:53`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
