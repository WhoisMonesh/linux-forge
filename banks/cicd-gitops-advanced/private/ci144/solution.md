```bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/ember.yaml
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: ember
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
```
