```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/exp.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: exp
spec:
  type: service
  owner: team-exp
EOF
```
