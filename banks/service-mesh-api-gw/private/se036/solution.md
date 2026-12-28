```bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-file.yaml
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: file
spec:
  hosts: [file.svc.cluster.local]
EOF
```
