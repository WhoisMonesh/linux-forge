```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/auto.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: auto
spec:
  type: service
  owner: team-auto
EOF
```
