```bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-ci.yaml
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: ci
spec:
  hosts: [ci.svc.cluster.local]
EOF
```
