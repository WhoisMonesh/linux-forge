```bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/flare.yaml
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: flare
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
```
