# [Compliance Audit Finding] GCP IAM Role Binding Spec for horizon

Internal security & reliability review raised finding **AUD-6485** for **GCP IAM Role Binding Spec for horizon**.

- **Evidence path:** `/opt/cloud/gcp/iam/horizon.yaml`
- **Control requirement:** Configuration must explicitly enforce **`serviceAccount:horizon@prod-proj.iam.gserviceaccount.com`**.

**Acceptance Criteria:**
- Audit `/opt/cloud/gcp/iam/horizon.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
