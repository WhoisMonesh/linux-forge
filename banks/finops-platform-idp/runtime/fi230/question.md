# [Compliance Audit Finding] Karpenter NodePool: gql (karpenter)

Internal security & reliability review raised finding **AUD-1990** for **Karpenter NodePool: gql (karpenter)**.

- **Evidence path:** `/opt/idp/karpenter/gql.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: pool-gql`**.

**Acceptance Criteria:**
- Audit `/opt/idp/karpenter/gql.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
