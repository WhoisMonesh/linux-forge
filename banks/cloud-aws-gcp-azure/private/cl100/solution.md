```bash
mkdir -p /opt/cloud/aws/s3
cat <<'EOF' > /opt/cloud/aws/s3/kite-lifecycle.json
{"Rules":[{"ID":"expire-kite","Status":"Enabled","Expiration":{"Days":90}}]}
EOF
```
