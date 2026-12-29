# [Post-Deploy Regression] PHP-FPM Pool Config: finance (php-fpm)

Following the latest release window, canary verification caught a regression on **PHP-FPM Pool Config: finance (php-fpm)** (`AS269`).

- **Host / File:** `/etc/php/8.3/fpm/pool.d/finance.conf`
- **Expected baseline:** **`8769`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/php/8.3/fpm/pool.d/finance.conf` without replacing the entire file with a stub.
- Restore **`8769`** and confirm the configuration parses cleanly.
