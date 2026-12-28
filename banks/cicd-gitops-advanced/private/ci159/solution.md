```bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/kernel.yaml
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: kernel
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
```
