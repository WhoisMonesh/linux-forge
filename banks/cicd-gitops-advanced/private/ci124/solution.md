```bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/delta.yaml
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: delta
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
```
