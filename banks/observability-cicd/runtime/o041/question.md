# [On-Call Handoff] Loki Log Shipper Pipeline: worker-jobs

Previous on-call escalated **Loki Log Shipper Pipeline: worker-jobs** (`O041`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/logging/worker-jobs.yml`
- **Goal:** Ensure **`name: worker-jobs`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/logging/worker-jobs.yml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
