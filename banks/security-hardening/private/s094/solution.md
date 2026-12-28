```bash
mkdir -p /etc/security/pwquality.d
cat <<'EOF' > /etc/security/pwquality.d/cis.conf
minlen = 14
EOF
```
