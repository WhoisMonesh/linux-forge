# [Compliance Audit Finding] PHP-FPM Pool Config: geo (php-fpm)

Internal security & reliability review raised finding **AUD-8600** for **PHP-FPM Pool Config: geo (php-fpm)**.

- **Evidence path:** `/etc/php/8.3/fpm/pool.d/geo.conf`
- **Control requirement:** Configuration must explicitly enforce **`8775`**.

**Acceptance Criteria:**
- Audit `/etc/php/8.3/fpm/pool.d/geo.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
