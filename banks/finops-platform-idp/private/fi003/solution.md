```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/alert.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: alert
spec:
  type: service
  owner: team-alert
EOF
```
