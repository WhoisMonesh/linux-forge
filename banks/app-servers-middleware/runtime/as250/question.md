# [Change Request] PHP-FPM Pool Config: booking (php-fpm)

Production change ticket **CR-8862** requires bringing **`PHP-FPM Pool Config: booking (php-fpm)`** back into baseline compliance.

- **Target config:** `/etc/php/8.3/fpm/pool.d/booking.conf`
- **Required state:** Must enforce **`8750`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/php/8.3/fpm/pool.d/booking.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
