# [Compliance Audit Finding] Karpenter NodePool: edge (karpenter)

Internal security & reliability review raised finding **AUD-9945** for **Karpenter NodePool: edge (karpenter)**.

- **Evidence path:** `/opt/idp/karpenter/edge.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: pool-edge`**.

**Acceptance Criteria:**
- Audit `/opt/idp/karpenter/edge.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
