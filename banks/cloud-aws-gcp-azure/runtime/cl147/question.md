# [Change Request] GCP IAM Role Binding Spec for flare

Production change ticket **CR-5907** requires bringing **`GCP IAM Role Binding Spec for flare`** back into baseline compliance.

- **Target config:** `/opt/cloud/gcp/iam/flare.yaml`
- **Required state:** Must enforce **`serviceAccount:flare@prod-proj.iam.gserviceaccount.com`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/cloud/gcp/iam/flare.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
