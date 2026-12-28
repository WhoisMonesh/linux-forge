```bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/crown.yaml
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: crown
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
```
