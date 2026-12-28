```bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-cert.yaml
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: cert
spec:
  hosts: [cert.svc.cluster.local]
EOF
```
