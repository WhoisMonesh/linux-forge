# [SEV-2 Alert] GCP IAM Role Binding Spec for oxide

Automated health checks flagged **GCP IAM Role Binding Spec for oxide** (`CL179`) after a routine config audit.

- **Affected file:** `/opt/cloud/gcp/iam/oxide.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`serviceAccount:oxide@prod-proj.iam.gserviceaccount.com`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/cloud/gcp/iam/oxide.yaml` and remediate the faulty directive so **`serviceAccount:oxide@prod-proj.iam.gserviceaccount.com`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
