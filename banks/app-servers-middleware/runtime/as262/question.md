# [On-Call Handoff] PHP-FPM Pool Config: downloads (php-fpm)

Previous on-call escalated **PHP-FPM Pool Config: downloads (php-fpm)** (`AS262`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/php/8.3/fpm/pool.d/downloads.conf`
- **Goal:** Ensure **`8762`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/php/8.3/fpm/pool.d/downloads.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
