```bash
mkdir -p /opt/gitops/flux
cat <<'EOF' > /opt/gitops/flux/zeta.yaml
apiVersion: kustomize.toolkit.fluxcd.io/v1
kind: Kustomization
metadata:
  name: zeta
  namespace: flux-system
spec:
  interval: 5m
  prune: true
EOF
```
