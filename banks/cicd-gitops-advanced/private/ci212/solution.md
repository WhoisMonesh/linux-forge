```bash
mkdir -p /opt/gitops/flux
cat <<'EOF' > /opt/gitops/flux/granite.yaml
apiVersion: kustomize.toolkit.fluxcd.io/v1
kind: Kustomization
metadata:
  name: granite
  namespace: flux-system
spec:
  interval: 5m
  prune: true
EOF
```
