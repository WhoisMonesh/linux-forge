# [SEV-2 Alert] Karpenter NodePool: ha (karpenter)

Automated health checks flagged **Karpenter NodePool: ha (karpenter)** (`FI233`) after a routine config audit.

- **Affected file:** `/opt/idp/karpenter/ha.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: pool-ha`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/idp/karpenter/ha.yaml` and remediate the faulty directive so **`name: pool-ha`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
