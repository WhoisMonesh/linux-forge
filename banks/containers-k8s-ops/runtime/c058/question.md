# [Staging Promotion Blocker] K8s Service: orders-svc

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Release automation paused promotion for **K8s Service: orders-svc** (`C058`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/k8s/service-orders-svc.yaml`
- **Validation check:** Expects **`kind: Service`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/k8s/service-orders-svc.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
