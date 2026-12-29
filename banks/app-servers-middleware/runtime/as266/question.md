# [Staging Promotion Blocker] PHP-FPM Pool Config: export (php-fpm)

Release automation paused promotion for **PHP-FPM Pool Config: export (php-fpm)** (`AS266`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/php/8.3/fpm/pool.d/export.conf`
- **Validation check:** Expects **`8766`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/php/8.3/fpm/pool.d/export.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
