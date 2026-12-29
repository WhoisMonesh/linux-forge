# [Compliance Audit Finding] PodChaos Experiment: auth (chaos)

Internal security & reliability review raised finding **AUD-4008** for **PodChaos Experiment: auth (chaos)**.

- **Evidence path:** `/opt/chaos/pod/auth.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: kill-auth`**.

**Acceptance Criteria:**
- Audit `/opt/chaos/pod/auth.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
