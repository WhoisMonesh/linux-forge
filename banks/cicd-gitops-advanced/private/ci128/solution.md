```bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/omega.yaml
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: omega
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
```
