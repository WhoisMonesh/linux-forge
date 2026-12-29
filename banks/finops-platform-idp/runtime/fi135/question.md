# [SEV-2 Alert] KEDA ScaledObject: bill (keda)

Automated health checks flagged **KEDA ScaledObject: bill (keda)** (`FI135`) after a routine config audit.

- **Affected file:** `/opt/idp/keda/bill.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: bill-scale`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/idp/keda/bill.yaml` and remediate the faulty directive so **`name: bill-scale`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
