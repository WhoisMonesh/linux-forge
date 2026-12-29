# [SEV-2 Alert] CoreDNS Corefile Block for kernel.local

Automated health checks flagged **CoreDNS Corefile Block for kernel.local** (`NW099`) after a routine config audit.

- **Affected file:** `/etc/coredns/conf.d/kernel.corefile`
- **Symptom:** Service compliance verification failed because the expected setting **`kernel.local:53`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/coredns/conf.d/kernel.corefile` and remediate the faulty directive so **`kernel.local:53`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
