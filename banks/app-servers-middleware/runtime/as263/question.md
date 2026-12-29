# [Compliance Audit Finding] PHP-FPM Pool Config: email (php-fpm)

Internal security & reliability review raised finding **AUD-3937** for **PHP-FPM Pool Config: email (php-fpm)**.

- **Evidence path:** `/etc/php/8.3/fpm/pool.d/email.conf`
- **Control requirement:** Configuration must explicitly enforce **`8763`**.

**Acceptance Criteria:**
- Audit `/etc/php/8.3/fpm/pool.d/email.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
