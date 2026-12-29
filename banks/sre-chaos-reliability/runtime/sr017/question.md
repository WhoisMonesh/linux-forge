# [SEV-2 Alert] PodChaos Experiment: cart (chaos)

Automated health checks flagged **PodChaos Experiment: cart (chaos)** (`SR017`) after a routine config audit.

- **Affected file:** `/opt/chaos/pod/cart.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: kill-cart`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/chaos/pod/cart.yaml` and remediate the faulty directive so **`name: kill-cart`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
