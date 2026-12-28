```bash
mkdir -p /opt/cloud/aws/s3
cat <<'EOF' > /opt/cloud/aws/s3/kernel-lifecycle.json
{"Rules":[{"ID":"expire-kernel","Status":"Enabled","Expiration":{"Days":90}}]}
EOF
```
