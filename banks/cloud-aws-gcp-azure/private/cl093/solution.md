```bash
mkdir -p /opt/cloud/aws/s3
cat <<'EOF' > /opt/cloud/aws/s3/harbor-lifecycle.json
{"Rules":[{"ID":"expire-harbor","Status":"Enabled","Expiration":{"Days":90}}]}
EOF
```
