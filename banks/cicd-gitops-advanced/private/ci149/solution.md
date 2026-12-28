```bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/frost.yaml
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: frost
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
```
