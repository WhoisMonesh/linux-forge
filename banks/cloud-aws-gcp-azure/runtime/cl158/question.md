# [Compliance Audit Finding] GCP IAM Role Binding Spec for jet

Internal security & reliability review raised finding **AUD-2316** for **GCP IAM Role Binding Spec for jet**.

- **Evidence path:** `/opt/cloud/gcp/iam/jet.yaml`
- **Control requirement:** Configuration must explicitly enforce **`serviceAccount:jet@prod-proj.iam.gserviceaccount.com`**.

**Acceptance Criteria:**
- Audit `/opt/cloud/gcp/iam/jet.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
