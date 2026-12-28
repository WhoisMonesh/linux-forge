```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/arch.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: arch
spec:
  type: service
  owner: team-arch
EOF
```
