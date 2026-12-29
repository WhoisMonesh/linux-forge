# [Compliance Audit Finding] Karpenter NodePool: gw (karpenter)

Internal security & reliability review raised finding **AUD-6311** for **Karpenter NodePool: gw (karpenter)**.

- **Evidence path:** `/opt/idp/karpenter/gw.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: pool-gw`**.

**Acceptance Criteria:**
- Audit `/opt/idp/karpenter/gw.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
