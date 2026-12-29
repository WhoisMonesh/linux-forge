# [Change Request] PHP-FPM Pool Config: files (php-fpm)

Production change ticket **CR-7088** requires bringing **`PHP-FPM Pool Config: files (php-fpm)`** back into baseline compliance.

- **Target config:** `/etc/php/8.3/fpm/pool.d/files.conf`
- **Required state:** Must enforce **`8768`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/php/8.3/fpm/pool.d/files.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
