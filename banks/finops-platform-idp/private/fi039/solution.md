```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/flow.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: flow
spec:
  type: service
  owner: team-flow
EOF
```
