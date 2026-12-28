```bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/nimbus.yaml
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: nimbus
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
```
