# [SEV-2 Alert] Karpenter NodePool: alert (karpenter)

Automated health checks flagged **Karpenter NodePool: alert (karpenter)** (`FI189`) after a routine config audit.

- **Affected file:** `/opt/idp/karpenter/alert.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: pool-alert`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/idp/karpenter/alert.yaml` and remediate the faulty directive so **`name: pool-alert`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
