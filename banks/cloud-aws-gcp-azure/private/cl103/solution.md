```bash
mkdir -p /opt/cloud/aws/s3
cat <<'EOF' > /opt/cloud/aws/s3/legacy-lifecycle.json
{"Rules":[{"ID":"expire-legacy","Status":"Enabled","Expiration":{"Days":90}}]}
EOF
```
