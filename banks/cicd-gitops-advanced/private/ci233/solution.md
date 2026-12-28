```bash
mkdir -p /opt/gitops/flux
cat <<'EOF' > /opt/gitops/flux/node.yaml
apiVersion: kustomize.toolkit.fluxcd.io/v1
kind: Kustomization
metadata:
  name: node
  namespace: flux-system
spec:
  interval: 5m
  prune: true
EOF
```
