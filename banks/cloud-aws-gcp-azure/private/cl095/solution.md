```bash
mkdir -p /opt/cloud/aws/s3
cat <<'EOF' > /opt/cloud/aws/s3/horizon-lifecycle.json
{"Rules":[{"ID":"expire-horizon","Status":"Enabled","Expiration":{"Days":90}}]}
EOF
```
