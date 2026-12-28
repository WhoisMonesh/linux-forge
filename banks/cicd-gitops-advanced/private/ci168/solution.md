```bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/mercury.yaml
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: mercury
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
```
