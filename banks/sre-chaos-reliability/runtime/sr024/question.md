# [Compliance Audit Finding] PodChaos Experiment: core (chaos)

Internal security & reliability review raised finding **AUD-3696** for **PodChaos Experiment: core (chaos)**.

- **Evidence path:** `/opt/chaos/pod/core.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: kill-core`**.

**Acceptance Criteria:**
- Audit `/opt/chaos/pod/core.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
