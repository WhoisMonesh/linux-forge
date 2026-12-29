# [Compliance Audit Finding] PodChaos Experiment: log (chaos)

Internal security & reliability review raised finding **AUD-8153** for **PodChaos Experiment: log (chaos)**.

- **Evidence path:** `/opt/chaos/pod/log.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: kill-log`**.

**Acceptance Criteria:**
- Audit `/opt/chaos/pod/log.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
