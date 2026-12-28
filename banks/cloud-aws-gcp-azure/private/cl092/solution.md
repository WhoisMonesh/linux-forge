```bash
mkdir -p /opt/cloud/aws/s3
cat <<'EOF' > /opt/cloud/aws/s3/granite-lifecycle.json
{"Rules":[{"ID":"expire-granite","Status":"Enabled","Expiration":{"Days":90}}]}
EOF
```
