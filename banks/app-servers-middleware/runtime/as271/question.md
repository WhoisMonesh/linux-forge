# [Post-Deploy Regression] PHP-FPM Pool Config: forms (php-fpm)

Following the latest release window, canary verification caught a regression on **PHP-FPM Pool Config: forms (php-fpm)** (`AS271`).

- **Host / File:** `/etc/php/8.3/fpm/pool.d/forms.conf`
- **Expected baseline:** **`8771`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/php/8.3/fpm/pool.d/forms.conf` without replacing the entire file with a stub.
- Restore **`8771`** and confirm the configuration parses cleanly.
