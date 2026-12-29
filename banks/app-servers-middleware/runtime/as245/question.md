# [Change Request] PHP-FPM Pool Config: assets (php-fpm)

Production change ticket **CR-7429** requires bringing **`PHP-FPM Pool Config: assets (php-fpm)`** back into baseline compliance.

- **Target config:** `/etc/php/8.3/fpm/pool.d/assets.conf`
- **Required state:** Must enforce **`8745`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/php/8.3/fpm/pool.d/assets.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
