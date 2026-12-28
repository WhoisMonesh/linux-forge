```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/mesh.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: mesh
spec:
  type: service
  owner: team-mesh
EOF
```
