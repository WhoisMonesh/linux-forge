# [Compliance Audit Finding] PodChaos Experiment: map (chaos)

Internal security & reliability review raised finding **AUD-5406** for **PodChaos Experiment: map (chaos)**.

- **Evidence path:** `/opt/chaos/pod/map.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: kill-map`**.

**Acceptance Criteria:**
- Audit `/opt/chaos/pod/map.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
