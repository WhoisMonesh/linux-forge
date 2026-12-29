# [Compliance Audit Finding] PHP-FPM Pool Config: blog (php-fpm)

Internal security & reliability review raised finding **AUD-8957** for **PHP-FPM Pool Config: blog (php-fpm)**.

- **Evidence path:** `/etc/php/8.3/fpm/pool.d/blog.conf`
- **Control requirement:** Configuration must explicitly enforce **`8749`**.

**Acceptance Criteria:**
- Audit `/etc/php/8.3/fpm/pool.d/blog.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
