```bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/apex.yaml
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: apex
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
```
