# [SEV-2 Alert] Karpenter NodePool: fed (karpenter)

Automated health checks flagged **Karpenter NodePool: fed (karpenter)** (`FI221`) after a routine config audit.

- **Affected file:** `/opt/idp/karpenter/fed.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: pool-fed`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/idp/karpenter/fed.yaml` and remediate the faulty directive so **`name: pool-fed`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
