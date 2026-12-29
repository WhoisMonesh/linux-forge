# [Change Request] PHP-FPM Pool Config: config (php-fpm)

Production change ticket **CR-8363** requires bringing **`PHP-FPM Pool Config: config (php-fpm)`** back into baseline compliance.

- **Target config:** `/etc/php/8.3/fpm/pool.d/config.conf`
- **Required state:** Must enforce **`8757`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/php/8.3/fpm/pool.d/config.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
