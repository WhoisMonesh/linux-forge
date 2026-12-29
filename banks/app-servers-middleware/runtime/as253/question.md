# [Staging Promotion Blocker] PHP-FPM Pool Config: cdn (php-fpm)

Release automation paused promotion for **PHP-FPM Pool Config: cdn (php-fpm)** (`AS253`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/php/8.3/fpm/pool.d/cdn.conf`
- **Validation check:** Expects **`8753`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/php/8.3/fpm/pool.d/cdn.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
