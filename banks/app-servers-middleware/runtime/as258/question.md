# [SEV-2 Alert] PHP-FPM Pool Config: crm (php-fpm)

Automated health checks flagged **PHP-FPM Pool Config: crm (php-fpm)** (`AS258`) after a routine config audit.

- **Affected file:** `/etc/php/8.3/fpm/pool.d/crm.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`8758`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/php/8.3/fpm/pool.d/crm.conf` and remediate the faulty directive so **`8758`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
