```bash
mkdir -p /opt/cloud/aws/s3
cat <<'EOF' > /opt/cloud/aws/s3/falcon-lifecycle.json
{"Rules":[{"ID":"expire-falcon","Status":"Enabled","Expiration":{"Days":90}}]}
EOF
```
