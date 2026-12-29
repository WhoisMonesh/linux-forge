# [Change Request] TF Security Group: MinIO Object API SG

Production change ticket **CR-1968** requires bringing **`TF Security Group: MinIO Object API SG`** back into baseline compliance.

- **Target config:** `/opt/terraform/security/sg_minio_9000.tf`
- **Required state:** Must enforce **`from_port = 9000`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/terraform/security/sg_minio_9000.tf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
