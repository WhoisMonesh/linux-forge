```bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/helix.yaml
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: helix
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
```
