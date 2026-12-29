# [Change Request] GCP IAM Role Binding Spec for fiber

Production change ticket **CR-6371** requires bringing **`GCP IAM Role Binding Spec for fiber`** back into baseline compliance.

- **Target config:** `/opt/cloud/gcp/iam/fiber.yaml`
- **Required state:** Must enforce **`serviceAccount:fiber@prod-proj.iam.gserviceaccount.com`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/cloud/gcp/iam/fiber.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
