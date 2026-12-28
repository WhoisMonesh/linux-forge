```bash
mkdir -p /etc/audit/rules.d
cat <<'EOF' > /etc/audit/rules.d/apparmor.rules
-w /etc/apparmor.d/ -p wa -k mac
EOF
```
