```bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-core.yaml
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: core
spec:
  hosts: [core.svc.cluster.local]
EOF
```
