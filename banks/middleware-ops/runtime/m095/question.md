# [Post-Deploy Regression] Weekday Ops Digest Cron

Following the latest release window, canary verification caught a regression on **Weekday Ops Digest Cron** (`M095`).

- **Host / File:** `/etc/cron.d/standup-digest`
- **Expected baseline:** **`0 6 * * 1-5 root /usr/local/bin/standup-digest.sh`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/cron.d/standup-digest` without replacing the entire file with a stub.
- Restore **`0 6 * * 1-5 root /usr/local/bin/standup-digest.sh`** and confirm the configuration parses cleanly.
