# [SEV-2 Alert] K8s Deployment: catalog

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Automated health checks flagged **K8s Deployment: catalog** (`C053`) after a routine config audit.

- **Affected file:** `/opt/k8s/deployment-catalog.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`kind: Deployment`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/k8s/deployment-catalog.yaml` and remediate the faulty directive so **`kind: Deployment`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
