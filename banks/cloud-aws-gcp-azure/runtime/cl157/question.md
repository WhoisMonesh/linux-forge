# [SEV-2 Alert] GCP IAM Role Binding Spec for jade

Automated health checks flagged **GCP IAM Role Binding Spec for jade** (`CL157`) after a routine config audit.

- **Affected file:** `/opt/cloud/gcp/iam/jade.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`serviceAccount:jade@prod-proj.iam.gserviceaccount.com`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/cloud/gcp/iam/jade.yaml` and remediate the faulty directive so **`serviceAccount:jade@prod-proj.iam.gserviceaccount.com`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
