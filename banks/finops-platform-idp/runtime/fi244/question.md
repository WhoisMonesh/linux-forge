# [SEV-2 Alert] Karpenter NodePool: log (karpenter)

Automated health checks flagged **Karpenter NodePool: log (karpenter)** (`FI244`) after a routine config audit.

- **Affected file:** `/opt/idp/karpenter/log.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: pool-log`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/idp/karpenter/log.yaml` and remediate the faulty directive so **`name: pool-log`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
