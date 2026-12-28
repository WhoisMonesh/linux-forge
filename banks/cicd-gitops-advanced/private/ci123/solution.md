```bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/gamma.yaml
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: gamma
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
```
