```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/key.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: key
spec:
  type: service
  owner: team-key
EOF
```
