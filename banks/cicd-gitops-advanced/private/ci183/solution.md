```bash
mkdir -p /opt/gitops/flux
cat <<'EOF' > /opt/gitops/flux/gamma.yaml
apiVersion: kustomize.toolkit.fluxcd.io/v1
kind: Kustomization
metadata:
  name: gamma
  namespace: flux-system
spec:
  interval: 5m
  prune: true
EOF
```
