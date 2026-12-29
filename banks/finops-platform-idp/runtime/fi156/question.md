# [SEV-2 Alert] KEDA ScaledObject: etl (keda)

Automated health checks flagged **KEDA ScaledObject: etl (keda)** (`FI156`) after a routine config audit.

- **Affected file:** `/opt/idp/keda/etl.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: etl-scale`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/idp/keda/etl.yaml` and remediate the faulty directive so **`name: etl-scale`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
