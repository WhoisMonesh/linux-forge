# [SEV-2 Alert] GCP IAM Role Binding Spec for comet

Automated health checks flagged **GCP IAM Role Binding Spec for comet** (`CL138`) after a routine config audit.

- **Affected file:** `/opt/cloud/gcp/iam/comet.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`serviceAccount:comet@prod-proj.iam.gserviceaccount.com`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/cloud/gcp/iam/comet.yaml` and remediate the faulty directive so **`serviceAccount:comet@prod-proj.iam.gserviceaccount.com`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
