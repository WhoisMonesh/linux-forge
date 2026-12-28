```bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/bridge.yaml
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: bridge
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
```
