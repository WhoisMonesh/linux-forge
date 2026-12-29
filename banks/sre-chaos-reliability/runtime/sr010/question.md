# [Compliance Audit Finding] PodChaos Experiment: batch (chaos)

Internal security & reliability review raised finding **AUD-4617** for **PodChaos Experiment: batch (chaos)**.

- **Evidence path:** `/opt/chaos/pod/batch.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: kill-batch`**.

**Acceptance Criteria:**
- Audit `/opt/chaos/pod/batch.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
