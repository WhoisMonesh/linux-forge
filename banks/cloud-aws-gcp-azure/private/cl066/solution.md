```bash
mkdir -p /opt/cloud/aws/s3
cat <<'EOF' > /opt/cloud/aws/s3/zeta-lifecycle.json
{"Rules":[{"ID":"expire-zeta","Status":"Enabled","Expiration":{"Days":90}}]}
EOF
```
