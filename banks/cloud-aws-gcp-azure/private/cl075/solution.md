```bash
mkdir -p /opt/cloud/aws/s3
cat <<'EOF' > /opt/cloud/aws/s3/cipher-lifecycle.json
{"Rules":[{"ID":"expire-cipher","Status":"Enabled","Expiration":{"Days":90}}]}
EOF
```
