```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/boot.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: boot
spec:
  type: service
  owner: team-boot
EOF
```
