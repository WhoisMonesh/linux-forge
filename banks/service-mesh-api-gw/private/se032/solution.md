```bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-etl.yaml
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: etl
spec:
  hosts: [etl.svc.cluster.local]
EOF
```
