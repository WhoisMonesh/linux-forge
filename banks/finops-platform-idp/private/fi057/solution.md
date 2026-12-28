```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/kiosk.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: kiosk
spec:
  type: service
  owner: team-kiosk
EOF
```
