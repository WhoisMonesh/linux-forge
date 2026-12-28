```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/fw.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: fw
spec:
  type: service
  owner: team-fw
EOF
```
