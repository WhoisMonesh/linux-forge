```bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-grpc.yaml
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: grpc
spec:
  hosts: [grpc.svc.cluster.local]
EOF
```
