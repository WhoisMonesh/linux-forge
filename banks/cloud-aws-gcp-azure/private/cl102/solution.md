```bash
mkdir -p /opt/cloud/aws/s3
cat <<'EOF' > /opt/cloud/aws/s3/lattice-lifecycle.json
{"Rules":[{"ID":"expire-lattice","Status":"Enabled","Expiration":{"Days":90}}]}
EOF
```
