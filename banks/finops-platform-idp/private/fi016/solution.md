```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/calc.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: calc
spec:
  type: service
  owner: team-calc
EOF
```
