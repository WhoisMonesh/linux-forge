```bash
mkdir -p /opt/cloud/aws/s3
cat <<'EOF' > /opt/cloud/aws/s3/cobalt-lifecycle.json
{"Rules":[{"ID":"expire-cobalt","Status":"Enabled","Expiration":{"Days":90}}]}
EOF
```
