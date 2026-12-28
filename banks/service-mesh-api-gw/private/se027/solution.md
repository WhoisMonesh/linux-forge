```bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-data.yaml
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: data
spec:
  hosts: [data.svc.cluster.local]
EOF
```
