# [Compliance Audit Finding] GCP IAM Role Binding Spec for lattice

Internal security & reliability review raised finding **AUD-5513** for **GCP IAM Role Binding Spec for lattice**.

- **Evidence path:** `/opt/cloud/gcp/iam/lattice.yaml`
- **Control requirement:** Configuration must explicitly enforce **`serviceAccount:lattice@prod-proj.iam.gserviceaccount.com`**.

**Acceptance Criteria:**
- Audit `/opt/cloud/gcp/iam/lattice.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
