```bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-kiosk.yaml
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: kiosk
spec:
  hosts: [kiosk.svc.cluster.local]
EOF
```
