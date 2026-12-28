```bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/lantern.yaml
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: lantern
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
```
