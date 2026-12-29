# [SEV-2 Alert] Karpenter NodePool: flow (karpenter)

Automated health checks flagged **Karpenter NodePool: flow (karpenter)** (`FI225`) after a routine config audit.

- **Affected file:** `/opt/idp/karpenter/flow.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: pool-flow`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/idp/karpenter/flow.yaml` and remediate the faulty directive so **`name: pool-flow`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
