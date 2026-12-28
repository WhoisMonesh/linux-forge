```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/log.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: log
spec:
  type: service
  owner: team-log
EOF
```
