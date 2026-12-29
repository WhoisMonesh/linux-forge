# [SEV-1] GitOps ArgoCD Sync Drift + Helm Values + Probe Port

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Primary Node `{{.node}}`

Production ArgoCD deployments are out of sync and failing readiness probes.

**Scope & Acceptance Criteria:**
1. Update `/opt/gitops/values.yaml` so `replicaCount` is `3` and `image.tag` is `v2.4.1`.
2. Update `/opt/gitops/argocd-app.yaml` so `targetRevision` is `main`.
