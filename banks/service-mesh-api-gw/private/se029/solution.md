```bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-dns.yaml
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: dns
spec:
  hosts: [dns.svc.cluster.local]
EOF
```
