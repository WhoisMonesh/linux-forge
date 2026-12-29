# [Compliance Audit Finding] GCP IAM Role Binding Spec for theta

Internal security & reliability review raised finding **AUD-1374** for **GCP IAM Role Binding Spec for theta**.

- **Evidence path:** `/opt/cloud/gcp/iam/theta.yaml`
- **Control requirement:** Configuration must explicitly enforce **`serviceAccount:theta@prod-proj.iam.gserviceaccount.com`**.

**Acceptance Criteria:**
- Audit `/opt/cloud/gcp/iam/theta.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
