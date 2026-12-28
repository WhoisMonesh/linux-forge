```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/bus.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: bus
spec:
  type: service
  owner: team-bus
EOF
```
