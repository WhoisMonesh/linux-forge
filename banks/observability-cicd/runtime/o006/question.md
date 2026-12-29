# [On-Call Handoff] Prometheus Alert Rule: SSLCertExpiringSoon

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Previous on-call escalated **Prometheus Alert Rule: SSLCertExpiringSoon** (`O006`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/prometheus/alerts/SSLCertExpiringSoon.yml`
- **Goal:** Ensure **`alert: SSLCertExpiringSoon`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/prometheus/alerts/SSLCertExpiringSoon.yml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
