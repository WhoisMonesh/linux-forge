```bash
mkdir -p /opt/cloud/aws/s3
cat <<'EOF' > /opt/cloud/aws/s3/gamma-lifecycle.json
{"Rules":[{"ID":"expire-gamma","Status":"Enabled","Expiration":{"Days":90}}]}
EOF
```
