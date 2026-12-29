# [SEV-2 Alert] CoreDNS Corefile Block for granite.local

Automated health checks flagged **CoreDNS Corefile Block for granite.local** (`NW092`) after a routine config audit.

- **Affected file:** `/etc/coredns/conf.d/granite.corefile`
- **Symptom:** Service compliance verification failed because the expected setting **`granite.local:53`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/coredns/conf.d/granite.corefile` and remediate the faulty directive so **`granite.local:53`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
