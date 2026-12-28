```bash
mkdir -p /opt/gitops/flux
cat <<'EOF' > /opt/gitops/flux/helix.yaml
apiVersion: kustomize.toolkit.fluxcd.io/v1
kind: Kustomization
metadata:
  name: helix
  namespace: flux-system
spec:
  interval: 5m
  prune: true
EOF
```
