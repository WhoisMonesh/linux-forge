```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/blob.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: blob
spec:
  type: service
  owner: team-blob
EOF
```
