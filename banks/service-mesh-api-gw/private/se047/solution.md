```bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-ha.yaml
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: ha
spec:
  hosts: [ha.svc.cluster.local]
EOF
```
