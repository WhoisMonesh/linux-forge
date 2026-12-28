```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/gw.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: gw
spec:
  type: service
  owner: team-gw
EOF
```
