```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/cron.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: cron
spec:
  type: service
  owner: team-cron
EOF
```
