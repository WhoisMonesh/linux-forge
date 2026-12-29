# [Compliance Audit Finding] Karpenter NodePool: core (karpenter)

Internal security & reliability review raised finding **AUD-2175** for **Karpenter NodePool: core (karpenter)**.

- **Evidence path:** `/opt/idp/karpenter/core.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: pool-core`**.

**Acceptance Criteria:**
- Audit `/opt/idp/karpenter/core.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
