```bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/origin.yaml
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: origin
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
```
