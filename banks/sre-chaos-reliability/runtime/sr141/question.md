# [SEV-2 Alert] Error Budget Policy: cart (slo)

Automated health checks flagged **Error Budget Policy: cart (slo)** (`SR141`) after a routine config audit.

- **Affected file:** `/opt/sre/budgets/cart.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`service: cart`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/sre/budgets/cart.yaml` and remediate the faulty directive so **`service: cart`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
