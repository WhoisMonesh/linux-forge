```bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-bak.yaml
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: bak
spec:
  hosts: [bak.svc.cluster.local]
EOF
```
