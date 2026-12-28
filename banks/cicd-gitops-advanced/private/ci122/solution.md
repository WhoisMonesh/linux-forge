```bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/beta.yaml
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: beta
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
```
