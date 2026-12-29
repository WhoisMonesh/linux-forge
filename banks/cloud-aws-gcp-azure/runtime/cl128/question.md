# [Change Request] GCP IAM Role Binding Spec for omega

Production change ticket **CR-7979** requires bringing **`GCP IAM Role Binding Spec for omega`** back into baseline compliance.

- **Target config:** `/opt/cloud/gcp/iam/omega.yaml`
- **Required state:** Must enforce **`serviceAccount:omega@prod-proj.iam.gserviceaccount.com`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/cloud/gcp/iam/omega.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
