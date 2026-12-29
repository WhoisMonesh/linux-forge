# [On-Call Handoff] Weekly /tmp Cleanup Cron

Previous on-call escalated **Weekly /tmp Cleanup Cron** (`M091`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/cron.d/tmp-prune`
- **Goal:** Ensure **`0 0 * * 0 root /usr/local/bin/tmp-prune.sh`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/cron.d/tmp-prune` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
