```bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/meadow.yaml
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: meadow
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
```
