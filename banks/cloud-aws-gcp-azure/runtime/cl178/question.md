# [SEV-2 Alert] GCP IAM Role Binding Spec for origin

Automated health checks flagged **GCP IAM Role Binding Spec for origin** (`CL178`) after a routine config audit.

- **Affected file:** `/opt/cloud/gcp/iam/origin.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`serviceAccount:origin@prod-proj.iam.gserviceaccount.com`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/cloud/gcp/iam/origin.yaml` and remediate the faulty directive so **`serviceAccount:origin@prod-proj.iam.gserviceaccount.com`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
