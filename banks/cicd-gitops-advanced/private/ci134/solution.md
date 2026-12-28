```bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/cedar.yaml
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: cedar
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
```
