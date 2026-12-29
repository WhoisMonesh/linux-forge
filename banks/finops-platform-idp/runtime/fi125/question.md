# [SEV-2 Alert] KEDA ScaledObject: acct (keda)

Automated health checks flagged **KEDA ScaledObject: acct (keda)** (`FI125`) after a routine config audit.

- **Affected file:** `/opt/idp/keda/acct.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: acct-scale`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/idp/keda/acct.yaml` and remediate the faulty directive so **`name: acct-scale`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
