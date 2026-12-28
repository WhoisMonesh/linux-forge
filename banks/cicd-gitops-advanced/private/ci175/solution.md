```bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/oasis.yaml
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: oasis
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
```
