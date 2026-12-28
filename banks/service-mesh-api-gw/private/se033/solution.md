```bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-evt.yaml
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: evt
spec:
  hosts: [evt.svc.cluster.local]
EOF
```
