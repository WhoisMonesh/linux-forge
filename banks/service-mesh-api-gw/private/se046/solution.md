```bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-gw.yaml
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: gw
spec:
  hosts: [gw.svc.cluster.local]
EOF
```
