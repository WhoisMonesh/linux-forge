```bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/node.yaml
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: node
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
```
