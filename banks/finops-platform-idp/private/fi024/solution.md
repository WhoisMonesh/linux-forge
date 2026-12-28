```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/core.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: core
spec:
  type: service
  owner: team-core
EOF
```
