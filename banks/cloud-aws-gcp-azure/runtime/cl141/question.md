# [Change Request] GCP IAM Role Binding Spec for drift

Production change ticket **CR-9569** requires bringing **`GCP IAM Role Binding Spec for drift`** back into baseline compliance.

- **Target config:** `/opt/cloud/gcp/iam/drift.yaml`
- **Required state:** Must enforce **`serviceAccount:drift@prod-proj.iam.gserviceaccount.com`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/cloud/gcp/iam/drift.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
