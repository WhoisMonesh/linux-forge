```bash
mkdir -p /opt/cloud/aws/s3
cat <<'EOF' > /opt/cloud/aws/s3/edge-lifecycle.json
{"Rules":[{"ID":"expire-edge","Status":"Enabled","Expiration":{"Days":90}}]}
EOF
```
