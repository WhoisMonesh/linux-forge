```bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-boot.yaml
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: boot
spec:
  hosts: [boot.svc.cluster.local]
EOF
```
