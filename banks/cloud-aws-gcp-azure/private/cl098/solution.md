```bash
mkdir -p /opt/cloud/aws/s3
cat <<'EOF' > /opt/cloud/aws/s3/jet-lifecycle.json
{"Rules":[{"ID":"expire-jet","Status":"Enabled","Expiration":{"Days":90}}]}
EOF
```
