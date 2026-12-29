# [On-Call Handoff] Hourly Metrics Flush Cron

Previous on-call escalated **Hourly Metrics Flush Cron** (`M090`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/cron.d/metrics-flush`
- **Goal:** Ensure **`0 * * * * root /usr/local/bin/metrics-flush.sh`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/cron.d/metrics-flush` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
