# [Change Request] PHP-FPM Pool Config: events (php-fpm)

Production change ticket **CR-2173** requires bringing **`PHP-FPM Pool Config: events (php-fpm)`** back into baseline compliance.

- **Target config:** `/etc/php/8.3/fpm/pool.d/events.conf`
- **Required state:** Must enforce **`8765`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/php/8.3/fpm/pool.d/events.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
