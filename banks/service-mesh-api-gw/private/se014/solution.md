```bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-bus.yaml
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: bus
spec:
  hosts: [bus.svc.cluster.local]
EOF
```
