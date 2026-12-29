**Where to look:** Inspect `/opt/gitops/values.yaml` and `/opt/gitops/argocd-app.yaml`.

---

**How to inspect:** Run `cat /opt/gitops/values.yaml /opt/gitops/argocd-app.yaml`.

---

**Fix strategy:** Set `replicaCount: 3`, `tag: v2.4.1`, and `targetRevision: main`.
