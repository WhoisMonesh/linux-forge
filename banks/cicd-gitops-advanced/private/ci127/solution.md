```bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/theta.yaml
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: theta
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
```
