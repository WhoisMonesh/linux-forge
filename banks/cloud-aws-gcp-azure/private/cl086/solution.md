```bash
mkdir -p /opt/cloud/aws/s3
cat <<'EOF' > /opt/cloud/aws/s3/fiber-lifecycle.json
{"Rules":[{"ID":"expire-fiber","Status":"Enabled","Expiration":{"Days":90}}]}
EOF
```
