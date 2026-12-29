# [Change Request] K8s Deployment: auth

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Production change ticket **CR-7804** requires bringing **`K8s Deployment: auth`** back into baseline compliance.

- **Target config:** `/opt/k8s/deployment-auth.yaml`
- **Required state:** Must enforce **`kind: Deployment`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/k8s/deployment-auth.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
