```bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/cloud.yaml
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: cloud
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
```
