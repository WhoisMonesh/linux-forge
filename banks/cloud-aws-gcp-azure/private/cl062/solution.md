```bash
mkdir -p /opt/cloud/aws/s3
cat <<'EOF' > /opt/cloud/aws/s3/beta-lifecycle.json
{"Rules":[{"ID":"expire-beta","Status":"Enabled","Expiration":{"Days":90}}]}
EOF
```
