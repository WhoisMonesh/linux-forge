```bash
mkdir -p /opt/cloud/aws/s3
cat <<'EOF' > /opt/cloud/aws/s3/iron-lifecycle.json
{"Rules":[{"ID":"expire-iron","Status":"Enabled","Expiration":{"Days":90}}]}
EOF
```
