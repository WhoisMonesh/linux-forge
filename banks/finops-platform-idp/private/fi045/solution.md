```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/grpc.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: grpc
spec:
  type: service
  owner: team-grpc
EOF
```
