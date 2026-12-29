# [SEV-2 Alert] PHP-FPM Pool Config: gateway (php-fpm)

Automated health checks flagged **PHP-FPM Pool Config: gateway (php-fpm)** (`AS274`) after a routine config audit.

- **Affected file:** `/etc/php/8.3/fpm/pool.d/gateway.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`8774`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/php/8.3/fpm/pool.d/gateway.conf` and remediate the faulty directive so **`8774`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
