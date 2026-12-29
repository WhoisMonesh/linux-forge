# [Compliance Audit Finding] Karpenter NodePool: map (karpenter)

Internal security & reliability review raised finding **AUD-7299** for **Karpenter NodePool: map (karpenter)**.

- **Evidence path:** `/opt/idp/karpenter/map.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: pool-map`**.

**Acceptance Criteria:**
- Audit `/opt/idp/karpenter/map.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
