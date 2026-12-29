# [Compliance Audit Finding] GCP IAM Role Binding Spec for gamma

Internal security & reliability review raised finding **AUD-5437** for **GCP IAM Role Binding Spec for gamma**.

- **Evidence path:** `/opt/cloud/gcp/iam/gamma.yaml`
- **Control requirement:** Configuration must explicitly enforce **`serviceAccount:gamma@prod-proj.iam.gserviceaccount.com`**.

**Acceptance Criteria:**
- Audit `/opt/cloud/gcp/iam/gamma.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
