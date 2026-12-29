# [Compliance Audit Finding] Istio VirtualService: gql (istio)

Internal security & reliability review raised finding **AUD-2039** for **Istio VirtualService: gql (istio)**.

- **Evidence path:** `/opt/mesh/istio/vs-gql.yaml`
- **Control requirement:** Configuration must explicitly enforce **`gql.svc.cluster.local`**.

**Acceptance Criteria:**
- Audit `/opt/mesh/istio/vs-gql.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
