# [SEV-2 Alert] KEDA ScaledObject: alert (keda)

Automated health checks flagged **KEDA ScaledObject: alert (keda)** (`FI127`) after a routine config audit.

- **Affected file:** `/opt/idp/keda/alert.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: alert-scale`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/idp/keda/alert.yaml` and remediate the faulty directive so **`name: alert-scale`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
