```bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-iam.yaml
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: iam
spec:
  hosts: [iam.svc.cluster.local]
EOF
```
