# [SEV-2 Alert] GCP IAM Role Binding Spec for delta

Automated health checks flagged **GCP IAM Role Binding Spec for delta** (`CL124`) after a routine config audit.

- **Affected file:** `/opt/cloud/gcp/iam/delta.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`serviceAccount:delta@prod-proj.iam.gserviceaccount.com`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/cloud/gcp/iam/delta.yaml` and remediate the faulty directive so **`serviceAccount:delta@prod-proj.iam.gserviceaccount.com`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
