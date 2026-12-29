# [SEV-2 Alert] PHP-FPM Pool Config: erp (php-fpm)

Automated health checks flagged **PHP-FPM Pool Config: erp (php-fpm)** (`AS264`) after a routine config audit.

- **Affected file:** `/etc/php/8.3/fpm/pool.d/erp.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`8764`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/php/8.3/fpm/pool.d/erp.conf` and remediate the faulty directive so **`8764`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
