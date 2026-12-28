```bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-mail.yaml
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: mail
spec:
  hosts: [mail.svc.cluster.local]
EOF
```
