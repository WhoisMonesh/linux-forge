# [Compliance Audit Finding] PodChaos Experiment: gw (chaos)

Internal security & reliability review raised finding **AUD-9374** for **PodChaos Experiment: gw (chaos)**.

- **Evidence path:** `/opt/chaos/pod/gw.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: kill-gw`**.

**Acceptance Criteria:**
- Audit `/opt/chaos/pod/gw.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
