```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/dns.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: dns
spec:
  type: service
  owner: team-dns
EOF
```
