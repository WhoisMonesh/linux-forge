```bash
mkdir -p /opt/cloud/aws/s3
cat <<'EOF' > /opt/cloud/aws/s3/node-lifecycle.json
{"Rules":[{"ID":"expire-node","Status":"Enabled","Expiration":{"Days":90}}]}
EOF
```
