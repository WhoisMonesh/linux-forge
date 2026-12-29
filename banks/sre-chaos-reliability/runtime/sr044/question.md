# [Compliance Audit Finding] PodChaos Experiment: gql (chaos)

Internal security & reliability review raised finding **AUD-2735** for **PodChaos Experiment: gql (chaos)**.

- **Evidence path:** `/opt/chaos/pod/gql.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: kill-gql`**.

**Acceptance Criteria:**
- Audit `/opt/chaos/pod/gql.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
