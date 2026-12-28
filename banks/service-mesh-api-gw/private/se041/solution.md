```bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-fw.yaml
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: fw
spec:
  hosts: [fw.svc.cluster.local]
EOF
```
