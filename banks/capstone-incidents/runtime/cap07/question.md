# [SEV-1] Kubernetes Trio: CrashLoop + Selector Mismatch + PSA

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Primary Node `{{.node}}`

Production API pods in namespace `prod` are failing across three manifests under `/opt/k8s-fix/`.

**Scope & Acceptance Criteria:**
1. Fix `/opt/k8s-fix/api-deploy.yaml` command from `broken_cmd` to `sh`.
2. Fix `/opt/k8s-fix/api-svc.yaml` selector from `wrong-label` to `api-prod`.
3. Enforce `privileged: false` in `/opt/k8s-fix/security.yaml`.
