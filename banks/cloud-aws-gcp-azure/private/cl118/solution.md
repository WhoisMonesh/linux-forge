```bash
mkdir -p /opt/cloud/aws/s3
cat <<'EOF' > /opt/cloud/aws/s3/origin-lifecycle.json
{"Rules":[{"ID":"expire-origin","Status":"Enabled","Expiration":{"Days":90}}]}
EOF
```
