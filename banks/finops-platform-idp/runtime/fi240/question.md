# [SEV-2 Alert] Karpenter NodePool: inv (karpenter)

Automated health checks flagged **Karpenter NodePool: inv (karpenter)** (`FI240`) after a routine config audit.

- **Affected file:** `/opt/idp/karpenter/inv.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: pool-inv`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/idp/karpenter/inv.yaml` and remediate the faulty directive so **`name: pool-inv`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
