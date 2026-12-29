# [Change Request] GCP IAM Role Binding Spec for forge

Production change ticket **CR-4647** requires bringing **`GCP IAM Role Binding Spec for forge`** back into baseline compliance.

- **Target config:** `/opt/cloud/gcp/iam/forge.yaml`
- **Required state:** Must enforce **`serviceAccount:forge@prod-proj.iam.gserviceaccount.com`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/cloud/gcp/iam/forge.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
