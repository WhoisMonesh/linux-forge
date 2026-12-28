```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/bill.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: bill
spec:
  type: service
  owner: team-bill
EOF
```
