# [SEV-2 Alert] Karpenter NodePool: cert (karpenter)

Automated health checks flagged **Karpenter NodePool: cert (karpenter)** (`FI205`) after a routine config audit.

- **Affected file:** `/opt/idp/karpenter/cert.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: pool-cert`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/idp/karpenter/cert.yaml` and remediate the faulty directive so **`name: pool-cert`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
