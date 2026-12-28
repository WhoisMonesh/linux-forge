```bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/lunar.yaml
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: lunar
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
```
