```bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/jet.yaml
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: jet
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
```
