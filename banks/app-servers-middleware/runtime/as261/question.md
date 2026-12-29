# [Change Request] PHP-FPM Pool Config: docs (php-fpm)

Production change ticket **CR-6914** requires bringing **`PHP-FPM Pool Config: docs (php-fpm)`** back into baseline compliance.

- **Target config:** `/etc/php/8.3/fpm/pool.d/docs.conf`
- **Required state:** Must enforce **`8761`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/php/8.3/fpm/pool.d/docs.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
