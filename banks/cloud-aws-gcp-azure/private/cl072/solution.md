```bash
mkdir -p /opt/cloud/aws/s3
cat <<'EOF' > /opt/cloud/aws/s3/bridge-lifecycle.json
{"Rules":[{"ID":"expire-bridge","Status":"Enabled","Expiration":{"Days":90}}]}
EOF
```
