# [SEV-2 Alert] CoreDNS Corefile Block for fiber.local

Automated health checks flagged **CoreDNS Corefile Block for fiber.local** (`NW086`) after a routine config audit.

- **Affected file:** `/etc/coredns/conf.d/fiber.corefile`
- **Symptom:** Service compliance verification failed because the expected setting **`fiber.local:53`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/coredns/conf.d/fiber.corefile` and remediate the faulty directive so **`fiber.local:53`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
