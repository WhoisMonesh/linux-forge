# [On-Call Handoff] K8s Deployment: search

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Previous on-call escalated **K8s Deployment: search** (`C055`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/k8s/deployment-search.yaml`
- **Goal:** Ensure **`kind: Deployment`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/k8s/deployment-search.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
