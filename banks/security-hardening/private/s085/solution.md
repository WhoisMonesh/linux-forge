```bash
mkdir -p /etc/audit/rules.d
cat <<'EOF' > /etc/audit/rules.d/pam.rules
-w /etc/pam.d/ -p wa -k pam
EOF
```
