```bash
mkdir -p /opt/cloud/aws/s3
cat <<'EOF' > /opt/cloud/aws/s3/epsilon-lifecycle.json
{"Rules":[{"ID":"expire-epsilon","Status":"Enabled","Expiration":{"Days":90}}]}
EOF
```
