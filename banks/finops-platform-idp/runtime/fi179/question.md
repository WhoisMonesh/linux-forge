# [SEV-2 Alert] KEDA ScaledObject: job (keda)

Automated health checks flagged **KEDA ScaledObject: job (keda)** (`FI179`) after a routine config audit.

- **Affected file:** `/opt/idp/keda/job.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: job-scale`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/idp/keda/job.yaml` and remediate the faulty directive so **`name: job-scale`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
