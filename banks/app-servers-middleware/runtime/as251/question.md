# [On-Call Handoff] PHP-FPM Pool Config: cart (php-fpm)

Previous on-call escalated **PHP-FPM Pool Config: cart (php-fpm)** (`AS251`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/php/8.3/fpm/pool.d/cart.conf`
- **Goal:** Ensure **`8751`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/php/8.3/fpm/pool.d/cart.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
