```bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/onyx.yaml
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: onyx
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
```
