# [Compliance Audit Finding] PodChaos Experiment: geo (chaos)

Internal security & reliability review raised finding **AUD-3781** for **PodChaos Experiment: geo (chaos)**.

- **Evidence path:** `/opt/chaos/pod/geo.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: kill-geo`**.

**Acceptance Criteria:**
- Audit `/opt/chaos/pod/geo.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
