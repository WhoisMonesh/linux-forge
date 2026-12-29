# [Change Request] PHP-FPM Pool Config: accounts (php-fpm)

Production change ticket **CR-3839** requires bringing **`PHP-FPM Pool Config: accounts (php-fpm)`** back into baseline compliance.

- **Target config:** `/etc/php/8.3/fpm/pool.d/accounts.conf`
- **Required state:** Must enforce **`8741`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/php/8.3/fpm/pool.d/accounts.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
