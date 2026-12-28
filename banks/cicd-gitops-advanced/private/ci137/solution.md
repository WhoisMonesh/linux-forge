```bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/cobalt.yaml
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: cobalt
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
```
