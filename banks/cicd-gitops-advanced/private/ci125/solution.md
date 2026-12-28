```bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/epsilon.yaml
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: epsilon
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
```
