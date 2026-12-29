# [Compliance Audit Finding] Karpenter NodePool: batch (karpenter)

Internal security & reliability review raised finding **AUD-4005** for **Karpenter NodePool: batch (karpenter)**.

- **Evidence path:** `/opt/idp/karpenter/batch.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: pool-batch`**.

**Acceptance Criteria:**
- Audit `/opt/idp/karpenter/batch.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
