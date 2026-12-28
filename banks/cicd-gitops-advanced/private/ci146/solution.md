```bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/fiber.yaml
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: fiber
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
```
