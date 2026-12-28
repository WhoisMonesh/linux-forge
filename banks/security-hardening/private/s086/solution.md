```bash
mkdir -p /etc/audit/rules.d
cat <<'EOF' > /etc/audit/rules.d/selinux.rules
-w /etc/selinux/ -p wa -k mac
EOF
```
