# [SEV-2 Alert] Karpenter NodePool: exp (karpenter)

Automated health checks flagged **Karpenter NodePool: exp (karpenter)** (`FI220`) after a routine config audit.

- **Affected file:** `/opt/idp/karpenter/exp.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: pool-exp`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/idp/karpenter/exp.yaml` and remediate the faulty directive so **`name: pool-exp`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
