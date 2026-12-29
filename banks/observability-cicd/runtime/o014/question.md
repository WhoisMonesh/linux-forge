# [On-Call Handoff] Prometheus Alert Rule: NginxReloadFailed

Previous on-call escalated **Prometheus Alert Rule: NginxReloadFailed** (`O014`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/prometheus/alerts/NginxReloadFailed.yml`
- **Goal:** Ensure **`alert: NginxReloadFailed`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/prometheus/alerts/NginxReloadFailed.yml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
