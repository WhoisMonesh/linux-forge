# [Compliance Audit Finding] PodChaos Experiment: form (chaos)

Internal security & reliability review raised finding **AUD-3997** for **PodChaos Experiment: form (chaos)**.

- **Evidence path:** `/opt/chaos/pod/form.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: kill-form`**.

**Acceptance Criteria:**
- Audit `/opt/chaos/pod/form.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
