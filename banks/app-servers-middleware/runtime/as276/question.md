# [Post-Deploy Regression] PHP-FPM Pool Config: graphql (php-fpm)

Following the latest release window, canary verification caught a regression on **PHP-FPM Pool Config: graphql (php-fpm)** (`AS276`).

- **Host / File:** `/etc/php/8.3/fpm/pool.d/graphql.conf`
- **Expected baseline:** **`8776`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/php/8.3/fpm/pool.d/graphql.conf` without replacing the entire file with a stub.
- Restore **`8776`** and confirm the configuration parses cleanly.
