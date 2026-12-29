# [Change Request] PHP-FPM Pool Config: hr (php-fpm)

Production change ticket **CR-6859** requires bringing **`PHP-FPM Pool Config: hr (php-fpm)`** back into baseline compliance.

- **Target config:** `/etc/php/8.3/fpm/pool.d/hr.conf`
- **Required state:** Must enforce **`8779`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/php/8.3/fpm/pool.d/hr.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
