# [SEV-2 Alert] KEDA ScaledObject: bus (keda)

Automated health checks flagged **KEDA ScaledObject: bus (keda)** (`FI138`) after a routine config audit.

- **Affected file:** `/opt/idp/keda/bus.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: bus-scale`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/idp/keda/bus.yaml` and remediate the faulty directive so **`name: bus-scale`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
