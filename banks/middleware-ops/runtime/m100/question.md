# [Post-Deploy Regression] Weekday Staging Startup Cron

Following the latest release window, canary verification caught a regression on **Weekday Staging Startup Cron** (`M100`).

- **Host / File:** `/etc/cron.d/staging-start`
- **Expected baseline:** **`0 7 * * 1-5 root /usr/local/bin/staging-start.sh`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/cron.d/staging-start` without replacing the entire file with a stub.
- Restore **`0 7 * * 1-5 root /usr/local/bin/staging-start.sh`** and confirm the configuration parses cleanly.
