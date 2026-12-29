# [SEV-2 Alert] GCP IAM Role Binding Spec for core

Automated health checks flagged **GCP IAM Role Binding Spec for core** (`CL139`) after a routine config audit.

- **Affected file:** `/opt/cloud/gcp/iam/core.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`serviceAccount:core@prod-proj.iam.gserviceaccount.com`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/cloud/gcp/iam/core.yaml` and remediate the faulty directive so **`serviceAccount:core@prod-proj.iam.gserviceaccount.com`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
