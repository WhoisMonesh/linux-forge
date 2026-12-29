# [On-Call Handoff] Loki Log Shipper Pipeline: docker-stdout

Previous on-call escalated **Loki Log Shipper Pipeline: docker-stdout** (`O031`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/logging/docker-stdout.yml`
- **Goal:** Ensure **`name: docker-stdout`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/logging/docker-stdout.yml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
