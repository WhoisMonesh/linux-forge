```bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/alpha.yaml
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: alpha
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
```
