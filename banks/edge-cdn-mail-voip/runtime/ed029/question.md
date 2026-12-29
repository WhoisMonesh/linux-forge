# [SEV-2 Alert] Postfix Transport Map: dns (postfix)

Automated health checks flagged **Postfix Transport Map: dns (postfix)** (`ED029`) after a routine config audit.

- **Affected file:** `/etc/postfix/maps/dns.cf`
- **Symptom:** Service compliance verification failed because the expected setting **`dns.corp.internal`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/postfix/maps/dns.cf` and remediate the faulty directive so **`dns.corp.internal`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
