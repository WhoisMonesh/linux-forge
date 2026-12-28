```bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/lattice.yaml
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: lattice
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
```
