```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/adm.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: adm
spec:
  type: service
  owner: team-adm
EOF
```
