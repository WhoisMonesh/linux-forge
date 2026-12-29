# [Compliance Audit Finding] PodChaos Experiment: crm (chaos)

Internal security & reliability review raised finding **AUD-4882** for **PodChaos Experiment: crm (chaos)**.

- **Evidence path:** `/opt/chaos/pod/crm.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: kill-crm`**.

**Acceptance Criteria:**
- Audit `/opt/chaos/pod/crm.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
