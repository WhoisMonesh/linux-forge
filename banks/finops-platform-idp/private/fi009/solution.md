```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/bak.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: bak
spec:
  type: service
  owner: team-bak
EOF
```
