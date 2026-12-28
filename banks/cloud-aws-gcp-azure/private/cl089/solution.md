```bash
mkdir -p /opt/cloud/aws/s3
cat <<'EOF' > /opt/cloud/aws/s3/frost-lifecycle.json
{"Rules":[{"ID":"expire-frost","Status":"Enabled","Expiration":{"Days":90}}]}
EOF
```
