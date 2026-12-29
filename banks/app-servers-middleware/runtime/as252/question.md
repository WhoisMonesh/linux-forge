# [Compliance Audit Finding] PHP-FPM Pool Config: catalog (php-fpm)

Internal security & reliability review raised finding **AUD-7339** for **PHP-FPM Pool Config: catalog (php-fpm)**.

- **Evidence path:** `/etc/php/8.3/fpm/pool.d/catalog.conf`
- **Control requirement:** Configuration must explicitly enforce **`8752`**.

**Acceptance Criteria:**
- Audit `/etc/php/8.3/fpm/pool.d/catalog.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
