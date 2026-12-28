```bash
mkdir -p /opt/cloud/aws/s3
cat <<'EOF' > /opt/cloud/aws/s3/nova-lifecycle.json
{"Rules":[{"ID":"expire-nova","Status":"Enabled","Expiration":{"Days":90}}]}
EOF
```
