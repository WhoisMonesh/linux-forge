```bash
sed -i 's|replicaCount: 0|replicaCount: 3|g' /opt/gitops/values.yaml
sed -i 's|staging-latest-mutable|v2.4.1|g' /opt/gitops/values.yaml
sed -i 's|hotfix-stale|main|g' /opt/gitops/argocd-app.yaml
cat /opt/gitops/values.yaml
```

**Root cause & fix:** ArgoCD tracked a stale hotfix branch deploying zero replicas of a broken image tag.
