# [Change Request] GCP IAM Role Binding Spec for lantern

Production change ticket **CR-8987** requires bringing **`GCP IAM Role Binding Spec for lantern`** back into baseline compliance.

- **Target config:** `/opt/cloud/gcp/iam/lantern.yaml`
- **Required state:** Must enforce **`serviceAccount:lantern@prod-proj.iam.gserviceaccount.com`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/cloud/gcp/iam/lantern.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
