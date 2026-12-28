```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/data.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: data
spec:
  type: service
  owner: team-data
EOF
```
