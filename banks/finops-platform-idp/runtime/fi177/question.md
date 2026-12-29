# [SEV-2 Alert] KEDA ScaledObject: ing (keda)

Automated health checks flagged **KEDA ScaledObject: ing (keda)** (`FI177`) after a routine config audit.

- **Affected file:** `/opt/idp/keda/ing.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: ing-scale`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/idp/keda/ing.yaml` and remediate the faulty directive so **`name: ing-scale`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
