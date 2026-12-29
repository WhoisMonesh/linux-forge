# [Staging Promotion Blocker] PHP-FPM Pool Config: flags (php-fpm)

Release automation paused promotion for **PHP-FPM Pool Config: flags (php-fpm)** (`AS270`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/php/8.3/fpm/pool.d/flags.conf`
- **Validation check:** Expects **`8770`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/php/8.3/fpm/pool.d/flags.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
