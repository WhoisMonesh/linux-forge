# [On-Call Handoff] Prometheus Alert Rule: DNSResolutionSlow

Previous on-call escalated **Prometheus Alert Rule: DNSResolutionSlow** (`O023`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/prometheus/alerts/DNSResolutionSlow.yml`
- **Goal:** Ensure **`alert: DNSResolutionSlow`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/prometheus/alerts/DNSResolutionSlow.yml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
