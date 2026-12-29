# [SEV-2 Alert] KEDA ScaledObject: auth (keda)

Automated health checks flagged **KEDA ScaledObject: auth (keda)** (`FI131`) after a routine config audit.

- **Affected file:** `/opt/idp/keda/auth.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: auth-scale`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/idp/keda/auth.yaml` and remediate the faulty directive so **`name: auth-scale`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
