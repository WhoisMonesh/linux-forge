```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/evt.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: evt
spec:
  type: service
  owner: team-evt
EOF
```
