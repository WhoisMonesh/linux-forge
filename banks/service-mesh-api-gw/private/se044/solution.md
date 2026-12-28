```bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-gql.yaml
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: gql
spec:
  hosts: [gql.svc.cluster.local]
EOF
```
