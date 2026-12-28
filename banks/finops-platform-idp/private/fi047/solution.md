```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/ha.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: ha
spec:
  type: service
  owner: team-ha
EOF
```
