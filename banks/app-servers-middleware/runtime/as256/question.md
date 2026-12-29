# [Compliance Audit Finding] PHP-FPM Pool Config: cms (php-fpm)

Internal security & reliability review raised finding **AUD-7786** for **PHP-FPM Pool Config: cms (php-fpm)**.

- **Evidence path:** `/etc/php/8.3/fpm/pool.d/cms.conf`
- **Control requirement:** Configuration must explicitly enforce **`8756`**.

**Acceptance Criteria:**
- Audit `/etc/php/8.3/fpm/pool.d/cms.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
