# [Compliance Audit Finding] Karpenter NodePool: fw (karpenter)

Internal security & reliability review raised finding **AUD-2774** for **Karpenter NodePool: fw (karpenter)**.

- **Evidence path:** `/opt/idp/karpenter/fw.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: pool-fw`**.

**Acceptance Criteria:**
- Audit `/opt/idp/karpenter/fw.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
