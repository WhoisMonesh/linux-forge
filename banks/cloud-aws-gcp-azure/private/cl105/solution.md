```bash
mkdir -p /opt/cloud/aws/s3
cat <<'EOF' > /opt/cloud/aws/s3/lunar-lifecycle.json
{"Rules":[{"ID":"expire-lunar","Status":"Enabled","Expiration":{"Days":90}}]}
EOF
```
