# [Compliance Audit Finding] Karpenter NodePool: cache (karpenter)

Internal security & reliability review raised finding **AUD-8541** for **Karpenter NodePool: cache (karpenter)**.

- **Evidence path:** `/opt/idp/karpenter/cache.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: pool-cache`**.

**Acceptance Criteria:**
- Audit `/opt/idp/karpenter/cache.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
