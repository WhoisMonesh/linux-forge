# [SEV-2 Alert] KEDA ScaledObject: evt (keda)

Automated health checks flagged **KEDA ScaledObject: evt (keda)** (`FI157`) after a routine config audit.

- **Affected file:** `/opt/idp/keda/evt.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: evt-scale`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/idp/keda/evt.yaml` and remediate the faulty directive so **`name: evt-scale`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
