```bash
mkdir -p /opt/cloud/aws/s3
cat <<'EOF' > /opt/cloud/aws/s3/echo-lifecycle.json
{"Rules":[{"ID":"expire-echo","Status":"Enabled","Expiration":{"Days":90}}]}
EOF
```
