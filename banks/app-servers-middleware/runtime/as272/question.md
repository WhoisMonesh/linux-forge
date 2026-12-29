# [Staging Promotion Blocker] PHP-FPM Pool Config: forum (php-fpm)

Release automation paused promotion for **PHP-FPM Pool Config: forum (php-fpm)** (`AS272`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/php/8.3/fpm/pool.d/forum.conf`
- **Validation check:** Expects **`8772`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/php/8.3/fpm/pool.d/forum.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
