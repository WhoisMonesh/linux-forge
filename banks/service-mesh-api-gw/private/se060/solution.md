```bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-map.yaml
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: map
spec:
  hosts: [map.svc.cluster.local]
EOF
```
