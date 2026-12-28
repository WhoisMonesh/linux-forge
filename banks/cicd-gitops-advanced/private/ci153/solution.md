```bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/harbor.yaml
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: harbor
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
```
