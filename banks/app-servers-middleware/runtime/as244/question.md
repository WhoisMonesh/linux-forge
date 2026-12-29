# [Change Request] PHP-FPM Pool Config: api (php-fpm)

Production change ticket **CR-1794** requires bringing **`PHP-FPM Pool Config: api (php-fpm)`** back into baseline compliance.

- **Target config:** `/etc/php/8.3/fpm/pool.d/api.conf`
- **Required state:** Must enforce **`8744`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/php/8.3/fpm/pool.d/api.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
