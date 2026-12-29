# [Compliance Audit Finding] GCP IAM Role Binding Spec for meteor

Internal security & reliability review raised finding **AUD-2264** for **GCP IAM Role Binding Spec for meteor**.

- **Evidence path:** `/opt/cloud/gcp/iam/meteor.yaml`
- **Control requirement:** Configuration must explicitly enforce **`serviceAccount:meteor@prod-proj.iam.gserviceaccount.com`**.

**Acceptance Criteria:**
- Audit `/opt/cloud/gcp/iam/meteor.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
