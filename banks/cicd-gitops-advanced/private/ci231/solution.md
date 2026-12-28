```bash
mkdir -p /opt/gitops/flux
cat <<'EOF' > /opt/gitops/flux/nexus.yaml
apiVersion: kustomize.toolkit.fluxcd.io/v1
kind: Kustomization
metadata:
  name: nexus
  namespace: flux-system
spec:
  interval: 5m
  prune: true
EOF
```
