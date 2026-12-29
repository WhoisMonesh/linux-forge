# [SEV-2 Alert] Backstage Component YAML: cart (backstage)

Automated health checks flagged **Backstage Component YAML: cart (backstage)** (`FI017`) after a routine config audit.

- **Affected file:** `/opt/idp/backstage/cart.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`owner: team-cart`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/idp/backstage/cart.yaml` and remediate the faulty directive so **`owner: team-cart`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
