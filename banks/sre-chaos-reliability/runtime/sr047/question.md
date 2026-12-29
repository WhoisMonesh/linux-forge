# [Compliance Audit Finding] PodChaos Experiment: ha (chaos)

Internal security & reliability review raised finding **AUD-2531** for **PodChaos Experiment: ha (chaos)**.

- **Evidence path:** `/opt/chaos/pod/ha.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: kill-ha`**.

**Acceptance Criteria:**
- Audit `/opt/chaos/pod/ha.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
