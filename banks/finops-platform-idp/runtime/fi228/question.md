# [SEV-2 Alert] Karpenter NodePool: geo (karpenter)

Automated health checks flagged **Karpenter NodePool: geo (karpenter)** (`FI228`) after a routine config audit.

- **Affected file:** `/opt/idp/karpenter/geo.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: pool-geo`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/idp/karpenter/geo.yaml` and remediate the faulty directive so **`name: pool-geo`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
