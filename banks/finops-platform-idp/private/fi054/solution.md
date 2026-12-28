```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/inv.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: inv
spec:
  type: service
  owner: team-inv
EOF
```
