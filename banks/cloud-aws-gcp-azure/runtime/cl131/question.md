# [Compliance Audit Finding] GCP IAM Role Binding Spec for beacon

Internal security & reliability review raised finding **AUD-9302** for **GCP IAM Role Binding Spec for beacon**.

- **Evidence path:** `/opt/cloud/gcp/iam/beacon.yaml`
- **Control requirement:** Configuration must explicitly enforce **`serviceAccount:beacon@prod-proj.iam.gserviceaccount.com`**.

**Acceptance Criteria:**
- Audit `/opt/cloud/gcp/iam/beacon.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
