```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/flag.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: flag
spec:
  type: service
  owner: team-flag
EOF
```
