```bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/comet.yaml
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: comet
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
```
