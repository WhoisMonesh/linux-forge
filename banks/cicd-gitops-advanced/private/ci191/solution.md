```bash
mkdir -p /opt/gitops/flux
cat <<'EOF' > /opt/gitops/flux/beacon.yaml
apiVersion: kustomize.toolkit.fluxcd.io/v1
kind: Kustomization
metadata:
  name: beacon
  namespace: flux-system
spec:
  interval: 5m
  prune: true
EOF
```
