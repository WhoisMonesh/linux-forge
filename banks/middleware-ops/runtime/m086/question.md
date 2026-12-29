# [On-Call Handoff] 5-Minute API Health Probe Cron

Previous on-call escalated **5-Minute API Health Probe Cron** (`M086`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/cron.d/api-probe`
- **Goal:** Ensure **`*/5 * * * * root /usr/local/bin/api-probe.sh`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/cron.d/api-probe` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
