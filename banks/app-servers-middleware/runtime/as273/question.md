# [On-Call Handoff] PHP-FPM Pool Config: fraud (php-fpm)

Previous on-call escalated **PHP-FPM Pool Config: fraud (php-fpm)** (`AS273`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/php/8.3/fpm/pool.d/fraud.conf`
- **Goal:** Ensure **`8773`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/php/8.3/fpm/pool.d/fraud.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
