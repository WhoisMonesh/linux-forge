# [SEV-2 Alert] GCP IAM Role Binding Spec for cloud

Automated health checks flagged **GCP IAM Role Binding Spec for cloud** (`CL136`) after a routine config audit.

- **Affected file:** `/opt/cloud/gcp/iam/cloud.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`serviceAccount:cloud@prod-proj.iam.gserviceaccount.com`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/cloud/gcp/iam/cloud.yaml` and remediate the faulty directive so **`serviceAccount:cloud@prod-proj.iam.gserviceaccount.com`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
