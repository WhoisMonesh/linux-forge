# [SEV-2 Alert] Karpenter NodePool: file (karpenter)

Automated health checks flagged **Karpenter NodePool: file (karpenter)** (`FI222`) after a routine config audit.

- **Affected file:** `/opt/idp/karpenter/file.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: pool-file`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/idp/karpenter/file.yaml` and remediate the faulty directive so **`name: pool-file`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
