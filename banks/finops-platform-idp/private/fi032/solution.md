```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/etl.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: etl
spec:
  type: service
  owner: team-etl
EOF
```
