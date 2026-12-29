# [Post-Deploy Regression] PHP-FPM Pool Config: chat (php-fpm)

Following the latest release window, canary verification caught a regression on **PHP-FPM Pool Config: chat (php-fpm)** (`AS254`).

- **Host / File:** `/etc/php/8.3/fpm/pool.d/chat.conf`
- **Expected baseline:** **`8754`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/php/8.3/fpm/pool.d/chat.conf` without replacing the entire file with a stub.
- Restore **`8754`** and confirm the configuration parses cleanly.
