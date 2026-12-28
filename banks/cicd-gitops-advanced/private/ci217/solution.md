```bash
mkdir -p /opt/gitops/flux
cat <<'EOF' > /opt/gitops/flux/jade.yaml
apiVersion: kustomize.toolkit.fluxcd.io/v1
kind: Kustomization
metadata:
  name: jade
  namespace: flux-system
spec:
  interval: 5m
  prune: true
EOF
```
