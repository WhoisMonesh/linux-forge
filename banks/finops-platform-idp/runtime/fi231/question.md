# [Compliance Audit Finding] Karpenter NodePool: grpc (karpenter)

Internal security & reliability review raised finding **AUD-7784** for **Karpenter NodePool: grpc (karpenter)**.

- **Evidence path:** `/opt/idp/karpenter/grpc.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: pool-grpc`**.

**Acceptance Criteria:**
- Audit `/opt/idp/karpenter/grpc.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
