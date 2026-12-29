# [Change Request] GCP IAM Role Binding Spec for mesh

Production change ticket **CR-9184** requires bringing **`GCP IAM Role Binding Spec for mesh`** back into baseline compliance.

- **Target config:** `/opt/cloud/gcp/iam/mesh.yaml`
- **Required state:** Must enforce **`serviceAccount:mesh@prod-proj.iam.gserviceaccount.com`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/cloud/gcp/iam/mesh.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
