# [SEV-2 Alert] K8s Deployment: payments

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Automated health checks flagged **K8s Deployment: payments** (`C051`) after a routine config audit.

- **Affected file:** `/opt/k8s/deployment-payments.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`kind: Deployment`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/k8s/deployment-payments.yaml` and remediate the faulty directive so **`kind: Deployment`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
