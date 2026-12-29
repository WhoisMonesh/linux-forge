# [Compliance Audit Finding] KEDA ScaledObject: grpc (keda)

Internal security & reliability review raised finding **AUD-5139** for **KEDA ScaledObject: grpc (keda)**.

- **Evidence path:** `/opt/idp/keda/grpc.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: grpc-scale`**.

**Acceptance Criteria:**
- Audit `/opt/idp/keda/grpc.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
