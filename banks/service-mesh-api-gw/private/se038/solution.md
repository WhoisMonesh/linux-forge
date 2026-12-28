```bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-flag.yaml
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: flag
spec:
  hosts: [flag.svc.cluster.local]
EOF
```
