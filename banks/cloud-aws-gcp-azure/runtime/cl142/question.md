# [Compliance Audit Finding] GCP IAM Role Binding Spec for echo

Internal security & reliability review raised finding **AUD-8019** for **GCP IAM Role Binding Spec for echo**.

- **Evidence path:** `/opt/cloud/gcp/iam/echo.yaml`
- **Control requirement:** Configuration must explicitly enforce **`serviceAccount:echo@prod-proj.iam.gserviceaccount.com`**.

**Acceptance Criteria:**
- Audit `/opt/cloud/gcp/iam/echo.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
