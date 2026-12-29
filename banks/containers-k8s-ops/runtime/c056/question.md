# [Staging Promotion Blocker] K8s Deployment: gateway

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Release automation paused promotion for **K8s Deployment: gateway** (`C056`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/k8s/deployment-gateway.yaml`
- **Validation check:** Expects **`kind: Deployment`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/k8s/deployment-gateway.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
