# [SEV-2 Alert] GCP IAM Role Binding Spec for lens

Automated health checks flagged **GCP IAM Role Binding Spec for lens** (`CL164`) after a routine config audit.

- **Affected file:** `/opt/cloud/gcp/iam/lens.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`serviceAccount:lens@prod-proj.iam.gserviceaccount.com`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/cloud/gcp/iam/lens.yaml` and remediate the faulty directive so **`serviceAccount:lens@prod-proj.iam.gserviceaccount.com`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
