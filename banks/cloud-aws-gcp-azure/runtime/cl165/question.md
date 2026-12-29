# [SEV-2 Alert] GCP IAM Role Binding Spec for lunar

Automated health checks flagged **GCP IAM Role Binding Spec for lunar** (`CL165`) after a routine config audit.

- **Affected file:** `/opt/cloud/gcp/iam/lunar.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`serviceAccount:lunar@prod-proj.iam.gserviceaccount.com`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/cloud/gcp/iam/lunar.yaml` and remediate the faulty directive so **`serviceAccount:lunar@prod-proj.iam.gserviceaccount.com`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
