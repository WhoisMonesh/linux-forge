```bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/jade.yaml
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: jade
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
```
