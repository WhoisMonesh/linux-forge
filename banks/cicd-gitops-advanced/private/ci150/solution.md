```bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/fusion.yaml
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: fusion
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
```
