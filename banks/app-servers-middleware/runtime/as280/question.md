# [SEV-2 Alert] PHP-FPM Pool Config: identity (php-fpm)

Automated health checks flagged **PHP-FPM Pool Config: identity (php-fpm)** (`AS280`) after a routine config audit.

- **Affected file:** `/etc/php/8.3/fpm/pool.d/identity.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`8780`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/php/8.3/fpm/pool.d/identity.conf` and remediate the faulty directive so **`8780`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
