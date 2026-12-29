# [SEV-2 Alert] KEDA ScaledObject: fin (keda)

Automated health checks flagged **KEDA ScaledObject: fin (keda)** (`FI161`) after a routine config audit.

- **Affected file:** `/opt/idp/keda/fin.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: fin-scale`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/idp/keda/fin.yaml` and remediate the faulty directive so **`name: fin-scale`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
