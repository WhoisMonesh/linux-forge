# [SEV-2 Alert] Karpenter NodePool: calc (karpenter)

Automated health checks flagged **Karpenter NodePool: calc (karpenter)** (`FI202`) after a routine config audit.

- **Affected file:** `/opt/idp/karpenter/calc.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: pool-calc`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/idp/karpenter/calc.yaml` and remediate the faulty directive so **`name: pool-calc`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
