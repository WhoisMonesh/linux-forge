```bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/lens.yaml
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: lens
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
```
