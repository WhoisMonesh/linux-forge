```bash
mkdir -p /opt/cloud/aws/s3
cat <<'EOF' > /opt/cloud/aws/s3/core-lifecycle.json
{"Rules":[{"ID":"expire-core","Status":"Enabled","Expiration":{"Days":90}}]}
EOF
```
