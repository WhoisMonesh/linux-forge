# [Post-Deploy Regression] PHP-FPM Pool Config: auth (php-fpm)

Following the latest release window, canary verification caught a regression on **PHP-FPM Pool Config: auth (php-fpm)** (`AS247`).

- **Host / File:** `/etc/php/8.3/fpm/pool.d/auth.conf`
- **Expected baseline:** **`8747`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/php/8.3/fpm/pool.d/auth.conf` without replacing the entire file with a stub.
- Restore **`8747`** and confirm the configuration parses cleanly.
