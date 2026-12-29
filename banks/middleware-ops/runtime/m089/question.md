# [Post-Deploy Regression] 30-Minute Cache Warmup Cron

Following the latest release window, canary verification caught a regression on **30-Minute Cache Warmup Cron** (`M089`).

- **Host / File:** `/etc/cron.d/cache-warm`
- **Expected baseline:** **`*/30 * * * * root /usr/local/bin/cache-warm.sh`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/cron.d/cache-warm` without replacing the entire file with a stub.
- Restore **`*/30 * * * * root /usr/local/bin/cache-warm.sh`** and confirm the configuration parses cleanly.
